<html>
<!-- -------------------- w4hsvreport.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='D ^%W1ARG,^W3CSS' />

<style>
 table { font-size:<m:out expr='$$^W3FSZ($S($$^W4HSV180:10,1:11))' /> }
</style>

<%@ include file="w4stylebut.jsp" %>
<%@ include file="w3dhtml.jsp" %>

<script>

<%@ include file="w3calc.jsp" %>
<%@ include file="w1proc.jsp" %>
<%@ include file="w4procl.jsp" %>
<%@ include file="w4search.jsp" %>
<%@ include file="w4manyreps.jsp" %>

var cnt=0
var cnt1=0 
var sec=0 

function CreateNewFile(reg)
{
   if ( DatVld("MEDAT",parent.hd)===false ) return ; 
   if ( DatVld("ADDAT",parent.hd)===false ) return ; 

   PutHrf("REPBACK-S",parent.location.href)

   prm=""
   var a=<m:serverExec expr='D PUT^%W1PRM("REPNAME","HSVREPORT") K @$$^W4MAIN("TMPREP1"),@$$^W4MAIN("TMPREP2") W 1' varName='PRM' varValue='prm' />

   var to="w4hsvreport.jsp?JB="+GetJB()+"&MEDAT="+Dat("MEDAT",parent.hd)+"&ADDAT="+Dat("ADDAT",parent.hd)+"&REG="+reg+"&SHOW=.5"
   //alert("torep="+to)
   self.location.replace(to)
} 

function OnLoad()
{
 <m:if expr='(+$G(%ARG("SHOW"))=.5)'>
  CompReport("W4HSV","1")
  return
 </m:if>

 <m:if expr='($G(%ARG("SHOW"))=1)&(+$G(%ARG("SBM"))=0)'>
  parent.hd.location.replace("w4repback.jsp?JB="+GetJB())
  return
 </m:if>

}

function Show(ind)
{
 var to="w4hsvreport.jsp?JB="+GetJB()+"&SBM="+ind+"&REG=<m:out expr='$G(%ARG("REG"))' />"
 self.location.replace(to)
}

function Print()
{
 var arrtbl = document.getElementsByTagName("table")
 var i;

 GetId("divbut").style.visibility="hidden"
 GetId("manyreps").style.visibility="hidden"

 GetId("TblHsv").style.fontSize="<m:out expr='$S($$^W4HSV180:8,1:10)' />pt"
 GetId("TblTot").style.width="70%"

 self.print()
 setTimeout("self.location.reload()",5000)
}

function Submit() // -- HAAVARAT NETUNIM LE HASHAVSHEVET
{
 var prm="w4hsv.Submit;<m:out expr='$G(%ARG("MEDAT"))' />;<m:out expr='$G(%ARG("ADDAT"))' />;<m:out expr='$G(%ARG("REG"))' />"
 //alert("prm="+prm)
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D HV^W4HSVHV(PRM) W "[["_$ZSY_"]]"' varName='PRM' varValue='prm' />
 //alert("a="+a)
 a=Trim(a)
 if ( a.indexOf("[[0]]") == -1 )
 {
  alert("Error "+a)
  return
 }

 MsgA("DONE")
 parent.location.replace("w4hsv.jsp?JB="+GetJB())
}

var oldel=null

function Border(i)
{
  var t=GetId("TblHsv")
  if (t)
  {
   if (oldel) oldel.style.border=""
   oldel=t.rows[i].cells[0]
   oldel.style.border="2px solid brown"
  }
}

function ClickOpt()
{
 var i,chkopt=""
 var chk=document.getElementsByName("chkopt")
 for ( i=0 ; i<4 ; i++ )
 {
  if ( chk[i].checked ) chkopt=chkopt+(i+1)+""
 }
 var hrf=self.location.href
 hrf=HrefWithoutPrmS(hrf,"&CHKOPT")
 hrf=hrf+"&CHKOPT="+chkopt
 self.location.replace(hrf)
}

function Back()
{
 <m:if expr='$G(%ARG("SBM"))' >
  var to=HrefWithoutPrm(self,"SBM")
  to=HrefWithoutPrm(self,"SHOW")
  to=to+"&SHOW=0"
  self.location.replace(to)
  return 
 </m:if>

 parent.location.replace("w4bo.jsp?JB="+GetJB())
}

</script>
</head>

<body onLoad='OnLoad()' >

 <div align="center">
  <m:if expr='+$G(%ARG("SHOW"))=.5'>
   <m:exec expr='D PUT^%W1PRM("W4HSV",0) J CALC^W4HSV(JB,$G(%ARG("MEDAT")),$G(%ARG("ADDAT")),$G(%ARG("REG")),$G(%ARG("MEMRK")),$G(%ARG("ADMRK")))' />
   <input type="text" id="work" size="<m:out expr='$$^W4WORKSZ' />">
  </m:if>

  <m:if expr='(+$G(%ARG("SHOW"))=.5)=0'>
   <m:exec expr='D ^W4HSV' />
  </m:if>
 </div>

 <iframe name="cwindow" id="ifr" class="ifr"></iframe>
</m:session>
</body>
</html>


















































































































































































