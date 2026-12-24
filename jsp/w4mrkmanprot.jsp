<html>
<!-- -------------------- w4mrkmanprot.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='D ^%W1ARG,^W3CSS' />

<script>

<%@ include file="w1procg.jsp" %>

function ShowSales(dt,el)
{
  var elc=el.cells[0]
  if ( elc !==null && elc !== undefined )
  {
   CurrentBorder(elc)
  }
  var to="w4mrkmanit.jsp?JB="+GetJB()+"&DT="+dt
  CallIfr(to,"ifr",self,10,"94%","94%","3%","3%")
}

function Print()
{
  self.print()
}

function Close()
{
  self.location.replace("w3stam.jsp?JB="+GetJB())
}

function OnLoad()
{
}

</script>
</head>

<body onLoad='OnLoad()' >

<div id="divprot" align="center" > 
 <m:exec expr='D ^W4MRKMPR($G(%ARG("MEDAT")),$G(%ARG("ADDAT")))' />
</div> 

<iframe name="cwindow" id="ifr" class="ifr"></iframe>
</m:session>

</body>
</html>


















































































































































































