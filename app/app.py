# ==========================================
# DEVOPS END TERM PROJECT
# Flask Web Application
# ==========================================

from flask import Flask, jsonify
from datetime import datetime

# Create Flask application
app = Flask(__name__)


# ==========================================
# 1. HOME PAGE
# ==========================================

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

            <p>Developer: Yuvraj Dalvi</p>

            <p>Version: 1.0</p>
        </body>
    </html>
    """


# ==========================================
# 2. APPLICATION HEALTH CHECK
# ==========================================

@app.route("/health")
def health():

    return jsonify({
        "status": "healthy",
        "application": "DevOps Flask App",
        "timestamp": datetime.now().isoformat()
    })


# ==========================================
# 3. PROJECT INFORMATION API
# ==========================================

@app.route("/info")
def info():

    return jsonify({
        "project": "DevOps End Term Project",
        "developer": "Yuvraj Dalvi",
        "version": "1.0",
        "technology": "Python Flask",
        "server": "Ubuntu Linux"
    })


# ==========================================
# 4. RUN APPLICATION
# ==========================================

if __name__ == "__main__":

    app.run(
        host="127.0.0.1",
        port=5000
    )
