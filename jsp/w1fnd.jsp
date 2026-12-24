
<html>
<!--  ----------- w1fnd.jsp ------------- -->      
<head>
<title>Find Files</title>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">

<%@ include file="w1jbarg.jsp" %>

<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("W4ED")' />
</m:if>
<m:exec expr='S EEFROM="W1ED" D ^W3CSS D:$G(%ARG("MSD")) PUT^%W1PRM("MSD",%ARG("MSD"))' /> 
<m:exec expr='S EEFROM="W1ED" I +$G(MSD)=0 S MSD=$$GET^%W1PRM("MSD")' /> 

<style>
body, div, p {
  user-select: text;
}
</style>

<script>

<%@ include file="w1procg.jsp" %>

function Back()
{
 if (BackHref("HRFB")) return
 var to="w1u.jsp?JB="+GetJB() 
 self.location.replace(to)
}

function Do()
{
 var dir=GetVl("dir")
 var name=GetVl("name")
 var size=GetVl("size")
 var ago=GetVl("ago")
 var exec=GetVl("exec")
 var hrf=self.location.href
 hrf=HrefWithoutPrmS(hrf,"&DOPRM")
 if ( hrf.indexOf("?")  == -1 ) hrf=hrf+"?JB="+GetJB()

 hrf=hrf+"&DOPRM="+dir+"~"+name+"~"+size+"~"+ago+"~"+exec
 self.location.replace(hrf)
}

function Back()
{
 <m:if expr='$L($G(%ARG("DOPRM")))'>
  var hrf=self.location.href
  hrf=HrefWithoutPrmS(hrf,"&DOPRM")
  self.location.replace(hrf)
  return
 </m:if>

 BackHref("HRFB")
}

function OnLoad()
{
 var el=GetId("dir")
 if (el) el.focus()
}

</script>

</head>

<body class="bodybg" onLoad="OnLoad()" onKeyPress="OnKeyPress(event)" >

 <m:exec expr='D ^W1FND' /> 
</m:session>

</body> 
</html>


















































































