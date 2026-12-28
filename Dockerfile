FROM  python:3.9.20-slim

RUN apt-get update && apt-get install -y build-essential libopenblas-dev libpq-dev && rm -rf /var/lib/apt/lists/*

# Setting Home Directory for containers
WORKDIR /app

# Installing python dependencies
COPY requirements.txt /app/requirements.txt


# Create virtual environment
RUN python3 -m venv venv
ENV PATH="/app/venv/bin:${PATH}"

# Upgrade pip
RUN pip install --upgrade pip

# Install dependencies
RUN pip install -r /app/requirements.txt

# Copy code to container
COPY . /app

# The git SHA this image was built from. The image is already tagged with it
# (ci-pipeline-prod.yaml), but nothing inside the container could read it, so there was no way
# to answer "is only the new code running?" before flipping a feature flag. The merchandising
# worker stamps this into `lease_owner` on every job claim, which turns that question into a
# single query against agents.merchandising_jobs.
ARG BUILD_SHA=unknown
ENV BUILD_SHA=${BUILD_SHA}

# Expose port 5000
EXPOSE 5000

# Assign permissions to entrypoint.sh
RUN chmod +x /app/entrypoint.sh

# Run entrypoint.sh
ENTRYPOINT ["/app/entrypoint.sh"]
