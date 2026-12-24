
<html>
<!--  ----------- w1g.jsp ------------- -->      
<head>
<title>Global Editor</title>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">

<%@ include file="w1jbarg.jsp" %>

<m:exec expr='D ^%W1ARG' />
<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("W1G")' />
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

function Edit()
{
 var glob=GetVl("glob")
 glob=glob.replace(/\(/g,'$28')
 glob=glob.replace(/\)/g,'$29')
 glob=glob.replace(/\"/g,'$22')
 glob=glob.replace(/\+/g,'$2B')
 glob=glob.replace(/\%/g,'$25')
 var to="w1g1.jsp?JB="+GetJB()+"&GLOB="+glob
 //alert("w1g.to="+to)
 self.location.replace(to)
}

function Back()
{
 if (BackHref("HRFB")) return
 var to="w1u.jsp?JB="+GetJB() 
 self.location.replace(to)
}


function OnLoad()
{
 GetId("glob").focus()
}

</script>

</head>

<body class="bodybg" onLoad="OnLoad()" onKeyPress="OnKeyPress(event)" >

<iframe name="cwindow" id="ifr" class="ifr"></iframe>
<iframe name="cwindow" id="ifrmsg" class="ifr"></iframe>

 <table class="hdvw" style="font-size:<m:out expr='$$^W3FSZ(16)' />;border:double 4px lightgrey" width="100%" border="0">
  <tr>
   <td dir="LTR">
    GLOBAL NAME : <input id="glob" type="text" size="40" >
    <input type="button" value="EDIT" onClick="Edit()" >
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


















































































