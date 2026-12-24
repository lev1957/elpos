<html>
<!-- -------------------- w4maazan.jsp ---------------- -->
<head>
<meta http-equiv="Content-Type" content="text/html; charset=utf-8">
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='D ^%W1ARG,^W3CSS' />

<style>
 table { font-size:<m:out expr='$$^W3FSZ(10)' />}

 th { background-color:brown;
      color:white;
    }

 .totdat {
    background-color:#eaeaea; 
    font-size:<m:out expr='$$^W3FSZ(10)' />;
    font-weight:bold;
    text-align:center;
 } 

 .normdep {
    font-size:<m:out expr='$$^W3FSZ(10)' />;
 } 

 .totdep {
    background-color:yellow; 
    font-size:<m:out expr='$$^W3FSZ(10)' />;
    font-weight:bold
 } 
</style> 

<%@ include file="w3dhtml.jsp" %>

<script>

<%@ include file="w1proc.jsp" %>
<%@ include file="w4proc.jsp" %>
<%@ include file="w4procl.jsp" %>
<%@ include file="w3calc.jsp" %>
<%@ include file="w4mnrep.jsp" %>

var cnt=0
var cnt1=0 
var sec=0 

function ShowZ(link)
{
   var fr=GetId("ifr")
   fr.style.width="50%"
   fr.style.height="90%"
   fr.style.top="30px"
   fr.style.left="25%"
    
   var to="w4copyzrep.jsp?JB="+GetJB()+"&DAT="+link+"&SHOW=1&FIRST=1&OPT=ZMANY&NOBODY=1"
   fr.src=to
   fr.style.backgroundColor="white"
   fr.style.visibility="visible"
}

var t
var t1=0 
function CompReport()
{
 var prm="w4maazan.Compute"
 var a=<m:serverExec expr='W +$$GETP^%W1PRM("W4MAAZAN")' varName='PRM' varValue='prm' />
 a=Trim(a)

 if ( a == '1' )
 {
  clearTimeout(t)
  var hrf = HrefWithoutFirst(self)
  hrf = HrefWithoutPrmS(hrf,"&SHOW")

  self.location.replace(hrf+"&SHOW=1")
  return
 } 

 if ( a == '0' )
 {
   t1=t1+1
   var w=GetVl("work")
   if (w.length > 250 ) w = ""
   else w=w+"|" 
   GetId("work").value=w
   t=setTimeout(function(){CompReport()},1000)
 } 
}

var elold=null

function ShowDep(el,dep,dt1,dt2)
{
  if ( elold !== null ) elold.style.border=""
  el.cells[0].style.border="2px brown solid"
  elold=el.cells[0]

  var to="w4depprt.jsp?JB="+GetJB()+"&DEP="+dep+"&DT1="+dt1+"&DT2="+dt2+"&RKZ=<m:out expr='$G(%ARG("RKZ"))'/>"
  
  //alert("to="+to)
  CallIfr(to,"ifr",self,10,"98%","98%","1%","1%")
}

function OnLoad()
{
 <m:if expr='+$G(%ARG("SHOW"))=.5'>
  CompReport()
 </m:if>

 <m:if expr='$G(%ARG("SHOW"))=1'>
  parent.hd.location.replace("w4maazback.jsp?JB="+GetJB()+"&RKZ=<m:out expr='$G(%ARG("RKZ"))' />&MNREP=<m:out expr='$G(%ARG("MNREP"))' />&PRTNODEP=<m:out expr='$G(%ARG("PRTNODEP"))' />")
 </m:if>
}

</script>
</head>

<body onLoad='OnLoad()' onMouseDown="ifrHide('MUST')" >
 <m:if expr='$G(%ARG("SHOW"))=.5' >
  <m:exec expr='D PUT^%W1PRM("W4MAAZAN",0) J ^W4MAAZJ($G(%ARG("MEDAT")),$G(%ARG("ADDAT")),$G(%ARG("RKZ")),JB)' />
  <div align="center">
   <input type="text" id="work" size="<m:out expr='$$^W4WORKSZ' />">
  </div>
 </m:if>

 <m:if expr='$G(%ARG("SHOW"))=1' >
  <m:exec expr='D ^W4MAAZAN($G(%ARG("MEDAT")),$G(%ARG("ADDAT")),$G(%ARG("RKZ")))' />
 </m:if>
 <iframe name="cwindow" id="ifr" class="ifr"></iframe>
</m:session>
</body>
</html>


















































































































































































