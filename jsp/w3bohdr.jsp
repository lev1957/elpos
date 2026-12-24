<html>
<head>
<!-- --------------------- W3BOHDR.JSP --------------------- -->
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">

<m:exec expr='S JB=$G(%ARG("JB")) D ^%W1ARG,^W3CSS D PUT^%W1PRM("MSDR",$G(%ARG("MSDR"))) S %W1LNG=$$GET^%W1PRM("LNG") S:%W1LNG["UNDEF" %W1LNG="H"' />

<%@ include file="w1jbarg.jsp" %>

<script>
<%@ include file="w1procg.jsp" %>
<%@ include file="w3bohdproc.jsp" %>

function OnLoad()
{
 var wd=screen.availWidth
 var hg=InnerHeight(self)
 var prm="w4main.OnLoad;"+wd+";"+hg
 //alert("prm="+prm)
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) N WD,HG S WD=$P(PRM,";"),HG=$P(PRM,";",2) D PUT^%W1PRM("WDSCR",WD),PUT^%W1PRM("HGSCR",HG) W 1' varName='PRM' varValue='prm' />

 Stam()
 <m:if expr='+$$GET^%W1PRM("PSW")=0&(+$$DLVWEB^W4DLVCSR=0)' >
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
    <m:out expr='$$^%W1DICT("BACKOFFICE")' />
   </td>
  </tr> 
 </table>
 <br>

<table class="tblmenu" id="menu" dir="<m:out expr='$$^%W1DIR' />" width="99%" border="0" >
<m:if expr='+$$GET^%W1PRM("PSW")=0&(+$$DLVWEB^W4DLVCSR=0)' > 
  <tr> 
   <td width="20%"><m:out expr='$$^%W1DICT("PASSWORD")' />&nbsp;<input type="password" id="pswid" name="psw" size="8" onKeyPress="if (event.keyCode ===13 ) {ShowHead();Delay()}" ></td>
   <td><m:exec expr='D ROUNDBUT^%W1JS("pswsbm",$$^%W1DICT("SUBMIT"),"ShowHead()","color:green","wh,22")' /></td>
  </tr> 
</m:if>

<m:if expr='$$GET^%W1PRM("PSW")!$$DLVWEB^W4DLVCSR' > 
 
 <tr>
   <td><m:exec expr='S EEFROM="W3BOHDR" N W3BOR S W3BOR="" D SELNAME^W3ORDLS(+$G(%ARG("MSDR")))' /></td>
   <td>&nbsp;</td>
   <td onClick='ToRestRegistry()'
     style="cursor:pointer;color:<m:out expr='$$MENUBO^W3CSS($$COLOR^W3CSS)'/>;font-size:<m:out expr='$$^W3FSZ(12)'/>;font-weight:bold"
     onMouseOver="this.style.color='blue'"
     onMouseOut="this.style.color='<m:out expr='$$MENUBO^W3CSS($$COLOR^W3CSS)'/>'"
   >
   <m:out expr='$$^%W1DICT("RESTREGISTRY")' />
   </td>
   <td>&nbsp;|&nbsp;</td>

   <td onClick='ToRestList()'
     style="cursor:pointer;color:<m:out expr='$$MENUBO^W3CSS($$COLOR^W3CSS)'/>;font-size:<m:out expr='$$^W3FSZ(12)'/>;font-weight:bold"
     onMouseOver="this.style.color='blue'"
     onMouseOut="this.style.color='<m:out expr='$$MENUBO^W3CSS($$COLOR^W3CSS)'/>'"
   >
   <m:out expr='$$^%W1DICT("RSTRNLIST")' />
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
    <m:out expr='$$^%W1DICT("OTHERREPORTS")' />
   </td>
   <td>&nbsp;|&nbsp;</td>

   <td style="color:<m:out expr='$$MENUBO^W3CSS($$COLOR^W3CSS)' />;font-size:<m:out expr='$$^W3FSZ(12)' />;font-weight:bold;cursor:pointer" onClick="ToTables()" >
    <m:out expr='$$^%W1DICT("TABLES")' />
   </td>

   <td>&nbsp;|&nbsp;</td>

  <m:if expr='+$$DLVWEB^W4DLVCSR=0' >
   <td onClick='ToFeedBack()'
      style="cursor:pointer; color:<m:out expr='$$MENUBO^W3CSS($$COLOR^W3CSS)' />;font-size:<m:out expr='$$^W3FSZ(12)'/>;font-weight:bold"
      onMouseOver="this.style.color='blue'"
      onMouseOut="this.style.color='<m:out expr='$$MENUBO^W3CSS($$COLOR^W3CSS)' />'"
   >
    <m:out expr='$$^%W1DICT("FEEDBACK")' />
   </td>
  </m:if>

  <m:if expr='+$$DLVWEB^W4DLVCSR' >
   <td onClick='Exit()'
      style="cursor:pointer; color:red;font-size:<m:out expr='$$^W3FSZ(12)'/>;font-weight:bold"
      onMouseOver="this.style.color='blue'"
      onMouseOut="this.style.color='red'"
   >
    <m:out expr='$$^%W1DICT("BACK")' />
   </td>
  </m:if>
 </tr>
 <tr>
   <td>&nbsp;</td>
   <td>&nbsp;</td>
   <td>&nbsp;</td>
   <td>&nbsp;</td>
   <td>&nbsp;</td>
   <td>&nbsp;</td>
   <td>&nbsp;</td>
   <td>&nbsp;</td>
   <td><select id="reports" onChange="ToOtherReports()">
       <option><m:out expr='$$^%W1DICT("CHOICEREPORT")' /></option>
       <option><m:out expr='$$^%W1DICT("ITEMSSALEREPORT")' /></option>
       <option><m:out expr='$$^%W1DICT("SENDORDERSPROTOCOL")' /></option>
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

