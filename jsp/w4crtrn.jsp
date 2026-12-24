<html>
<!-- ----------- w4crtrn.jsp ------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='S EEFROM="W4CRTRN" D ^%W1ARG,^W4CSS' />

<script>
<%@ include file="w1procg.jsp" %>

function Print()
{
 GetId("divbut").style.visibility="hidden"
 setTimeout(function(){self.print()},1000)
 AskCopy()
}

function CSRPrint(asm,dat)
{
 var prm="w4crtrn.CSRPrint;"+asm+";"+dat
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$^W4DUMP(PRM)' varName='PRM' varValue='prm' />
 a=Trim(a)
 var er=ParseTxt(a,";",1,1)
 var er1=ParseTxt(a,";",2,2)
 if ( er == 0 ) { MsgIfr(self,"ifrmsg","PRINTED") }
 else { MsgIfr(self,"ifrmsg",er1,er) } 

}

function AskCopy()
{
 <m:if expr='+$G(%ARG("ASKCOPY"))=0'>
  <m:if expr='+$$ASKCOPY^W4PRM=0'>
   DoCopy()
   return
  </m:if>
 </m:if>

 <m:if expr='+$G(%ARG("ASKCOPY"))=2'> // -- NO ASK
  Back()
  return
 </m:if>

 var fr=document.getElementById("ifrmenu")
 PrmIfr(fr,<m:out expr='$$^W4KF(300)' />,<m:out expr='$$^W4KF(300)' />)
 fr.src="w4yesno.jsp?JB="+GetJB()+"&ASK=DOCOPY&YES=parent.DoCopy()&NO=parent.Back()"
}

function DoCopy()
{
 //alert("docopy")
 CopyPutHrf("HRFS","HRFB")
 self.location.replace("w4backupn.jsp?JB="+GetJB()+"&SHVA=1&FIRST=1")
}

function Back()
{
 <m:if expr='+$G(%ARG("ASKCOPY"))=2'>
 if ( BackHref("HRFB") ) return
</m:if>

 if ( BackHref("HRFS") ) return

 hrf="w4bo.jsp?JB="+GetJB()
 self.location.href=hrf
}

function OnLoad()
{
} 
</script>

</head>
<body onLoad='OnLoad()' >

<m:exec expr='D ^W4CRTRN' />

<iframe name="crtrn" id="ifrmenu" class="ifr"></iframe>
<iframe name="crtrn" id="ifrmsg" class="ifr"></iframe>
<iframe name="crtrn" id="ifr" class="ifr"></iframe>

</m:session>
</body>
</html>


