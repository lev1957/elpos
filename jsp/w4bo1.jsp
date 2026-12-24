
<html>
<!--  ----------- w4bo1.jsp ------------- -->      
<head>
<meta http-equiv="Content-Type" content="text/html; charset=utf-8">
<title>Call Center Back Office</title>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">

<%@ include file="w1jbarg.jsp" %>

<m:exec expr='S EEFROM="W4BO1" D ^%W1ARG K:$G(%ARG("NEW"))!$G(%ARG("FIRST")) JB,%ARG("JB")' />
<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("W4BO1")' />
</m:if>

<m:exec expr='D INIT^W4BO' /> 

<script>

<%@ include file="w1procg.jsp" %>

function RestRegistry()
{
 PutHrf("HRFB",HrefWithoutFirst(self))
 var to="w3msdrg.jsp?JB="+GetJB()+"&FIRST=1"
 self.location.replace(to)
}

function RestManaging()
{
 PutHrf("HRFOP",HrefWithoutFirst(self))
 var to="w5msd.jsp?JB="+GetJB()+"&CALLCENTER=1&BO1=1"
 self.location.replace(to)
}

function Exit()
{
 if ( BackHref("HREFMAIN") ) return ;

 self.location.replace("w4main.jsp?MSD=<m:out expr='$$GETP^%W1PRM("MSD")' />&NEW=1")
}
</script>

</head>

<body onLoad="OnLoad()" >

<iframe name="cwindow" id="ifr" class="ifr"></iframe>
<iframe name="cwindow" id="ifrmsg" class="ifr"></iframe>

 <table class="hdvw" style="font-size:<m:out expr='$$^W3FSZ(16)' />" width="100%" border="1">
  <tr>
   <td dir="<m:out expr="$$^%W1DIR" />">
    <m:out expr='$$H2U^%L1FRM($$^W3MSDG(MSD))' /> : 
    <m:out expr='$$^%W1DICT("MAINMENU")' />
   </td>
  </tr> 
 </table>
 <m:exec expr='D ^%W1WEBMN("BO1")' />
</m:session>

</body> 
</html>










