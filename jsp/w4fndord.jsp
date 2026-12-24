<html>
<head>
<title>Find Order</title>
<!-- ----------------------- w4fndord.jsp ----------------------- -->
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr="D ^%W1ARG,^W4CSS" /> 
<script>

<%@ include file="w1procg.jsp" %>

function Print(pc,fromdat,todat,code)
{
}

function ShowOrd(Nom)
{
 self.location.replace("w4ordvw.jsp?JB="+GetJB()+"&ORD="+Nom)
} 


function Back(msd)
 {
  var to="w4opt.jsp?JB="+GetJB()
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

 <iframe name="cwindow" id="ifrmsg" class="ifr"></iframe>

 <table class="hdvw" width="100%" border="1">
 <tr>
  <td dir="<m:out expr="$$^%W1DIR" />" class="sheetheader" >
   <m:exec expr='W $$^%W1DICT("FINDINGORDER")' />
  </td>
 </tr>
 </table>

<m:exec expr="D ^W4FNDORD" />

</m:session>
</body>
</html>



























