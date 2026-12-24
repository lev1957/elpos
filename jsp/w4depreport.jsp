<html>
<!-- -------------------- w4depreport.jsp ---------------- -->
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

function DepGraph(dep,yy,mm1,mm2,days,el)
{
  if ( typeof mm1 == 'undefined' ) mm1=1
  if ( typeof mm2 == 'undefined' ) mm2=12
  if ( typeof days == 'undefined' ) days=""

  CurrentBorder(el)

  var to="w4graphydep1.jsp?JB="+GetJB()+"&DEP="+dep+"&YY="+yy+"&MM1="+mm1+"&MM2="+mm2+"&DAYS="+days+"&LMAM=<m:out expr='$G(%ARG("LMAM"))' />"
  CallIfr(to,"ifr",self,10,"90%","80%","5%","10%")
  
}

function ClickMam(lmam)
{
  var hrf=self.location.href
  hrf=HrefWithoutPrmS(hrf,"&LMAM")
  hrf=hrf+"&LMAM="+lmam
  self.location.replace(hrf)
}

function ClickNoDms()
{
 var hrf=self.location.href
 hrf=HrefWithoutPrmS(hrf,"&NODMS")
 var depdms=GetId("depdms")
 var vl=0
 if (depdms)
 {
   if (!depdms.checked) vl=1
 }
 //alert("vl="+vl + " checked="+depdms.checked)
 hrf=hrf+"&NODMS="+vl
 self.location.replace(hrf)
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
  CompReport("W4DEPREP")
 </m:if>

 <m:if expr='$G(%ARG("SHOW"))=1'>
  parent.hd.location.replace("w4depback.jsp?JB="+GetJB()+"&REPN=W4DEPREP")
 </m:if>
</m:if>
}
</script>
</head>

<body onLoad='OnLoad()' >
 <m:if expr='$G(%ARG("SHOW"))=.5' >
  <m:exec expr='D PUT^%W1PRM("W4DEPREP",0) J PREP^W4DEPREP($G(%ARG("MM1")),$G(%ARG("MM2")),$G(%ARG("YY")),$G(%ARG("DAYS")),JB)' />
  <div align="center">
   <input type="text" id="work" size="<m:out expr='$$^W4WORKSZ' />">
  </div>
 </m:if>

 <m:if expr='$G(%ARG("SHOW"))=1' >
 <div align="center">
  <m:exec expr='D ^W4DEPREP' />
 </div>
 </m:if>

 <iframe name="cwindow" id="ifr" class="ifr"></iframe>
</m:session>
</body>
</html>


















































































































































































