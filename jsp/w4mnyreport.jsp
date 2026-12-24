<html>
<!-- -------------------- w4mnyreport.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<style>
table { cellpadding: 1px }
</style>

<m:exec expr='D ^%W1ARG,^W3CSS' />

<%@ include file="w3dhtml.jsp" %>

<script>

<%@ include file="w1proc.jsp" %>
<%@ include file="w3calc.jsp" %>

var cnt=0
var cnt1=0 
var sec=0 

function ShowZ(dat)
{
 var to="w4zreport.jsp?JB="+GetJB()+"&MEDAT="+dat+"&ADDAT="+dat
 CallIfr(to,"ifr",self,10,"80%","90%","10%","5%")
}

function ClickIn(dt,sug)
{
 SetBorder(dt,sug)

 var to="w4rstgprvw.jsp?JB="+GetJB()+"&DT="+dt+"&SUG="+sug+"&IN=1"

 CallIfr(to,"ifr",self,10,"60%","80%","20%","10%")
}


function OnLoad()
{
 <m:if expr='+$G(%ARG("SHOW"))=.5'>
  //alert("CompReport")
  CompReport("W4MNYREP")
 </m:if>

 <m:if expr='$G(%ARG("SHOW"))=1'>
  parent.hd.location.replace("w4repback.jsp?JB="+GetJB())
 </m:if>
}

</script>
</head>

<body onLoad='OnLoad()' >
 <p id="waitrep" style="font-weight:bold;text-align:center" ></p>

 <m:if expr='+$G(%ARG("SHOW"))=.5' >
  <m:exec expr='D PUT^%W1PRM("W4MNYREP",0) J COMP^W4MNYREP($G(%ARG("MEDAT")),$G(%ARG("ADDAT")),JB)' />
  <div align="center">
   <span id="dat"></span><br>
   <input type="text" id="work" size="<m:out expr='$$^W4WORKSZ' />">
   <br>
   <m:out expr='$G(%ARG("MEDAT"))' /> - <m:out expr='$G(%ARG("ADDAT"))' />
  </div>
 </m:if>

 <m:if expr='$G(%ARG("SHOW"))=1' >
 <div align="center">
  <m:exec expr='D ^W4MNYREP' />
 </div>
 </m:if>

 <iframe name="cwindow" id="ifr" class="ifr"></iframe>
</m:session>
</body>
</html>


















































































































































































