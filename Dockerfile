# Use Node for bundling JS
FROM node:18-bullseye

# Install dependencies
RUN apt-get update && apt-get install -y \
    openjdk-17-jdk \
    android-sdk \
    watchman \
    && rm -rf /var/lib/apt/lists/*

# Set working directory
WORKDIR /app

# Install Expo CLI
RUN npm install -g expo-cli eas-cli

# Copy project files
COPY package*.json ./
RUN npm install
COPY . .

# Expose Metro bundler port
EXPOSE 19000 19001 19002

# Start Expo in dev mode
CMD ["npx", "expo", "start", "--tunnel"]
