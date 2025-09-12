# Hands Trapezium

[![PyPI version](https://badge.fury.io/py/hands-trapezium.svg)](https://badge.fury.io/py/hands-trapezium)
[![Python Support](https://img.shields.io/pypi/pyversions/hands-trapezium.svg)](https://pypi.org/project/hands-trapezium/)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)
[![Tests](https://github.com/42sol-eu/hands_trapezium/workflows/Tests/badge.svg)](https://github.com/42sol-eu/hands_trapezium/actions)

A secure shell execution context manager for Python that provides controlled command execution with environment management, command allowlisting, and Docker integration.

## Features

- **Secure Command Execution**: Allowlist-based command execution for enhanced security
- **Environment Management**: Load and manage environment variables from files
- **Docker Integration**: Execute commands inside Docker containers
- **Context Management**: Clean global function injection for script-like usage
- **Rich Output**: Beautiful console output using Rich library
- **Type Safety**: Full type hints for better development experience

## Quick Start

```python
from hands_trapezium import ShellContext

# Basic usage with context manager
with ShellContext() as shell:
    # Allow specific commands
    shell.allow("echo")
    shell.allow("ls")
    
    # Execute commands securely
    result = shell.run("echo 'Hello, World!'")
    print(result.stdout)
    
    # Change directory
    shell.cd("/tmp")
    
    # List files
    result = shell.run("ls -la")
    print(result.stdout)
```

## Global Function Style

```python
from hands_trapezium import ShellContext

# Use global functions for script-like experience
with ShellContext():
    allow("git")
    allow("echo")
    
    # Functions are available globally within the context
    cd("/path/to/project")
    run("git status")
    run("echo 'Build complete'")
```

## Docker Integration

```python
from hands_trapezium import ShellContext

with ShellContext() as shell:
    shell.allow("docker")
    
    # Execute commands in containers
    result = shell.run_in("mycontainer", "ls /app")
    
    # Check if containers are running
    shell.depends_on(["web", "database"])
```

## Installation

```bash
pip install hands-trapezium
```

## Requirements

- Python 3.11+
- Rich library for console output
- Click for CLI interface

## Documentation

For comprehensive documentation, visit: [https://42sol-eu.github.io/hands_trapezium](https://42sol-eu.github.io/hands_trapezium)

## Contributing

Contributions are welcome! Please feel free to submit a Pull Request. For major changes, please open an issue first to discuss what you would like to change.

## License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## Author

Andreas Häberle - [42sol-eu](https://github.com/42sol-eu)
