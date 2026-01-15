# Usar imagen base de Ubuntu 
FROM ubuntu:22.04

# Evitar prompts interactivos durante la instalación [cite: 182]
ENV DEBIAN_FRONTEND=noninteractive

# Actualizar e instalar Apache [cite: 183, 184]
RUN apt update && apt install apache2 -y && \
    apt clean && rm -rf /var/lib/apt/lists/*

# Copiar archivos desde el directorio src/ del host al contenedor [cite: 158, 187]
COPY src/ /var/www/html/

# Asegurar permisos correctos para el servidor web [cite: 188]
RUN chown -R www-data:www-data /var/www/html

# Exponer el puerto 80 [cite: 160, 189]
EXPOSE 80

# Iniciar Apache en primer plano [cite: 159, 190]
CMD ["apache2ctl", "-D", "FOREGROUND"]
