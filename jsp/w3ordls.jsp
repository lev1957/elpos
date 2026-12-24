<html>
<head>
<title>Order List</title>
<!-- ----------------------- w3ordls.jsp ----------------------- -->
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr="D ^%W1ARG,^W3CSS" /> 
<script>

<m:exec expr="D NEWORD^%W1JS" />

<%@ include file="w1procg.jsp" %>

function Print(pc,fromdat,todat,code)
{
 var wn=self.location.replace("w3ordlsp.jsp?JB=<m:out expr='$G(%ARG("JB"))' />&PC="+pc+"&MEDAT="+fromdat+"&ADDAT="+todat+"&CODE="+code+"&FULLWIN=<m:out expr='$G(%ARG("FULLWIN"))' />")
}

function ShowOrd(jb,Nom)
{
 self.location.replace(PayPage()+"?JB="+jb+"&W3ORDLS="+Nom)
} 

function ClickOrdCSR(to)
{
 CallIfr(to,"ifr",self,10,"90%","90%","5%","5%")
}

function Back(msd)
 {
  var to="w3menu.jsp?JB=<m:out expr='$G(%ARG("JB"))' />&MSD="+msd+"&FULLWIN=1&PR800=<m:out expr='+$$GET^%W1PRM("PR800")' />&CODE=<m:out expr='$G(%ARG("CODE"))' />"
  //alert(to)
  self.location.replace(to)
 }

function ChangeCursor(El)
{
  El.style.cursor="pointer"
} 
</script>
</head>

<body>
<m:if expr='($G(%ARG("SHOW"))=2)=0'>
 <table class="hdvw" width="100%" border="1">
 <tr>
  <td dir="<m:out expr="$$^%W1DIR" />">
    <m:exec expr='D PUT^%W3DEB("W3ORDLS","JB=JB & CODE=CODE")' />
    <m:if expr='$G(CODE)'>
     <span style="color:white"><m:out expr='$$H2U^%L1FRM($$LKH^W3L(CODE))' /> : </span>
    </m:if>
    <m:out expr='$$^%W1DICT("ORDERLIST")' />
  </td>
 </tr>
 </table>
</m:if>
<m:exec expr="D ^W3ORDLS(0)" />

<iframe name="cwindow" id="ifr" class="ifr"></iframe>
</m:session>
</body>
</html>



























