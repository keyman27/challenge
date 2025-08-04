# Use specific version for better consistency and security
FROM node:3.22.1-alpine

# Set environment variables
ENV NODE_ENV=production

# Create app directory
WORKDIR /usr/src/app

# Install dependencies first for caching
COPY package*.json ./
RUN npm ci --only=production

# Copy the app source
COPY . .

# Non-root user for better security
RUN addgroup app && adduser -S -G app app
USER app

# Expose port
EXPOSE 3000

# Start the app
CMD ["node", "app.js"]
