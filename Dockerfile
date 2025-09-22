# Usar Python 3.12 que ya incluye pip
FROM python:3.12

# Crear directorio de trabajo dentro del contenedor
WORKDIR /app

# Copiar dependencias
COPY requirements.txt .

# Instalar dependencias
RUN pip install --no-cache-dir -r requirements.txt

# Copiar toda la app
COPY . .

# Exponer puerto de Flask
EXPOSE 5000

# Comando para ejecutar la app
CMD ["python", "app.py"]
