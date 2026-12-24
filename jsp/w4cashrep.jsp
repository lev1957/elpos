<html>
<!-- -------------------- w4cashrep.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='D ^%W1ARG I $G(%ARG("FIRST")) D KILL^%W1PRM("CASHCUR")' />
<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("W4CASH")' />
</m:if>
<m:exec expr='D ^W3CSS' />

<head>
<script>
<%@ include file="w1proc.jsp" %>
<%@ include file="w4procl.jsp" %>

function Submit()
{
 self.location.replace("w4cashrep.jsp?JB="+GetJB()+"&MEDAT="+Dat("MEDAT")+"&ADDAT="+Dat("ADDAT"))
}

function OnClickTr(el,sh,vtn,org,nom) 
{
 var prm="w4cashrep.OnclickTr-c;"+sh
 var c=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D PUT^%W1PRM("CASHCUR",PRM) W 1' varName='PRM' varValue='prm' />

 SaveScrollY(self,"SCRY")
 if ( vtn == '1' )
 {
  var to="w4lcbcr.jsp?JB="+GetJB()+"&LKH="+org+"&NOM="+nom+"&SHOW=1"
 }
 if ( vtn == '2' )
 {
  PutHrf("HRFHBPY",HrefWithoutFirst(self))
 }

 if ( vtn == '3' )
 {
  var to="w4ordvw.jsp?JB="+GetJB()+"&ORD="+nom+"&VIEW=1"
 }
 //alert("to="+to)
 CurrentBorder(el.cells[2])

 CallIfr(to,"ifr",self,10,"96%","96%","2%","2%")
 return;
}

function Print()
{
 var divexc=GetId("excel")
 if (divexc !== null && divexc !== undefined )
 { 
  divexc.innerHTML="<m:out expr='$$^W4PRESEK' /><hr>"
  divexc.style.testAlign="center"
 }

 GetId("divbut").style.visibility="hidden"
 self.print()

 setTimeout(function(){Back()},PRINTDELAY)
}

function Back()
{
 BackHref("HRFB")
}

function Search()
{
 var srch=ClrVl("NOMDOC") 
 var hrf=HrefWithoutFirst(self) 
 hrf=HrefWithoutPrmS(hrf,"&NOMDOC")
 hrf=hrf+"&NOMDOC="+srch
 self.location.replace(hrf)
}

function OnLoad()
{
 SetScrollY("SCRY")
}

</script>
</head>
<body onLoad="OnLoad()" >
 <div align="center">
 <m:exec expr='D ^%W1HD("CASHREPORT")' />
 </div>

 <m:exec expr='D ^W4DCASH' />
 <iframe name="cwindow" id="ifr" class="ifr"></iframe>
</body>
</m:session>
</html>


















































































































































































