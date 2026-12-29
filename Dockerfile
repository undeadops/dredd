FROM python:3.15-alpine

ADD . /code

WORKDIR /code

RUN pip install -r requirements.txt
RUN python -m textblob.download_corpora

EXPOSE "5000"
CMD ["python", "app.py"]
