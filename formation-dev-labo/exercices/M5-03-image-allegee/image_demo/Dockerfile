FROM python:3.12
WORKDIR /app
COPY . .
RUN pip install -r requirements.txt
ENV MOT_DE_PASSE=FAUX_SECRET_DE_LABO
CMD ["python","app.py"]
