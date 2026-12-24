<html>
<!-- -------------------- w4deprkzrep.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<style>
#TblDep td { padding:3px }

</style>

<m:exec expr='D ^%W1ARG,^W3CSS' />

<%@ include file="w3dhtml.jsp" %>

<script>

<%@ include file="w1proc.jsp" %>
<%@ include file="w3calc.jsp" %>

var cnt=0
var cnt1=0 
var sec=0 

function Show()
{
 var hrf=HrefWithoutFirst(self) 
 hrf=HrefWithoutPrmS(hrf,"&BID")
 hrf=HrefWithoutPrmS(hrf,"&SHOW")
 hrf=hrf+"&BID="+GetVl("bid")+"&SHOW=.5"
 self.location.replace(hrf)
}

function ClickDep(dt,dep)
{
  var bid=GetVl("bid")
  var to="w4thnrep.jsp?JB="+GetJB()+"&DEP=1&MDEP="+dep+"&DAT="+dt+"&DEPRKZ=1&FIRST=1&BIDS="+bid
  CallIfr(to,"ifr",self,10,"90%","90%","5%","5%")
}

function OnLoad()
{

<m:if expr='+$G(%ARG("PRINT"))' >
 ChangeFontSize(-5)
 self.print()
 Sleep(3)
 var hrf=HrefWithoutFirst(self) 
 hrf=HrefWithoutPrmS(hrf,"&PRINT")
 self.location.replace(hrf)
 return
</m:if> 

<m:if expr='+$G(%ARG("PRINT"))=0' >
 <m:if expr='+$G(%ARG("SHOW"))=.5'>
  CompReport("W4DEPRKZ")
 </m:if>

 <m:if expr='$G(%ARG("SHOW"))=1'>
  parent.hd.location.replace("w4depback.jsp?JB="+GetJB()+"&REPN=W4DEPRKZ&NOSORT=<m:out expr='$G(%ARG("NOSORT"))'/>")
 </m:if>
</m:if>
}
</script>
</head>

<body onLoad='OnLoad()' >
 <m:if expr='$G(%ARG("SHOW"))=.5' >
  <m:exec expr='D PUT^%W1PRM("W4DEPRKZ",0) J PREP^W4DEPRKZ(JB,$G(%ARG("MEDAT")),$G(%ARG("ADDAT")),$G(%ARG("BID")))' />
  <div align="center">
   <input type="text" id="work" size="<m:out expr='$$^W4WORKSZ' />">
  </div>
 </m:if>

 <m:if expr='$G(%ARG("SHOW"))=1' >
 <div align="center">
  <m:exec expr='D ^W4DEPRKZ' />
 </div>
 </m:if>

 <iframe name="cwindow" id="ifr" class="ifr"></iframe>
</m:session>
</body>
</html>


















































































































































































