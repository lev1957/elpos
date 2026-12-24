<html>
<head>
<!-- --------------------- W3BOCCHD.JSP --------------------- -->
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">

<m:exec expr='S JB=$G(%ARG("JB")) D ^%W1ARG,^W3CSS D PUT^%W1PRM("MSDR",$G(%ARG("MSDR"))) S %W1LNG=$$GET^%W1PRM("LNG") S:%W1LNG["UNDEF" %W1LNG="H"' />

<%@ include file="w1jbarg.jsp" %>

<script>
<%@ include file="w1procg.jsp" %>
<%@ include file="w3bohdproc.jsp" %>

function ToBackOffice()
{
 PutHrf("HRFBO",HrefWithoutFirst())
 var to="w3bocchd1.jsp?JB="+GetJB()+"&MSDR=<m:out expr='$G(%ARG("MSDR"))' />&FIRST=1"
 self.location.replace(to)
}

function OnLoad()
{
 Stam()
 <m:if expr='+$$GETP^%W1PRM("PSW")=0' >
  PswFocus()
 </m:if>
}
</script>

</head>

<body onLoad='OnLoad()'>
<div align="center" >

 <table class="hdvw" style="font-size:<m:out expr='$$^W3FSZ(16)' />" width="100%" border="1">
  <tr>
   <td dir="<m:out expr="$$^%W1DIR" />">
    <m:out expr='$$^%W1DICT("TELEPHONECENTER")' />
   </td>
  </tr> 
 </table>
 <br>
<table class="tblmenu" id="menu" dir="<m:out expr='$$^%W1DIR' />" width="99%" border="0" >
 <tr>
   <td><m:exec expr='N W3BOR S W3BOR="" D SELNAME^W3ORDLS(+$G(%ARG("MSDR")))' /></td>

   <td>&nbsp;</td>

   <td onClick='ToRestList()'
     style="cursor:pointer;color:<m:out expr='$$MENUBO^W3CSS($$COLOR^W3CSS)'/>;font-size:<m:out expr='$$^W3FSZ(12)'/>;font-weight:bold"
     onMouseOver="this.style.color='blue'"
     onMouseOut="this.style.color='<m:out expr='$$MENUBO^W3CSS($$COLOR^W3CSS)'/>'"
   >
   <m:out expr='$$^%W1DICT("ORDERSRECEIVING")' />
   </td>
   <td>&nbsp;|&nbsp;</td>

   <td onClick='ToReceivedOrders()'
     style="cursor:pointer;color:<m:out expr='$$MENUBO^W3CSS($$COLOR^W3CSS)'/>;font-size:<m:out expr='$$^W3FSZ(12)'/>;font-weight:bold"
     onMouseOver="this.style.color='blue'"
     onMouseOut="this.style.color='<m:out expr='$$MENUBO^W3CSS($$COLOR^W3CSS)'/>'"
   > 
     <m:out expr='$$^%W1DICT("RECEIVEDORDERS")' />
   </td>

   <td>&nbsp;|&nbsp;</td>

   <td onClick='ToBackOffice()'
      style="cursor:pointer; color:<m:out expr='$$MENUBO^W3CSS($$COLOR^W3CSS)' />;font-size:<m:out expr='$$^W3FSZ(12)'/>;font-weight:bold"
      onMouseOver="this.style.color='blue'"
      onMouseOut="this.style.color='<m:out expr='$$MENUBO^W3CSS($$COLOR^W3CSS)' />'"
   >
    <m:out expr='$$^%W1DICT("BACKOFFICE")' />
   </td>

 </tr> 
</table>
</div>
</m:session>
</body>
</html>


