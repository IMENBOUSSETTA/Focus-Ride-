from flask import Flask, request, jsonify
import detection  # ton detection.py

app = Flask(__name__)

@app.route("/detect", methods=["POST"])
def detect_driver():
    file = request.files['image']
    file_path = "temp.jpg"
    file.save(file_path)

    result = detection.detect_driver_status(file_path)

    return jsonify({"result": result})

if __name__ == "__main__":
    app.run(host="0.0.0.0", port=5000)
