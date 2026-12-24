<html>
<!-- -------------------- w4custsrv.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<m:exec expr='D ^%W1ARG,^W3CSS' />

<script>
<%@ include file="w1procg.jsp" %>

function Submit()
{
  var profit=GetVl("profit")
  var prm="w4ahmam.Submit;"+profit
  var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) S @$$^W4PRM@("PROFIT")=PRM W 1' varName='PRM' varValue='prm' />
  Back()
} 

function Back()
{
   if ( BackHref("HRFBACK") ) return ;
} 

function OnLoad()
{
}

</script>
</head>

<body onLoad='OnLoad()' >

 <div align="center">

  <table class="hdvw" style="font-size:<m:out expr='$$^W3FSZ(16)' />" width="100%" border="1">
  <tr>
   <td dir="<m:out expr="$$^%W1DIR" />">

     <span style="color:white"><m:out expr='$$H2U^%L1FRM($$^W3MSDG($$GET^%W1PRM("MSD")))' /> : </span>
     <m:out expr='$$^%W1DICT("SERVICEPARAMETERS")' />

   </td>
  </tr>
  </table>

 <br>

 <table dir="<m:out expr="$$^%W1DIR" />" border="0" width="40%" style="font-size:<m:out expr='$$^W3FSZ(12)' />">
   <tr>
      <td style="text-align:left">
        <m:out expr='$$^%W1DICT("PROFITPERCENT")' />
      </td>
      <td dir="LTR" >
       <input id="profit" type="text" maxlength="5" size="2"
        value="<m:out expr='$G(@$$^W4PRM@("PROFIT"))' />"
        onClick="this.select()" />
      </td>
      <td width="10%">&nbsp;</td>
      <td><m:exec expr='D ROUNDBUT^%W1JS("sbm",$$^%W1DICT("SUBMIT"),"Submit()","color:green","wh,22")' /></td>
      <td><m:exec expr='D ROUNDBUT^%W1JS("backid",$$^%W1DICT("BACK"),"Back()","color:red","wh,22")' /></td>
   </tr> 
  </table>

 </div>
 <iframe name="cwindow" id="ifr" class="ifr"></iframe>
</m:session>
</body>
</html>


















































































































































































