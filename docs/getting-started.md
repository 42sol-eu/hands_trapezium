# Getting Started

Welcome to Hands Trapezium! This guide will help you get up and running quickly with secure shell command execution in Python.

## What is Hands Trapezium?

Hands Trapezium is a Python library that provides a secure and convenient way to execute shell commands with:

- **Security**: Command allowlisting prevents execution of unauthorized commands
- **Environment Management**: Load environment variables from files
- **Docker Integration**: Execute commands in Docker containers
- **Clean API**: Both object-oriented and script-like interfaces

## Basic Concepts

### Shell Class

The `Shell` class is the core of Hands Trapezium. It provides secure command execution with environment management.

```python
from hands_trapezium import Shell

# Create a shell instance
shell = Shell(cwd="/path/to/working/dir")

# Allow commands before executing them
shell.allow("echo")
shell.allow("ls")

# Execute commands
result = shell.run("echo 'Hello, World!'")
print(result.stdout)  # Output: Hello, World!
```

### ShellContext Manager

The `ShellContext` provides a more convenient way to use Shell functionality with automatic cleanup.

```python
from hands_trapezium import ShellContext

with ShellContext(cwd="/tmp") as shell:
    shell.allow("pwd")
    result = shell.run("pwd")
    print(result.stdout)  # Output: /tmp
```

### Global Functions

For script-like usage, ShellContext can inject functions globally:

```python
from hands_trapezium import ShellContext

with ShellContext():
    # These functions are now available globally
    allow("echo")
    allow("git")
    
    cd("/path/to/project")
    run("git status")
    run("echo 'Done!'")
```

## Your First Script

Let's create a simple script that demonstrates the key features:

```python
#!/usr/bin/env python3
"""
Simple deployment script using Hands Trapezium
"""

from hands_trapezium import ShellContext

def deploy_app():
    with ShellContext(cwd="/app") as shell:
        # Allow the commands we need
        shell.allow("git")
        shell.allow("docker")
        shell.allow("echo")
        
        try:
            # Pull latest code
            print("Pulling latest code...")
            shell.run("git pull origin main")
            
            # Build Docker image
            print("Building Docker image...")
            shell.run("docker build -t myapp:latest .")
            
            # Check if container is running
            print("Checking dependencies...")
            shell.depends_on(["database", "redis"])
            
            # Deploy new version
            print("Deploying new version...")
            shell.run("docker run -d --name myapp myapp:latest")
            
            print("Deployment complete!")
            
        except Exception as e:
            print(f"Deployment failed: {e}")
            return False
    
    return True

if __name__ == "__main__":
    deploy_app()
```

## Security Model

Hands Trapezium uses an allowlist-based security model:

1. **No commands are allowed by default**
2. **Commands must be explicitly allowed** using `allow()`
3. **Only the command name is checked**, not arguments
4. **Commands are validated** to exist on the system

```python
with ShellContext() as shell:
    # This will fail - command not allowed
    try:
        shell.run("rm -rf /")
    except PermissionError:
        print("Security working!")
    
    # Allow the command first
    shell.allow("echo")
    shell.run("echo 'This works!'")  # This succeeds
```

## Environment Management

Load environment variables from files:

```python
# Create an .env file
with open(".env", "w") as f:
    f.write("DATABASE_URL=postgresql://localhost/mydb\n")
    f.write("API_KEY=secret123\n")

# Use the environment file
with ShellContext(env_file=".env") as shell:
    db_url = shell.get_env_var("DATABASE_URL")
    print(f"Database URL: {db_url}")
    
    # Set additional variables
    shell.set_env_var("DEPLOYMENT", "production")
```

## Error Handling

Hands Trapezium provides detailed error handling:

```python
from hands_trapezium import ShellContext
import subprocess

with ShellContext() as shell:
    shell.allow("ls")
    
    try:
        # This will fail if directory doesn't exist
        result = shell.run("ls /nonexistent", check=True)
    except subprocess.CalledProcessError as e:
        print(f"Command failed with exit code {e.returncode}")
        print(f"Error output: {e.stderr}")
    except PermissionError as e:
        print(f"Security error: {e}")
```

## Next Steps

Now that you understand the basics, explore these advanced topics:

- [Basic Usage](user-guide/basic-usage.md) - Detailed usage examples
- [Advanced Features](user-guide/advanced-features.md) - Advanced configuration options
- [Docker Integration](user-guide/docker-integration.md) - Working with containers
- [API Reference](api/shell.md) - Complete API documentation
