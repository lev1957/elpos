function ShowRemaind(arg)
{
 if ( typeof arg == 'undefined' ) arg=""
 noIfrHide=0;
 var fr=document.getElementById("ifritra")
 var to="w4itend.jsp?JB="+GetJB()+arg
 if ( arg.indexOf('QNAIMAX')>-1 ) to="w4aimax.jsp?JB="+GetJB()+arg
 
 fr.src=to
 //alert("src="+fr.src)
 fr.style.left="5%"
 fr.style.width="90%"
 if (Small()) fr.style.width="540px"
 fr.style.height="80%"
 if (Small()) fr.style.height="540px"
 fr.style.top="10%"
 fr.style.backgroundColor="white"
 fr.style.visibility="visible"
}

function CloseRemaind()
{
 var fr=document.getElementById("ifritra")
 fr.style.visibility="hidden"
 fr.src=""
}

function RemaindError(a,win,dop)
{
 if ( typeof win == 'undefined' ) win=self

 <m:if expr='$$GRITVW^W4PRM'>
  win=POrd()
 </m:if>

 if ( typeof dop == 'undefined' ) dop=""

 var cerr=ParseTxt(a,":",1,1)
 //alert("w4showend.RemaindError.a="+a)

 if ( cerr == '0' )
 {
  //alert("win.href="+win.location.href)

  var txt=ParseTxt(a,":",2,25)
  if ( ParseTxt(txt,";",1,1) == "ITEMREMAINDER" )
  {
    win.ShowRemaind(ParseTxt(txt,";",2,20)+dop )
    return true 
  }

  if ( ParseTxt(txt,";",1,1) == "AIMAXOVR" )
  {
    //alert("win.href="+win.location.href)
    win.ShowRemaind("&QNAIMAX="+ParseTxt(txt,";",2,2))
    return true 
  }

  var prm=ParseTxt(txt,";",2,25)
  var txt=ParseTxt(txt,";",1,1)
  //alert("RemaindError. txt="+txt)

  MsgIfr(win,"ifrmsg",txt,prm)
  return true
 } 

 return false
}

function AIMaxError()
{
}




