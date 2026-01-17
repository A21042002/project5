from flask import Flask,render_template,request,redirect
import mysql.connector
connection = mysql.connector.connect(host= "localhost" ,user= "root" ,password="",database= "EMI" )
app = Flask(__name__)
@app.route( "/" )
def index():
    return render_template("home.html")


@app.route( "/about",methods = [ "GET","POST"])
def about():
    try:
        cname = request.form["cname"]
        mob_no = request.form["mob_no"]
        lamt = request.form["lamt"]
        roi = request.form["roi"]
        year = request.form["year"]
        cur = connection.cursor()
        cur.execute("INSERT INTO`cus_info`(`cname`,`mob_no`,`lamt`,`roi`,`year`)VALUES(%s,%s,%s,%s,%s)",(cname,mob_no,lamt,roi,year))
        connection.commit()
        return redirect("/")
    except Exception as e:
        return (str(e))
if __name__ ==  "__main__" :
    app.run(debug=True)