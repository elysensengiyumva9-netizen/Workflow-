# Use Node.js 20 image
FROM node:20

# Set working directory
WORKDIR /usr/src/app

# Copy package.json and server.js
COPY package*.json ./
COPY app.js ./

# Install dependencies (none for this simple app)
RUN npm install

# Expose port
EXPOSE 3000

# Start the app
CMD ["node", "server.js"]
