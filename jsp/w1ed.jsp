
<html>
<!--  ----------- w1ed.jsp ------------- -->      
<head>
<title>Programm editor</title>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">

<%@ include file="w1jbarg.jsp" %>

<m:exec expr='S EEFROM="W1ED" D ^%W1ARG' />
<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("W4ED")' />
</m:if>
<m:exec expr='S EEFROM="W1ED" D ^W3CSS D:$G(%ARG("MSD")) PUT^%W1PRM("MSD",%ARG("MSD"))' /> 
<m:exec expr='S EEFROM="W1ED" I +$G(MSD)=0 S MSD=$$GET^%W1PRM("MSD")' /> 

<script>

<%@ include file="w1procg.jsp" %>

function OnKeyPress(ev)
{
 if ( ev.keyCode == 13 ) Edit()
 if ( ev.which == 13 ) Edit()
}

function ShowPsw()
{
 noIfrHide=0;
 var fr=document.getElementById("ifr")
 var to="w4chkpsw.jsp?JB="+GetJB()
 fr.src=to
 //alert("src="+fr.src)
 fr.style.left="210px"
 fr.style.width="280px"
 fr.style.height="420px"
 fr.style.top="60px"
 fr.style.backgroundColor="white"
 fr.style.visibility="visible"
}

function PswOK()
{
}

function Edit()
{
 var prog=GetVl("prog")
 prog=prog.toUpperCase()
 GetId("prog").value=prog

 prog=prog.replace(/\%/g,"_")

 self.location.replace("w1ed1.jsp?JB="+GetJB()+"&PROG="+prog)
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
    Routine Name : <input id="prog" type="text" maxlength="8" size="10" onKeyUp="EnglishOnly(event,'prog')" >
    <input type="button" value="Edit" onClick="Edit()" >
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


















































































