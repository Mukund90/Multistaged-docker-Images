#stage1 buider 
FROM python:3.12-slim as builder

#working directory for the app 
WORKDIR /install

COPY requirements.txt .

RUN pip install --no-cache-dir --prefix=/dependencies -r requirements.txt


#stage2 runtime environments 

FROM python:3.12-slim 

COPY --from=builder /dependencies /usr/local

WORKDIR /app

COPY ./src /app 

EXPOSE 5000

CMD ["python", "main.py"]