
<html>
<!-- --------------- W4DLVLK1.JSP ----------- -->
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">

<title>Custom Report</title>
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='D ^%W1ARG,^W3CSS' />

<head>
<script type="text/javascript" >
<%@ include file="w1procg.jsp" %>

function ShowOrd(ord,el) 
{  
 CurrentBorder(el)
 var to="w4ordvw.jsp?JB="+GetJB()+"&ORD="+ord+"&FIRST=1&SHOW=1&OPNWND=1"
 var wincsr=window.open(to,"","toolbar=yes,location=1,scrollbars=1,directories=1,width='90%',height='90%'");
} 

function Print()
{
  GetId("divbtn").style.display="none"
  self.print()
  Sleep(2)
  GetId("divbtn").style.display=""
}

function Close()
{
  parent.ifrHide("MUST")
}
</script>
</head>

<body>
 <m:exec expr='D ^W4DLVLK1($G(%ARG("CODE")),$G(%ARG("MEDAT")),$G(%ARG("ADDAT")))' /> 
</body>
</m:session>
</html>


































