
<html>
<!--  ----------- w1t.jsp ------------- -->      
<head>
<title>Table Generator</title>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">

<%@ include file="w1jbarg.jsp" %>

<m:exec expr='D ^%W1ARG' />
<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("W1G")' />
</m:if>
<m:exec expr='D ^W3CSS' /> 

<style>
#TbDop td {
 text-align:center
}

body, div, p {
  user-select: text;
}

</style>

<script>

<%@ include file="w1procg.jsp" %>

function OnKeyPress(ev)
{
 if ( ev.keyCode == 13 ) Edit()
 if ( ev.which == 13 ) Edit()
}

function Edit()
{
 var hrf=self.location.href
 hrf=HrefWithoutPrmS(hrf,"&GLNM")
 if ( hrf.indexOf("?")<0 ) hrf=hrf+"?JB="+GetJB()
 var glnm=GetVl("glob")
 var glob=GetVl("glob")
 if ( glob == "" )
 {
  var to="w4find.jsp?JB="+GetJB()+"&GL=TABLs&FIND=&ID=glob&DLM=\\"
  CallIfr(to,"ifr",self,10,"20%","80%","30%","15%")
  return
 }

 glob=glob.toUpperCase()
 GetId("glob").value=glob
 hrf=hrf+"&GLNM="+glob
 self.location.replace(hrf)
}

function Back2Ut()
{
 if (BackHref("HRFB")) return
 var to="w1u.jsp?JB="+GetJB() 
 self.location.replace(to)
}

function Submit()
{
 var prm="w1t.Submit;"
 prm=prm+GetVl("glob")+"~"+ClrVl("tbname")+"~"+ClrVl("key")+"~"+GetVl("keyln")+"~"+GetVl("keysug")+"~"
 prm=prm+ClrVl("data")+"~"+GetVl("dataln")+"~"+GetVl("datasug")+"<>"
 var tb=GetId("TbDop")
 var i
 for ( i=1 ; i < tb.rows.length ; i++ )
 {
  prm=prm+ClrVl("name"+i)+"~"
  prm=prm+ClrVl("ln"+i)+"~"
  prm=prm+ClrVl("sug"+i)+"~"
  prm=prm+ClrVl("glob"+i)+"~"
  prm=prm+ClrVl("must"+i)+"~"
  prm=prm+ClrVl("dflt"+i)+"<>"
 }
 prm=prm.substr(0,prm.length-2)
 //alert("prm="+prm)
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$SAVE^W1T(PRM)' varName='PRM' varValue='prm' />
 //alert("a="+a)
 if ( a !== "1" )
 {
   var msg=ParseTxt(a,";",1,1)
   var rkv=ParseTxt(a,";",2,2)
   MsgA(msg)
   if ( rkv !== "" && GetId(rkv) ) Focus(rkv)
   return
 }

 MsgA("DONE")
 Back()
}

function Back()
{ 
 var hrf=self.location.href
 hrf=HrefWithoutPrmS(hrf,"&GLNM")
 self.location.replace(hrf)
}

function OnLoad()
{
 GetId("glob").focus()
}

</script>

</head>

<body class="bodybg" onLoad="OnLoad()" onKeyPress="OnKeyPress(event)" >

<m:exec expr='D ^W1T' /> 

<iframe name="cwindow" id="ifr" class="ifr"></iframe>
</m:session>

</body> 
</html>


















































































