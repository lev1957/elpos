
<html>
<!--  ----------- w1lincom.jsp ------------- -->      
<head>
<title>Linux Commands</title>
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

function OnLoad()
{
}

</script>

</head>

<body class="bodybg" onLoad="OnLoad()" onKeyPress="OnKeyPress(event)" >

 <table class="hdvw" style="font-size:<m:out expr='$$^W3FSZ(16)' />;border:double 4px lightgrey" width="100%" >
  <tr>
   <td dir="LTR" width:95%">
    Useful Linux Commands
   </td>
   <td>
    <input type="button" value="Back" onClick="Back()" >
   </td>
  </tr> 
 </table>

 <m:exec expr='D ^W1LINCOM' /> 
</m:session>

</body> 
</html>


















































































