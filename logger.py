import logging
import os
import json
import re
from datetime import datetime, timezone
from util.context_utils import thread_id_var

log_level = os.getenv("LOG_LEVEL", "INFO").upper()

LOG_LEVEL_MAP = {
    "DEBUG": logging.DEBUG,
    "INFO": logging.INFO,
    "WARNING": logging.WARNING,
    "ERROR": logging.ERROR,
    "CRITICAL": logging.CRITICAL,
}
log_level = LOG_LEVEL_MAP.get(log_level, logging.INFO)


class JsonFormatter(logging.Formatter):
    request_context_pattern = re.compile(r"request_context: ({.*?})")

    def formatTime(self, record):
        # CHANGED: make timestamp UTC ISO-8601 instead of naive local + 'Z'
        dt = datetime.fromtimestamp(record.created, tz=timezone.utc)
        return dt.isoformat()

    def format(self, record):
        # Build message safely: always include original message; append threadId suffix only if present
        base_message = record.getMessage()
        current_thread_id = thread_id_var.get()
        message_with_tid = f"{base_message} | threadId: {current_thread_id}" if current_thread_id else base_message

        log_record = {
            "timestamp": self.formatTime(record),
            "level": record.levelname,
            "appName": os.getenv("APP_NAME", "agentic-ai"),
            "message": message_with_tid,
            "filename": record.filename,
            "funcName": record.funcName,
            "lineno": record.lineno,
            "process": record.process,
            "thread": record.thread,
        }

        # Get threadId from context variable if it exists
        thread_id = current_thread_id
        if thread_id:
            try:
                log_record["threadId"] = int(thread_id)
            except (ValueError, TypeError):
                log_record["threadId"] = thread_id

        # If the original message is a JSON string from ServiceLogger and contains a null/missing threadId,
        # inject current threadId into that JSON to aid downstream systems (e.g., Last9) that parse message field.
        try:
            # Only attempt if base_message looks like JSON
            if isinstance(base_message, str) and base_message.startswith("{") and base_message.endswith("}"):
                parsed = json.loads(base_message)
                if ("threadId" not in parsed or parsed.get("threadId") in (None, "", "null")) and thread_id:
                    try:
                        parsed["threadId"] = int(thread_id)
                    except (ValueError, TypeError):
                        parsed["threadId"] = thread_id
                    # Rewrite message to updated JSON
                    log_record["message"] = json.dumps(parsed)
        except Exception:
            # If parsing fails, keep the original message_with_tid
            pass

        # NEW: merge any custom fields passed via logging.*(..., extra={...})
        # Avoid duplicating standard LogRecord attributes.
        standard = {
            # keys we already set above
            "timestamp", "level", "appName", "message", "filename", "funcName",
            "lineno", "process", "thread",
            # standard LogRecord keys
            "name","msg","args","levelname","levelno","pathname","module",
            "exc_info","exc_text","stack_info","created","msecs","relativeCreated",
            "threadName","processName"
        }
        for k, v in record.__dict__.items():
            if k not in standard and not k.startswith("_"):
                # Ensure threadId is always an integer
                if k == "threadId" and v is not None:
                    try:
                        log_record[k] = int(v)
                    except (ValueError, TypeError):
                        log_record[k] = v
                else:
                    log_record[k] = v  # e.g., url, duration_ms, request_id, phase, etc.

        # Existing behavior: Extract and remove request_context if present in message
        match = self.request_context_pattern.search(record.getMessage() or "")
        if match:
            try:
                request_context = json.loads(match.group(1).replace("'", "\""))
                log_record["request_context"] = request_context
                record.msg = re.sub(self.request_context_pattern, "", record.getMessage())
            except json.JSONDecodeError:
                log_record["request_context"] = "Invalid request_context format"

            record.msg = record.getMessage().rstrip("| ")
            log_record["message"] = record.getMessage()

        # Include exception/stack if present
        if record.exc_info:
            log_record["exc_info"] = self.formatException(record.exc_info)
        if record.stack_info:
            log_record["stack"] = record.stack_info

        return json.dumps(log_record)


class FlushingStreamHandler(logging.StreamHandler):
    def emit(self, record):
        super().emit(record)
        self.flush()


# Configure the logger
handler = FlushingStreamHandler()
handler.setFormatter(JsonFormatter())

logging.basicConfig(
    level=log_level,
    handlers=[handler]
)


def _inject_thread_id(extra_fields: dict) -> dict:
    """Auto-inject threadId from context if not already provided."""
    if "threadId" not in extra_fields:
        tid = thread_id_var.get()
        if tid:
            try:
                extra_fields["threadId"] = int(tid)
            except (ValueError, TypeError):
                extra_fields["threadId"] = tid
    return extra_fields


# CHANGED: helpers now accept **extra_fields and pass them via `extra=...`
# Auto-inject threadId from context so OpenTelemetry picks it up
def log_info(message, **extra_fields):
    logging.getLogger(__name__).info(message, extra=_inject_thread_id(extra_fields))


def log_error(message, **extra_fields):
    # Extract exc_info if present (it's a reserved logging parameter, not an extra field)
    exc_info = extra_fields.pop('exc_info', False)
    logging.getLogger(__name__).error(message, exc_info=exc_info, extra=_inject_thread_id(extra_fields))


def log_debug(message, **extra_fields):
    logging.getLogger(__name__).info(message, extra=_inject_thread_id(extra_fields))
