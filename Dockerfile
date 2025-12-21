FROM node:18-alpine

WORKDIR /app

# Copy package files
COPY package*.json ./

# Install dependencies
RUN npm ci --only=production

# Copy application files
COPY . .

# Expose port (will be overridden at runtime)
EXPOSE 3000

# Start the application
CMD ["node", "server.js"]
