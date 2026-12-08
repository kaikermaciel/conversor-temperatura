# Imagem da etapa de TESTE: roda Jest + cobertura, isolada do build
FROM node:20-alpine
WORKDIR /app

COPY package.json package-lock.json ./
RUN npm ci

COPY tsconfig.json jest.config.js ./
COPY src ./src
COPY tests ./tests

# Os testes rodam quando o container SOBE
CMD ["npm", "run", "test:coverage"]
