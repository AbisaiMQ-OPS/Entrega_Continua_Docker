# Imagen base de Python
FROM python:3.10-slim

# Carpeta dentro del contenedor
WORKDIR /app

# Copiamos los requirements primero
COPY requirements.txt .

# Instalamos dependencias
RUN pip install --no-cache-dir -r requirements.txt

# Copiamos el resto del código
COPY . .

# Exponemos el puerto de Flask
EXPOSE 5000

# Ejecutamos la aplicación
CMD ["python", "app.py"]
