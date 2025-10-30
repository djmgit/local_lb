import os
from flask import Flask, request

app = Flask("__name__")

@app.before_first_request
def setup_host():
    app.config["hostname"] = os.uname()[1]

@app.route("/ping")
def ping():
    return f'hello from host: {app.config["hostname"]}\n', 200

if __name__ == "__main__":
    app.run("0.0.0.0", 55555)
