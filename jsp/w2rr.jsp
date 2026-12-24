<html>
<!--  ----------- w2rr.jsp ------------- -->      
<head>
<title>Programm editor</title>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">

<%@ include file="w1jbarg.jsp" %>

<m:exec expr='S EEFROM="W1ED" D ^%W1ARG' />
<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("W2RR")' />
</m:if>
<m:exec expr='D ^W3CSS D:$G(%ARG("MSD")) PUT^%W1PRM("MSD",%ARG("MSD"))' /> 
<m:exec expr='I +$G(MSD)=0 S MSD=$$GET^%W1PRM("MSD")' /> 

<script>

<%@ include file="w1procg.jsp" %>

function OnKeyPress(ev)
{
 if ( ev.keyCode == 13 ) Edit()
 if ( ev.which == 13 ) Edit()
}

function Restore()
{
 var prog=GetVl("prog")
 prog=prog.toUpperCase()
 GetId("prog").value=prog

 prog=prog.replace(/\%/g,"_")
 
 if ( prog == "" )
 {
   alert("Global File must be filled !") 
return
 }

 var prm="w2rr.Restore;"+prog
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) S PRM="/home/gtmuser/"_PRM D ^%L2RI(PRM) W !!,"Done"' varName='PRM' varValue='prm' />
 alert(a)
}

function Back()
{
 if (BackHref("HRFB")) return
 var to="w1u.jsp?JB="+GetJB() 
 self.location.replace(to)
}

function OnLoad()
{
 SaveScrSize()
 GetId("prog").focus()
}

</script>

</head>

<body class="bodybg" onLoad="OnLoad()" onKeyPress="OnKeyPress(event)" >

<iframe name="cwindow" id="ifr" class="ifr"></iframe>
<iframe name="cwindow" id="ifrmsg" class="ifr"></iframe>

 <table class="hdvw" style="font-size:<m:out expr='$$^W3FSZ(16)' />;border:double 4px lightgrey" width="100%" >
  <tr>
   <td dir="LTR">
    Routine File to restore : <input id="prog" type="text" maxlength="8" size="10" onKeyUp="EnglishOnly(event,'prog')" >
    <input type="button" value="Restore" onClick="Restore()" >
   </td>
   <td width="20%" ></td> 
   <td>
    <input type="button" value="Back" onClick="Back()" >
   </td>
  </tr> 
 </table>
</m:session>

</body> 
</html>


















































































