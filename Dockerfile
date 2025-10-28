# ./Dockerfile
FROM node:lts-alpine3.22

WORKDIR /app

# Copy only the lockfile & package manifest first (for better caching)
COPY package.json yarn.lock ./

# Install dependencies with Yarn
RUN yarn install --frozen-lockfile

# Copy the rest of your source code
COPY . .

EXPOSE 3000

# Default command for dev mode
CMD ["yarn", "start:dev"]