# Use a small official Node image
FROM node:18-alpine

# Set working directory inside the container
WORKDIR /usr/src/app

# Copy package files and install dependencies (we don't really have any now)
COPY package*.json ./
RUN npm install

# Copy the rest of the app files
COPY . .

# Expose port 8080 (inside the container)
EXPOSE 8080

# Command to run the app
CMD ["npm", "start"]
