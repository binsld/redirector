from flask import Flask, render_template

app = Flask(__name__)

@app.route("/*")
def hello_world():
    return render_template("meta.html")

@app.route("/hello")
def hello():
    return render_template("meta.html")
