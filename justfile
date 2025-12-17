# Lists all the available commands
default:
  @just --list

# Run the project.
# If not present, it create a `.venv` folder containing the dedicated virtual environment
run:
  uv run src/__init__.py

# Run the tests.
test:
  uv run pytest tests/

# Check the code and tries to fix it
code_check:
  # Lint all files in the current directory.
  uv run ruff check --fix
  # Format all files in the current directory.
  uv run ruff format
  # Type checking
  uv run ty check

# Checks the code and fail if things are not ok
code_check_ci:
  # Lint all files in the current directory.
  uv run ruff check
  # Format all files in the current directory.
  uv run ruff format --check
  # Type checking
  uv run ty check