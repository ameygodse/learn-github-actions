FROM python:3.12-slim

WORKDIR /app

# 1. Dependencies first: this layer is reused until requirements.txt changes
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# 2. Then the code, which changes more often
COPY app.py test_app.py ./

# 3. Run the tests during the build: failing tests means no image
RUN python -m unittest -v

CMD ["python", "-c", "from app import add; print('2 + 3 =', add(2, 3))"]
