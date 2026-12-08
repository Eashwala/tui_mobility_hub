import json
from http.server import HTTPServer
from http.server import SimpleHTTPRequestHandler

from data import connections, cities

class Handler(SimpleHTTPRequestHandler):

    def do_GET(self):

        if self.path == "/health":
            self.respond({"status": "healthy"})

        elif self.path == "/connections":
            self.respond(connections)

        elif self.path == "/cities":
            self.respond(cities)

        else:
            super().do_GET()

    def respond(self, data):

        self.send_response(200)

        self.send_header(
            "Content-Type",
            "application/json"
        )

        self.send_header(
            "Access-Control-Allow-Origin",
            "*"
        )

        self.end_headers()

        self.wfile.write(
            json.dumps(data).encode()
        )

server = HTTPServer(
    ("0.0.0.0", 8000),
    Handler
)

print("Running on http://localhost:8000")

server.serve_forever()