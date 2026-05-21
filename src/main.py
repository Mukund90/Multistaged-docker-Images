from flask import Flask

app = Flask(__name__)

# Define a route for the home page 
@app.route('/home')
def home():
    return "welcome to the multistaged docker images"

@app.route('/')
def index():
    return "welcome to the index page"

if __name__ == '__main__':
    app.run(host="0.0.0.0", port=5000)