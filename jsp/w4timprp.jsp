<html>
<!-- -------------------- w4timprp.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<m:exec expr='D ^%W1ARG,^W3CSS,^W4CSS' />

<script>
<%@ include file="w1procg.jsp" %>

function ShowOrd(ord)
{
 var to="w4ordvw.jsp?JB="+GetJB()+"&ORD="+ord+"&FIRST=1"

 CallIfr(to,"ifr",self,10,"94%","98%","3%","1%")
}

function Submit()
{
  var dat=GetVl("DAT:D")
  var to=self.location.href
  to=HrefWithoutPrmS(to,"&DAT")
  to=to+"&DAT="+dat
  self.location.replace(to)
}

function Print()
{
 ChangeFontSize(-1,self)
 self.print()
 setTimeout('ChangeFontSize(1,self)',3000)
} 

function Back()
{
 BackHref("HRFB")
} 


</script> 
</head>

<body>

 <m:exec expr='D ^W4TIMPRP' />

<iframe name="cwindow" id="ifr" class="ifr"></iframe>
<iframe name="cwindow" id="ifrmsg" class="ifr"></iframe>
</body>
</m:session>
</html>


















































































































































































