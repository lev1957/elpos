
function OpenDraw()
{
 if (Dis()) return

 setCookie("PSW"+GetJB(),"OD",1)
 <m:if expr='$G(@$$^W4PRM@("SISPTM"))'>
 ShowPsw('SISPTM')
 return
 </m:if>

 OpenDraw1()
 ParentReload()
}

function ParentReload()
{
 <m:if expr='$G(%ARG("SOPT"))="POP"'> 
  parent.bot.Back2Menu("POP")
 </m:if>
}

function OpenDraw1()
{
 if (Dis()) return
 var prm="w4opt.OpenDraw1"
 //alert("OpenDraw1")
 var a=<m:serverExec expr='D OPENDRAW^W4OPT W 1' varName='PRM' varValue='prm' />
 MsgI("DONE")
}

function PaperFeed()
{
 if (Dis()) return
 //alert("PaperFeed")
 var prm="w4opt.PaperFeed"
 var a=<m:serverExec expr='D FEED^W4OPT W 1' varName='PRM' varValue='prm' />
}

function PaperCut()
{
 if (Dis()) return
 //alert("PaperFeed")
 var prm="w4opt.PaperCut"
 var a=<m:serverExec expr='D CUT^W4OPT W 1' varName='PRM' varValue='prm' />
}

function Calculator()
{
 if (Dis()) return
 //BOCalc()

 noIfrHide=0;
 var fr=document.getElementById("ifr")
 var to="w4kb.jsp?JB=<m:out expr='$G(JB)' />&CALC=1&MAXL=12"
 fr.src=to
 //alert("src="+fr.src)
 fr.style.left="33%"
 fr.style.width=Kf(300)+"px"
 if ( Small() ) fr.style.width="550px"
 fr.style.height=Kf(550)+"px"
 if ( Small() ) fr.style.height="700px"
 fr.style.top="60px"
 if ( Tablet() )
 { 
  fr.style.top="15px"
 }

 fr.style.backgroundColor="white"
 fr.style.visibility="visible"
}

function WidthPsw()
{
 if ( TabletValue() == '2' ) return "600px"
 if ( Small() ) return "550px"
 <m:if expr='$$1024^W4WDSCR'>
  return "280px"
 </m:if>
 return "350px"
}

function ShowPsw(lvl)
{
 if ( typeof lvl == 'undefined' ) lvl='2'

 noIfrHide=0;
 var fr=document.getElementById("ifr")
 var to="w4chkpsw.jsp?JB="+GetJB()+"&LVL="+lvl
 fr.src=to
 //alert("w4chkpsw.to="+to)
 fr.style.left="40%"
 if ( TabletValue() == '2' )  fr.style.left="10%"
 fr.style.width=WidthPsw()
 fr.style.height=Kf(580)+"px"
 fr.style.top="<m:out expr='$S($$1700^W4WDSCR:10,1:4)' />%"
 fr.style.backgroundColor="white"
 fr.style.visibility="visible"
 fr.style.overflow="hidden"
 //alert(1)
}

function Dis()
{
 var ifr=GetId("ifr")
 
 if (ifr !== undefined && ifr !== null )
  { if (ifr.style.visibility == 'visible' ) return true }

 var ifr=GetId("ifrmsg")
 
 if (ifr !== undefined && ifr !== null )
  { if (ifr.style.visibility == 'visible' ) return true }

 return false
}



