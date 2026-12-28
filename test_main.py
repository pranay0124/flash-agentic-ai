#!/usr/bin/env python3
"""
Main test runner - imports and runs all test modules
Provides aggregated test results across all modules
"""
import sys
import time
from datetime import datetime

# Import all test modules
from tests import test_utils, test_simple, test_services, test_currency_utils


def print_header():
    """Print test runner header."""
    print("🧪 Unit Test Runner")
    print("=" * 60)
    print(f"Started at: {datetime.now().strftime('%Y-%m-%d %H:%M:%S')}")
    print()


def print_module_header(module_name):
    """Print module test header."""
    print(f"📁 Running {module_name} tests...")
    print("-" * 40)


def print_module_summary(module_name, passed, failed, duration):
    """Print module test summary."""
    total = passed + failed
    status = "✅ PASSED" if failed == 0 else "❌ FAILED"
    print(f"\n📊 {module_name} Summary: {passed}/{total} passed ({duration:.2f}s) {status}")
    print()


def print_final_summary(results):
    """Print final aggregated summary."""
    total_passed = sum(r['passed'] for r in results)
    total_failed = sum(r['failed'] for r in results)
    total_tests = total_passed + total_failed
    total_duration = sum(r['duration'] for r in results)
    
    print("=" * 60)
    print("🏆 FINAL RESULTS")
    print("=" * 60)
    
    for result in results:
        module = result['module']
        passed = result['passed']
        failed = result['failed']
        total = passed + failed
        status = "✅" if failed == 0 else "❌"
        print(f"{status} {module:<20} {passed:>2}/{total:<2} tests passed")
    
    print("-" * 60)
    print(f"📈 TOTAL: {total_passed}/{total_tests} tests passed")
    print(f"⏱️  Total time: {total_duration:.2f} seconds")
    
    if total_failed == 0:
        print("🎉 ALL TESTS PASSED!")
        return True
    else:
        print(f"💥 {total_failed} tests FAILED!")
        return False


def run_all_tests():
    """Run all test modules and return aggregated results."""
    modules = [
        ("Simple Functions", test_simple),
        ("Utilities", test_utils),
        ("Currency Utils", test_currency_utils),
        ("Services", test_services),
    ]
    
    results = []
    
    for module_name, module in modules:
        print_module_header(module_name)
        
        start_time = time.time()
        try:
            passed, failed = module.run_tests()
        except Exception as e:
            print(f"❌ Error running {module_name} tests: {e}")
            passed, failed = 0, 1
        
        duration = time.time() - start_time
        print_module_summary(module_name, passed, failed, duration)
        
        results.append({
            'module': module_name,
            'passed': passed,
            'failed': failed,
            'duration': duration
        })
    
    return results


def main():
    """Main test runner function."""
    print_header()
    
    # Run all tests
    results = run_all_tests()
    
    # Print final summary
    success = print_final_summary(results)
    
    # Exit with appropriate code
    sys.exit(0 if success else 1)


if __name__ == "__main__":
    main()
