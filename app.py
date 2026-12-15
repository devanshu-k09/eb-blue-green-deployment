import os
from flask import Flask, jsonify

app = Flask(__name__)

VERSION_COLOR = os.getenv("APP_COLOR", "blue")
APP_VERSION = os.getenv("APP_VERSION", "1.0.0-blue")


@app.route("/", methods=["GET"])
def index():
    return jsonify({
        "service": "eb-blue-green-demo",
        "environment_color": VERSION_COLOR,
        "version": APP_VERSION,
        "status": "running",
    })


@app.route("/health", methods=["GET"])
def health():
    return jsonify({"status": "healthy", "version": APP_VERSION}), 200


if __name__ == "__main__":
    app.run(host="0.0.0.0", port=5000)
