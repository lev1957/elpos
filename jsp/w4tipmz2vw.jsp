<html>
<head>
<!-- ----------------------- w4tipmz2vw.jsp ----------------------- -->
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='D ^%W1ARG,^W4CSS S WAITER=$$GET^%W1PRM("TIPMZWAITER")' /> 
<script>

<%@ include file="w1procg.jsp" %>

function MsgI(Txt,Prm)
 {
  var win=self
  var id="ifrmsg"
  MsgIfr(win,id,Txt,Prm,"","","","","300","1")
 }

function MsgClose()
 {
   document.getElementById("ifrmsg").style.visibility = "hidden"
   //BackHref("HRFB",parent)
   parent.location.replace("w4clk.jsp?JB="+GetJB()+"&VP=CLK&VZ=WORKERNUMBER&FIRST=1")
   return true
 }

function Back(msd)
 {
  var to="w4tipmz1.jsp?JB="+GetJB()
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
   <m:exec expr='W $$^%W1DICT("WAITER")' />  <m:out expr='WAITER_" "_$$H2U^%L1FRM($$^W4NAME(WAITER))' />
  </td>
 </tr>
 </table>

<m:exec expr='D VW^W4SCASK($G(%ARG("VP")),$G(%ARG("VZ")))' />

</m:session>
</body>
</html>



























