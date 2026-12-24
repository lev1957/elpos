%W2MSG ; [ 03.05.07 17:20 ] [
 W "function PopMsg(MSG)",!
 W "{",!
 W "var p=window.createPopup()",!
 W "var pbody=p.document.body",!
 W "pbody.style.backgroundColor=""ffffcc""",!
 W "pbody.style.border=""solid black 2px""",!
 W "pbody.innerHTML=""<br><h3 style='text-align:center'>""+MSG+""</h3>""",!
 W "p.show(200,120,400,60,document.body)",!
 W "}",!
 Q
