function ClickLkhCard()
{
 var to="w4custtb.jsp?JB="+GetJB()+"&FIRST=1"
 CallIfr(to,"ifr",self,10,"90%","94%","5%","5%")
}

function ClickSpkCard()
{
 var to="w4spktb.jsp?JB="+GetJB()+"&FIRST=1"
 CallIfr(to,"ifr",self,10,"90%","94%","5%","5%")
}


function OnLkhHotKeyPress(ev,el)
{
 var src
 var cd=ev.keyCode
 if ( !cd ) cd=ev.which

 //alert("cd="+cd) 

 if ( cd == 112 )
 { 
  ClickLkhCard()
  return
 }

 if ( cd == 113 )
 { 
  ClickSpkCard()
  return
 }
}














































































































































































