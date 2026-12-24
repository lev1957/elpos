<html>
<!-- -------------------- w4prmall.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">

<%@ include file="w1jbarg.jsp" %>
<m:if expr='+$G(JB)=0' >
 <m:setSessionId expr='$$^%W1SsID("W4BO")' />
</m:if>

<m:exec expr='D ^W3CSS,^W4CSS' /> 

<%@ include file="w3dhtml.jsp" %>

<script>
<%@ include file="w1procg.jsp" %>
<%@ include file="w4search.jsp" %>

function SearchText()
{
 BOSearch("","")
}

function ClickRkv(url,nm,rkv,el)
{
 CurrentBorder(el)
 SaveScrollY(self,"PRMALL")
 var Part2=ParseTxt(url,"?JB=0",2,200)
 url=ParseTxt(url,"?JB=",1,1)+"?JB="+GetJB()+Part2
 var to=url+"&SRCH="+escape(nm)
 var prm="w4prmall.ClickRkv;"+rkv
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D PUT^%W1PRM("CURPRMALL",PRM) W 1' varName='PRM' varValue='prm' />
 //CallIfr(to,"ifr",self,100,"98%","98%","1%","1%")

 var hrf=self.location.href
 if ( hrf.indexOf("?JB") < 0 ) hrf=hrf+"?JB="+GetJB()

 if ( url.indexOf("w4prmdef.jsp") > -1 )
 {
  PutHrf("HRFPRMDEF",hrf)
 }
 else
 {
  PutHrf("HRFB-S",hrf)
 }

 self.location.replace(to)
}

function Back()
{
  BackHref("HRFB")
}

function OnLoad()
{
 document.querySelectorAll("tr").forEach(tr => { tr.addEventListener("click",function() {}) }); 
 SetScrollY("PRMALL")
}

</script>
</head>

<body onLoad="OnLoad()" >
 <m:exec expr='D ^%W1HD("ALLPARAMETERSLIST")' />
 <m:exec expr='D ^W4PRMALL' />

<iframe name="cwindow" id="ifr" class="ifr"></iframe>
</body>
</m:session>
</html>


















































































































































































