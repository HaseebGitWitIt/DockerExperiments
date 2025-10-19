FROM python:3.9-slim-buster

WORKDIR /app

COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

COPY . .

EXPOSE 5000

# Run the Flask development server by invoking the app directly
# This will run the same as `python app.py` inside the container
CMD ["python", "app.py"]

# Note: the Flask dev server binds to 127.0.0.1 by default when using
# `app.run()` without a host. If you want the container to be reachable
# from outside the container, either modify `app.py` to call
# `app.run(host='0.0.0.0')` or change this CMD to use `flask run`
# with FLASK_RUN_HOST=0.0.0.0. I can update the Dockerfile to do that
# if you'd like.