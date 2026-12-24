<html>
<!--  --------------------- w6hzprt.jsp ------------ -->
<head>

<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<m:exec expr='S EEFROM="W3HZPRTN" D ^%W1ARG,^W3CSS' /> 

<%@ include file="w3dhtml.jsp" %>
<script>

var tbcur="";
var tbwas="~"; 
var abcwin

<%@ include file="w1procg.jsp" %>
<%@ include file="w4proc.jsp" %>
<%@ include file="w3clrshid.jsp" %>

<m:exec expr='D PARSE^%W1JS,NEWORD^%W1JS' /> 

function Comment2Kitchen(cd,shid,vl)
{
  if ( typeof shid == 'undefined' ) shid=""
  if ( typeof vl == 'undefined' ) vl=""

  if ( shid == "" ) shid="W6CMNT"

  //alert("w6hzprt.C2K. CD="+cd+"  SHID="+shid )

  var to="w4abc.jsp?JB="+GetJB()
  to=to+"&TXT=2~"+cd+"&SHID="+shid+"&VL="+vl+"&CAPS=1"

  abcwin=OpenNewWindow(to,50,150,800,500,true,"no")
}

function Parent()
{
  var pref=parent.location.href
  if ( pref.indexOf("w6edit.jsp") > -1 ) return parent
  return parent.parent
}

function ClearABC()
{
  if ( abcwin !== null ) CloseWindow(abcwin,1)

  var prm="w6hzprt.ClearABC"
  var a=<m:serverExec expr='D KILL^W4ABC W 1' varName='PRM' varValue='prm' />
  //alert("JB="+GetJB()+" ClearABC")
}

function Back2Menu()
{
  ClearABC()

  var it='<m:out expr='$$ESC^W6HZPRT($G(%ARG("ITEMSHOW")))' />'
  var cd=ParseTxt(it,"~",1,1)
  if ( Tsf(cd) ) 
  {
   ToKioskMenu()
  }
  else
  {
    ToKioskMenu(Parent())
  }
}

function Back2Ord()
{
  ClearABC()
  ToKioskOrder(Parent())
}

function Submit(prm)
{
  ClearABC()
  if ( typeof prm == undefined ) prm=""
  var it='<m:out expr='$$ESC^W6HZPRT($G(%ARG("ITEMSHOW")))' />'
  var cd=ParseTxt(it,"~",1,1)

  
  if ( Tsf(cd) ) 
  {
   //alert("Tsf")
   parent.frames[0].Submit(prm)
   return
  }


  var prm1="<m:out expr='$G(%ARG("SHID"))' />^0~"+it+"^"+GetVl("qnid")
  var a=<m:serverExec expr='W $$SETST^W3HZTSF(PRM)' varName='PRM' varValue='prm1' />;
  //alert("w6hzprt.Submit.prm="+prm+"  a="+a)
  if ( prm == "O" )
  {
    ToKioskOrder(Parent())
    return
  }
  
   ToKioskMenu(Parent())
}

function OnLoad()
{
}
</script>
</head>

 <body class="bodynext" style="height:100%;overflow:hidden;<m:out expr='$$BG^W4BGBODY' />" onLoad="OnLoad()">

 <m:exec expr="D ^W6HZPRT" /> 
</m:session>

</body>
</html>




























































































































































































































































