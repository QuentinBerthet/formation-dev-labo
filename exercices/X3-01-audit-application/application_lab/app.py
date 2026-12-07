from flask import Flask,request
app=Flask(__name__)
DOCUMENTS={"public":"Texte public","prive":"Dossier fictif"}
@app.get("/")
def accueil():return "<h1>Mini laboratoire</h1><p>Visite /note?texte=bonjour</p>"
@app.get("/note")
def note():
    return "<p>"+request.args.get("texte","")+"</p>"  # entree volontairement non echappee
@app.get("/document/<nom>")
def document(nom):return DOCUMENTS.get(nom,"Absent") # permission absente dans ce labo
if __name__=="__main__":app.run(host="127.0.0.1",port=5060,debug=False)
