var elo=null

function ItemColor(ev,it,Id)
{
 if ( typeof Id == 'undefined' )
 {
  Id="itclr"
 }

 if ( elo !== null && elo !== undefined )  elo.style.border=""

 var ifrc=GetId("ifrcolor")

 var crd=GetMouseXY(ev)
 //alert("crd="+crd)
 var x=ParseTxt(crd,";",1,1)
 var y=ParseTxt(crd,";",2,2)
 y=y>300?+y-180:+y+20

 var iditclr=Id+it
 var el=GetId(iditclr)
 var bg=el.style.backgroundColor
 var fg=el.style.color
 var fg=el.style.border="black 2px solid"
 elo=el

 var to="w3itclr.jsp?JB="+GetJB()+"&BG="+bg+"&FG="+fg+"&IDTO="+iditclr
 ifrc.src=to

 ifrc.style.top=y
 ifrc.style.left="50%"
 ifrc.style.width="360px"
 ifrc.style.height="280px"
 ifrc.style.zIndex=100
 ifrc.style.visibility="visible"
}



