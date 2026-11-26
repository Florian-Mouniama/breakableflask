# Image durcie : base récente et minimale, paquets à jour, pas de cache, utilisateur non root
FROM python:3.13-alpine

RUN apk upgrade --no-cache \
 && pip install --no-cache-dir --upgrade pip

WORKDIR /app
COPY requirements.txt .
# Installe les dépendances puis retire pip (qui embarque une vieille copie de setuptools) : inutile à l'exécution
RUN pip install --no-cache-dir -r requirements.txt \
 && python -m pip uninstall -y pip \
 && rm -rf /root/.cache /usr/local/lib/python3.13/ensurepip

COPY main.py .

RUN adduser -D -u 10001 appuser
USER appuser

EXPOSE 4000
CMD ["python", "main.py"]
