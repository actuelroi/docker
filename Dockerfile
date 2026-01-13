FROM node:20-alpine

# Create app user and group
RUN addgroup -S app && adduser -S app -G app

WORKDIR /app

# Copy package files first (better caching)
COPY package*.json ./

# Install dependencies as root
RUN npm install

# Copy rest of the app
COPY . .

# Change ownership
RUN chown -R app:app /app

# Switch to non-root user
USER app

EXPOSE 3000

CMD ["npm", "run", "dev"]
