# Use official Node image
FROM node:20

# Set working directory
WORKDIR /app

# Copy everything
COPY . .

# Install dependencies with yarn
RUN corepack enable && yarn install --frozen-lockfile

# Build
RUN yarn build

# Expose n8n port
EXPOSE 5678

# Start n8n
CMD ["yarn", "start"]
