<html>
<head>
<!-- ----------------------- w4tipmz3.jsp ----------------------- -->
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<m:exec expr="D ^%W1ARG,^W3CSS,^W4CSS" /> 

<m:if expr='$G(%ARG("FIRST"))' > 
 <m:exec expr='D TMPS^W4MENUBT K @TMPS D INITUR^W4MENU(1) S @TMPS@(1,"RSIZE")=7 D KILL^%W1PRM("REPORT"),KILL^W4TMPANS("")' /> 
</m:if>

<%@ include file="w3dhtml.jsp" %>

<script>
<%@ include file="w1proc.jsp" %>
<%@ include file="w3calc.jsp" %>

function ifrHide(who)
{
 //if (noIfrHide===1 && who !== 'MUST') return;
 var fr=document.getElementById("ifrmenu")
 if (fr !== null && fr !== undefined)
 { fr.style.visibility="hidden"; fr.src=""} 
} 

function ClickTip(ind,waiter,vl)
{
  var hrf=HrefWithoutFirst(self)
  PutHrf("HRFB-S",hrf)
  var prm="w4tipmz3.TipClick;"+ind+";"+waiter+";"+vl+";<m:out expr='$G(%ARG("CSR"))' />"
  //alert("prm="+prm)
  var a=<m:serverExec expr='N IND,WAITER,VL,CSR S PRM=$$^W4PRMSRV(PRM) S IND=$P(PRM,";"),WAITER=$P(PRM,";",2),VL=$P(PRM,";",3),CSR=$P(PRM,";",4) D PUT^%W1PRM("TIPMZIND",IND),PUT^%W1PRM("TIPMZWAITER",WAITER),PUT^%W1PRM("TIPMZCSR",CSR) W 1' varName='PRM' varValue='prm' />
  self.location.replace("w4tipmz2.jsp?JB="+GetJB()+"&MSD=<m:out expr='$$GET^%W1PRM("MSD")' />&VZ=TIPMZ&VP=TIPMZ&VL="+vl+"&FIRST=1")
}

function Show(mlz)
{
 var to="w4tipmz4.jsp?JB="+GetJB()+"&MLZ="+mlz+"&FIRST=1"
 CallIfr(to,"ifr",self,10,"30%","80%","35%","10%")
}

function Back()
 {
   var a= BackHref("HRFM") 
 }

function OnLoad()
{
}

</script>
</head>

<body onLoad='OnLoad()' >

<%@ include file="w1toltip.jsp" %>

<iframe name="msg" id="ifrmsg" class="ifr"></iframe>
<iframe name="ifr" id="ifr" class="ifr"></iframe>

<m:exec expr="D ^W4TIPMZ3" />

</m:session>
</body>
</html>



























