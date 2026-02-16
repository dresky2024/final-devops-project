from flask import Flask
from redis import Redis
import os

app = Flask(__name__)
# Подключаемся к контейнеру с именем 'redis'
redis = Redis(host='redis', port=6379)

@app.route('/')
def hello():
    count = redis.incr('hits')
    return f"<h1>DevOps Project v1.1</h1><p>Просмотров: {count}</p><p>Status: Managed by Docker Compose!</p>"

if __name__ == "__main__":
    app.run(host='0.0.0.0', port=5000)
