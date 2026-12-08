# Imagem da etapa de BUILD: só compila o TypeScript (tsc)
FROM node:20-alpine
WORKDIR /app

# Dependências primeiro (aproveita cache de camadas)
COPY package.json package-lock.json ./
RUN npm ci

# Código-fonte e configs de compilação
COPY tsconfig.json tsconfig.build.json ./
COPY src ./src

# A compilação acontece quando o container SOBE
CMD ["npm", "run", "build"]
