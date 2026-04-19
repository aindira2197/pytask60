from flask import Flask, request, send_file
from werkzeug.utils import secure_filename
import os

app = Flask(__name__)

uploads_dir = 'uploads'
if not os.path.exists(uploads_dir):
    os.makedirs(uploads_dir)

@app.route('/upload', methods=['POST'])
def upload_file():
    if request.method == 'POST':
        file = request.files['file']
        filename = secure_filename(file.filename)
        file.save(os.path.join(uploads_dir, filename))
        return 'File uploaded successfully'

@app.route('/download/<filename>', methods=['GET'])
def download_file(filename):
    file_path = os.path.join(uploads_dir, filename)
    if os.path.exists(file_path):
        return send_file(file_path, as_attachment=True)
    else:
        return 'File not found', 404

@app.route('/files', methods=['GET'])
def get_files():
    files = os.listdir(uploads_dir)
    return {'files': files}

@app.route('/delete/<filename>', methods=['DELETE'])
def delete_file(filename):
    file_path = os.path.join(uploads_dir, filename)
    if os.path.exists(file_path):
        os.remove(file_path)
        return 'File deleted successfully'
    else:
        return 'File not found', 404

if __name__ == '__main__':
    app.run(debug=True)

from flask import jsonify
from flask_cors import CORS

CORS(app)

@app.errorhandler(404)
def not_found(error):
    return jsonify({'error': 'Not found'}), 404

@app.errorhandler(500)
def internal_error(error):
    return jsonify({'error': 'Internal server error'}), 500

from logging import FileHandler, DEBUG
file_handler = FileHandler('app.log')
file_handler.setLevel(DEBUG)

app.logger.addHandler(file_handler)

from logging.handlers import RotatingFileHandler
file_handler = RotatingFileHandler('app.log', maxBytes=10000, backupCount=1)
file_handler.setLevel(DEBUG)
app.logger.addHandler(file_handler)

app.config['UPLOAD_FOLDER'] = uploads_dir

app.config['MAX_CONTENT_LENGTH'] = 16 * 1024 * 1024

from flask import abort
@app.route('/large_upload', methods=['POST'])
def large_upload():
    if request.content_length > app.config['MAX_CONTENT_LENGTH']:
        abort(413)
        return 'File too large', 413
    file = request.files['file']
    filename = secure_filename(file.filename)
    file.save(os.path.join(uploads_dir, filename))
    return 'File uploaded successfully'