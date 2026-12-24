<html>
<!-- -------------------- w4chnprc.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<m:exec expr='D ^%W1ARG,^W3CSS,^W4IN S DTZ=$S($$GET^%W1PRM("W4LKH"):+$H,1:P1DZ)' />

<script>

<%@ include file="w1proc.jsp" %>

function Submit()
{
   var kvz=GetVl("kvz")
   var chn=GetVl("chn")
   var igul=GetVl("igul")
   var prm="w4chnprn.Submit;"+kvz+";"+chn+";"+igul
   //alert("prm="+prm)
   var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D CHNPRC^W4CHNPRC(PRM) W 1' varName='PRM' varValue="prm" />
   MsgA("DONE")
} 


function Back()
{
   if ( BackHref("HRFB",parent) ) return ;
   parent.location.replace("w4reports.jsp?JB="+GetJB())
} 

function OnLoad()
{
}

</script>
</head>

<body onLoad='OnLoad()' >

 <div align="center">
  <m:exec expr='D ^%W1HD("CHANGEPRICEGR")' />
  <br><br>
  <m:exec expr='D ^W4CHNPRC' />
</m:session>
 <iframe name="cwindow" id="ifr" class="ifr"></iframe>
</body>
</html>


















































































































































































