FROM n8nio/n8n:latest

# Render setea automáticamente la variable PORT
# Le decimos a n8n que la use
ENV N8N_PORT=$PORT
ENV N8N_HOST=0.0.0.0
ENV N8N_PROTOCOL=http
ENV N8N_BASIC_AUTH_ACTIVE=true
# (opcional) credenciales básicas para admin
ENV N8N_BASIC_AUTH_USER=admin
ENV N8N_BASIC_AUTH_PASSWORD=admin

# Exponemos el puerto que Render nos da
EXPOSE ${PORT}

# CMD en formato array (más seguro que string)
CMD ["n8n", "start"]
