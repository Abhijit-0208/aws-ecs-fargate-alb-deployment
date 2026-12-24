# Stage 1: Build the React application
FROM node:20-alpine

# Set the working directory
WORKDIR /app

# Copy package.json and package-lock.json (or yarn.lock)
COPY package*.json ./

# Install dependencies
RUN npm install --force

# Copy the rest of the project files
COPY . .

EXPOSE 3000
# Build the React application
# RUN npm run start
CMD ["npm", "run", "start"]
