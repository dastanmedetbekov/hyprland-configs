#!/usr/bin/env python3
import http.server
import json
import os

# Файл, который будет читать Waybar
OUTPUT_FILE = "/tmp/waybar_super_productivity.json"
PORT = 15454

class RequestHandler(http.server.BaseHTTPRequestHandler):
    def do_POST(self):
        if self.path == '/update':
            content_length = int(self.headers['Content-Length'])
            post_data = self.rfile.read(content_length)
            
            try:
                data = json.loads(post_data)
                # Сохраняем JSON для Waybar
                with open(OUTPUT_FILE, 'w') as f:
                    # Waybar ожидает формат {"text": "...", "class": "..."}
                    json.dump(data, f)
            except Exception as e:
                print(f"Error parsing JSON: {e}")

            self.send_response(200)
            self.end_headers()
        else:
            self.send_response(404)
            self.end_headers()
            
    # Чтобы не спамить в логи
    def log_message(self, format, *args):
        return

def run():
    # Создаем дефолтный файл
    with open(OUTPUT_FILE, 'w') as f:
        json.dump({"text": "  SP: Waiting...", "class": "idle"}, f)
        
    server_address = ('127.0.0.1', PORT)
    httpd = http.server.HTTPServer(server_address, RequestHandler)
    print(f"Serving on port {PORT}...")
    httpd.serve_forever()

if __name__ == '__main__':
    run()
