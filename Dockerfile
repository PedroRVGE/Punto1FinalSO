# Imagen oficial de AWS Lambda para Python 3.11
FROM public.ecr.aws/lambda/python:3.11

# Directorio de trabajo esperado por Lambda
WORKDIR ${LAMBDA_TASK_ROOT}

# Copiamos primero requirements para aprovechar cache
COPY requirements.txt ${LAMBDA_TASK_ROOT}

# Instalamos dependencias
RUN pip install --no-cache-dir -r requirements.txt

# Copiamos el código de la aplicación
COPY app.py ${LAMBDA_TASK_ROOT}

# Handler de Lambda:
# app = nombre del archivo app.py
# mangum_handler = variable creada dentro de app.py
CMD ["app.mangum_handler"]