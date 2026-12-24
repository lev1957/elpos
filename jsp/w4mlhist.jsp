<html>
<!-- ----------- w4mlhist.jsp ------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
 
<m:exec expr='S EEFROM="W4HZORD" D ^%W1ARG,^W3CSS'  />
<%@ include file="w1jbarg.jsp" %>

<script>

<%@ include file="w1procg.jsp" %>
<%@ include file="w4procl.jsp" %>

function ClickLine(spk,vd,nom,par)
{
 <m:if expr='$G(%ARG("WIN"))="IFR"' >
  ShowSupplInvoice(spk,nom,'ifr',vd,'1',par)
  return
 </m:if>

 parent.ShowDoc(spk,vd,nom,par)
}

function Print()
{
 GetId("print").style.visibility="hidden"
 GetId("back").style.visibility="hidden"
 ;
 self.print()
}

function Back()
{
 parent.ifrHide('MUST')
}

function OnLoad()
{
 <m:if expr='$G(%ARG("WIN"))="IFR"' >
  style="background-color:white"
 </m:if>
}
</script>

</head>

<body onLoad="OnLoad()" >
 <m:exec expr='D ^W4MLHIST($G(%ARG("CODE")),$G(%ARG("VD")))' />

 <iframe name="cwindow" id="ifr" class="ifr"></iframe>
</m:session>

</body>
</html>


