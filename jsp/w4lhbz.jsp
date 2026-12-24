<html>
<!-- -------------------- w4lhbz.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='D ^%W1ARG,^W3CSS' />

<script>

<%@ include file="w1procg.jsp" %>

function PrintAndBack(prv)
{
 Print(prv)
 setTimeout(function(){Back()},PRINTDELAY)
}

function Print()
{
 var divbut=GetId("divbut")

 if ( divbut !== null && divbut !== undefined )
 {
  divbut.style.visibility="hidden"
  if ( +prv > 0 )
  {
   GetId("divcmnt").style.visibility="hidden"
  }
 }

 var divsign=GetId("divsign")
 if ( divsign !== null && divsign !== undefined )
 {
  divsign.style.visibility="visible"
 }

 ChangeFontSize(-1)

 self.print()
}

function Back()
{
   <m:if expr='$G(%ARG("WIN"))="IFR"' >
    parent.ifrHide("MUST")
    return
   </m:if>

   <m:if expr='$$^W4NOBACK' >
    return
   </m:if>
   //alert("BACK")
   BackHref("HRFPAY")
}  


function OnLoad()
{
  PrintAndBack()
}

</script>
</head>

<body onLoad='OnLoad()'
>

 <div align="center"
 <m:if expr='$G(%ARG("WIN"))="IFR"' >
  style="background-color:white"
 </m:if>
 >
  <m:if expr='$$LOGO^W4KOTHSB=0&(+$$NOHD^W4PRM=0)' >
   <%@ include file="w4myhd.jsp" %>
  </m:if>

 </div>

 <iframe name="cwindow" id="ifr" class="ifr"></iframe>

</m:session>

</body>
</html>


















































































































































































