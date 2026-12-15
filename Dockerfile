# Utilisation d'une image Nginx légère
FROM nginx:alpine

# Suppression de la page par défaut de Nginx
RUN rm -rf /usr/share/nginx/html/*

# Copie des fichiers du site dans le répertoire web de Nginx
COPY . /usr/share/nginx/html

# Exposition du port 80
EXPOSE 80

# Démarrage de Nginx au premier plan
CMD ["nginx", "-g", "daemon off;"]