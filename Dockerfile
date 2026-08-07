# Usa uma imagem oficial do Python leve
FROM python:3.11-slim

# Variáveis de ambiente para otimizar o Python no Docker
ENV PYTHONDONTWRITEBYTECODE=1
ENV PYTHONUNBUFFERED=1

# Define o diretório de trabalho dentro do container
WORKDIR /app

# Instala dependências do sistema necessárias para o PostgreSQL
RUN apt-get update \
    && apt-get install -y --no-install-recommends gcc libpq-dev \
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/*

# Instala o Poetry
RUN pip install poetry

# Copia os arquivos de dependência
COPY pyproject.toml poetry.lock /app/

# Configura o Poetry para não criar ambiente virtual (o container já é isolado) e instala as dependências
RUN poetry config virtualenvs.create false \
    && poetry install --no-interaction --no-ansi

# Copia o resto do código do projeto
COPY . /app/