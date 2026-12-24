<html>
<!-- -------------------- w4totyrrep.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<style>
table { cellpadding: 1px }
</style>

<m:exec expr='D ^%W1ARG,^W3CSS D KILL^%W1PRM("CSRPRINT")' />

<%@ include file="w3dhtml.jsp" %>

<script>

<%@ include file="w1proc.jsp" %>
<%@ include file="w3calc.jsp" %>

var cnt=0
var cnt1=0 
var sec=0 

function GrGraphWhat(kind,what,yy,mm1,mm2,el)
{
  if ( typeof mm1 == 'undefined' ) mm1=1
  if ( typeof mm2 == 'undefined' ) mm2=12

  CurrentBorder(el)

  var to="w4graphykvz1.jsp?JB="+GetJB()+"&KIND="+kind+"&WHAT="+what+"&YY="+yy+"&MM1="+mm1+"&MM2="+mm2+"&LMAM=<m:out expr='$G(%ARG("LMAM"))' />"
  //alert("to="+to)
  CallIfr(to,"ifr",self,10,"90%","80%","5%","10%")
  
}

function DepGraph(dep,yy,mm1,mm2,days,el)
{
  if ( typeof mm1 == 'undefined' ) mm1=1
  if ( typeof mm2 == 'undefined' ) mm2=12
  if ( typeof days == 'undefined' ) days=""

  CurrentBorder(el)
  
  var to="w4graphydep1.jsp?JB="+GetJB()+"&DEP="+dep+"&YY="+yy+"&MM1="+mm1+"&MM2="+mm2+"&DAYS="+days+"&W4TOTYR=1&LMAM=<m:out expr='$G(%ARG("LMAM"))' />"
  CallIfr(to,"ifr",self,10,"90%","80%","5%","10%")
}

function GrGraph(kvz,yy,mm1,mm2,days,el)
{
  if ( typeof mm1 == 'undefined' ) mm1=1
  if ( typeof mm2 == 'undefined' ) mm2=12

  CurrentBorder(el)

  var to="w4graphykvz1.jsp?JB="+GetJB()+"&KVZ="+kvz+"&YY="+yy+"&MM1="+mm1+"&MM2="+mm2+"&DAYS="+days+"&W4TOTYR=2&LMAM=<m:out expr='$G(%ARG("LMAM"))' />"
  CallIfr(to,"ifr",self,10,"90%","80%","5%","10%")
}

function ClickMam(lmam)
{
  var hrf=self.location.href
  hrf=HrefWithoutPrmS(hrf,"&LMAM")
  hrf=hrf+"&LMAM="+lmam
  self.location.replace(hrf)
}

function OnLoad()
{
<m:if expr='+$G(%ARG("PRINT"))' >
 ChangeFontSize(-4)
 self.print()
 var hrf=HrefWithoutFirst(self) 
 hrf=HrefWithoutPrmS(hrf,"&PRINT")
 self.location.replace(hrf)
 return
</m:if> 

<m:if expr='+$G(%ARG("PRINT"))=0' >
 <m:if expr='+$G(%ARG("SHOW"))=.5'>
  CompReport("W4TOTYR")
 </m:if>

 <m:if expr='$G(%ARG("SHOW"))=1'>
  var hrf=parent.hd.location.href
  hrf=HrefWithoutPrmS(hrf,"&SHOW") 
  hrf=HrefWithoutPrmS(hrf,"&WAIT") 
  hrf=HrefWithoutPrmS(hrf,"&YY") 
  hrf=HrefWithoutPrmS(hrf,"&MM1") 
  hrf=HrefWithoutPrmS(hrf,"&MM2") 
  hrf=HrefWithoutPrmS(hrf,"&MKRDAT") 
  hrf=hrf+"&YY=<m:out expr='$G(%ARG("YY"))' />&MM1=<m:out expr='$G(%ARG("MM1"))' />&MM2=<m:out expr='$G(%ARG("MM2"))' />&MKRDAT=<m:out expr='$G(%ARG("MKRDAT"))' />&SHOW=1"
  parent.hd.location.replace(hrf)
 </m:if>

</m:if>
}
</script>
</head>

<body onLoad='OnLoad()' >
 <m:if expr='$G(%ARG("SHOW"))=.5' >
  <m:exec expr='D PUT^%W1PRM("W4TOTYR",0) J PREP^W4TOTYR(JB,$G(%ARG("YY")),+$G(%ARG("MM1")),+$G(%ARG("MM2")),$G(%ARG("MKRDAT")))' />
  <div align="center">
   <input type="text" id="work" size="<m:out expr='$$^W4WORKSZ' />">
  </div>
 </m:if>

 <m:if expr='$G(%ARG("SHOW"))=1' >
 <div align="center">
  <m:exec expr='D ^W4TOTYR($G(%ARG("YY")),$G(%ARG("MM1")),$G(%ARG("MM2")))' />
 </div>
 </m:if>

 <iframe name="cwindow" id="ifr" class="ifr"></iframe>
</m:session>
</body>
</html>


















































































































































































