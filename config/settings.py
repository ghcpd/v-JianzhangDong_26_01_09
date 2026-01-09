import os

# Default to 'development' if ENV not set in the environment
ENV = os.getenv("ENV", "development")
