from flask import Flask, jsonify
from datetime import datetime

# Create Flask application
app = Flask(__name__)

# Homepage
@app.route("/")
def home():
    return """
    <html>
        <head>
            <title>DevOps Project</title>
        </head>
        <body>
            <h1>Welcome to My DevOps Project!</h1>
            <p>Application successfully deployed using Python and Flask.</p>
            <p>Status: Running</p>
        </body>
    </html>
    """

# Health check endpoint
@app.route("/health")
def health():
    return jsonify({
        "status": "healthy",
        "application": "DevOps Flask App",
        "timestamp": datetime.now().isoformat()
    })

# Run application locally
if __name__ == "__main__":
    app.run(host="127.0.0.1", port=5000)
