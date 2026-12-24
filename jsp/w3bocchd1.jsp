<html>
<head>
<!-- --------------------- W3BOCCHD1.JSP --------------------- -->
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">

<%@ include file="w1jbarg.jsp" %>
<m:exec expr='S JB=$G(%ARG("JB")) D ^%W1ARG,^W3CSS D PUT^%W1PRM("PSWBO",$G(%ARG("OLD")))' />

<script>
<%@ include file="w1procg.jsp" %>
<%@ include file="w3bohdproc.jsp" %>

function Exit()
{
  var prm="w3bocchd1.Exit"
  var a=<m:serverExec expr='D KILL^%W1PRM("PSWBO") W 1' varName='PRM' varValue='prm' />
  BackHref("HRFBO",parent)
}

function Exit2Main()
{
  var prm="w3bocchd1.Exit2Main"
  var a=<m:serverExec expr='D KILL^%W1PRM("PSWBO") W 1' varName='PRM' varValue='prm' />
  BackHref("HRFMAIN",parent)
}

function OnLoad()
{
 Stam()
 <m:if expr='+$$GETP^%W1PRM("PSWBO")=0' >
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
    <m:out expr='$$^%W1DICT("BACKOFFICE")_" - "_$$H2U^%L1FRM($$NAME^W3MSDR($G(%ARG("MSDR"))))' /> 
   </td>
  </tr> 
</table>
<br>

<table class="tblmenu" id="menu" dir="<m:out expr='$$^%W1DIR' />" width="99%" border="0" >

<m:if expr='+$$GETP^%W1PRM("PSWBO")=0' > 
  <tr> 
   <td width="15%"><m:out expr='$$^%W1DICT("PASSWORD")' />&nbsp;<input type="password" id="pswid" name="psw" size="8" onKeyPress="if (event.keyCode ===13 ) {ShowHead();Delay()}" ></td>
   <td><m:exec expr='D ROUNDBUT^%W1JS("pswsbm",$$^%W1DICT("SUBMIT"),"ShowHead()","color:green","wh,22")' /></td>
   <td><m:exec expr='D ROUNDBUT^%W1JS("exit",$$^%W1DICT("BACK"),"Exit()","color:red","wh,22")' /></td>
   <td width="70%">&nbsp;</td>
  </tr> 
</m:if>

<m:if expr='$$GETP^%W1PRM("PSWBO")' > 
 
 <tr>
   <m:if expr='$$MMCC^W4PRM'>
    <td><m:exec expr='N W3BOR S W3BOR="" D SELNAME^W3ORDLS(+$G(%ARG("MSDR")))' /></td>
   </m:if>
   <td>&nbsp;</td>

   <td onClick='ToRestRegistry()'
     style="cursor:pointer;color:<m:out expr='$$MENUBO^W3CSS($$COLOR^W3CSS)'/>;font-size:<m:out expr='$$^W3FSZ(12)'/>;font-weight:bold"
     onMouseOver="this.style.color='blue'"
     onMouseOut="this.style.color='<m:out expr='$$MENUBO^W3CSS($$COLOR^W3CSS)'/>'"
   >
   <m:out expr='$$^%W1DICT("RESTREGISTRY")' />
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

    <td onClick='ToOtherReports()'
      style="cursor:pointer; color:<m:out expr='$$MENUBO^W3CSS($$COLOR^W3CSS)' />;font-size:<m:out expr='$$^W3FSZ(12)'/>;font-weight:bold"
      onMouseOver="this.style.color='blue'"
      onMouseOut="this.style.color='<m:out expr='$$MENUBO^W3CSS($$COLOR^W3CSS)' />'"
    >
    <m:out expr='$$^%W1DICT("REPORTS")' />
    </td>
    <td>&nbsp;|&nbsp;</td>

   <m:if expr='$$CC^W3BOR' >
   <td style="color:<m:out expr='$$MENUBO^W3CSS($$COLOR^W3CSS)' />;font-size:<m:out expr='$$^W3FSZ(12)' />;font-weight:bold;cursor:pointer" onClick="ToTables()" >
    <m:out expr='$$^%W1DICT("TABLES")' />
   </td>

   <td>&nbsp;|&nbsp;</td>

   <m:if expr='$$SHOWOPT^W3BOR'>
   <td style="color:<m:out expr='$$MENUBO^W3CSS($$COLOR^W3CSS)' />;font-size:<m:out expr='$$^W3FSZ(12)' />;font-weight:bold;cursor:pointer" onClick="ToService()" >
    <m:out expr='$$^%W1DICT("SERVICEPROGRAMMS")' />
   </td>

   <td>&nbsp;|&nbsp;</td>
   </m:if>
 </m:if>

   <td onClick='Exit()'
      style="cursor:pointer; color:red;font-size:<m:out expr='$$^W3FSZ(12)'/>;font-weight:bold"
      onMouseOver="this.style.color='blue'"
      onMouseOut="this.style.color='red'"
   >
    <m:out expr='$$^%W1DICT("BACK")' />
   </td>

   <td>&nbsp;|&nbsp;</td>

   <td onClick='Exit2Main()'
      style="cursor:pointer; color:red;font-size:<m:out expr='$$^W3FSZ(12)'/>;font-weight:bold"
      onMouseOver="this.style.color='blue'"
      onMouseOut="this.style.color='red'"
   >
    <m:out expr='$$^%W1DICT("BACK2MAIN")' />
   </td>
 </tr>

 <tr>
  <m:if expr='$$MMCC^W4PRM'>
   <td>&nbsp;</td>
  </m:if>
   <td>&nbsp;</td>
   <td>&nbsp;</td>
   <td>&nbsp;</td>
   <td>&nbsp;</td>
   <td>&nbsp;</td>
   <td>
      <select id="reports" onChange="ToOtherReports()">
       <option><m:out expr='$$^%W1DICT("CHOICEREPORT")' /></option>

      <m:if expr='+$$MAINCC^W3BOR=0'>
       <option><m:out expr='$$^%W1DICT("ITEMSSALEREPORT")' /></option>
      </m:if>
      <m:if expr='+$$MAINCC^W3BOR'>
       <option><m:out expr='$$^%W1DICT("WORKERSREPORTS")' /></option>
       <option><m:out expr='$$^%W1DICT("DLVORDERS")' /></option>
      </m:if>
      <m:if expr='+$$MAINCC^W3BOR=0'>
       <option><m:out expr='$$^%W1DICT("COMPENSATIONREPORT")' /></option>
      </m:if>
      </select>
   </td>
   <td>&nbsp;</td>
   <td>&nbsp;</td>
   </td>
   <td>&nbsp;</td>
   <td>&nbsp;</td>
 </tr> 
</m:if>
</table>
</div>
</m:session>
</body>
</html>




