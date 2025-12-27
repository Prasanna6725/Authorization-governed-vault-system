FROM node:18-alpine

# Set working directory
WORKDIR /app

# Install dependencies first (better layer caching)
COPY package.json package-lock.json ./
RUN npm install

# Copy the rest of the project
COPY . .

# Ensure entrypoint is executable
RUN chmod +x docker/entrypoint.sh

# Run deployment logic on container startup
CMD ["sh", "./docker/entrypoint.sh"]
