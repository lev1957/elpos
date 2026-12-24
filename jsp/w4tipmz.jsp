
<html>
<!--  ----------- w4tipmz.jsp ------------- -->      
<head>
<title>Back office</title>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">

<%@ include file="w1jbarg.jsp" %>

<m:exec expr='S EEFROM="W4TIPMZ" D ^%W1ARG' />
<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("W4TIPMZ")' />
</m:if>
<m:exec expr='S EEFROM="W4TIPMZ" D ^W4CSS D:$G(%ARG("MSD")) PUT^%W1PRM("MSD",%ARG("MSD"))' /> 
<m:exec expr='S EEFROM="W4TIPMZ" I +$G(MSD)=0 S MSD=$$GET^%W1PRM("MSD")' /> 

<script>

<%@ include file="w1procg.jsp" %>

function PswOK()
{
}

function ClickInd(ind,input)
{
  var to="w4tipmz1.jsp?JB="+GetJB()
  to=to+"&IND="+escape(ind)+"&INPUT="+input+"&FIRST=1"

  self.location.replace(to)
}

function Back()
{
  //alert("BACK")
  BackHref("HRFO",self)
}

function OnLoad()
{
}


</script>

</head>

<body onLoad="OnLoad()" >

<iframe name="cwindow" id="ifr" class="ifr"></iframe>
<iframe name="cwindow" id="ifrmsg" class="ifr"></iframe>

 <table class="hdvw" style="font-size:<m:out expr='$$^W3FSZ(16)' />" width="100%" border="1">
  <tr>
   <td dir="<m:out expr="$$^%W1DIR" />">
    <span style="color:white"><m:out expr='$$H2U^%L1FRM($$^W3MSDG(MSD))' /> : </span>
    <m:out expr='$$^%W1DICT("TIPMZ")' />
   </td>
  </tr> 
 </table>
 <m:exec expr='D ^W4TIPMZ' />
</m:session>

</body> 
</html>


















































































