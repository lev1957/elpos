<html>
<!-- -------------------- w4mcclstb.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<m:exec expr='D ^%W1ARG,^W3CSS' />

<style>
 <m:exec expr='D PUT^%W1PRM("SIMUL",1) D ^W3CSM'  />
</style>

<script>
<%@ include file="w1procg.jsp" %>

function ClickTbl(Nmb,el)
{
  setCookie("MCCLSTB"+GetJB(),Nmb,1)
  var tb=GetId("Tbl")
  var i 
  for ( i=1; i < tb.rows.length ; i++ )
  {
    tb.rows[i].style.backgroundColor=""
  }

  var prm="w4mcclstb.ClickTbl"
  var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D CLRCUR^WMCCLSTB W 1' varName='PRM' varValue='prm' />

  el.style.backgroundColor="yellow"
  var to='w4vwwtr.jsp?JB='+GetJB()+"&PADDING=8&FIRST=1"
  CallIfr(to,"ifr",self,10,"30%","550","10%")
}

function ShowPage(wtr)
{
 var nmb=getCookie("MCCLSTB"+GetJB())
 if ( nmb !== null && nmb !== undefined && wtr !== "")
 {
  var prm="w4mcclstb.ShowPage;"+nmb+";"+wtr
  //alert("prm="+prm)
  var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$SETWTR^WMCCLSTB(PRM)' varName='PRM' varValue='prm' />
  //alert("a="+a)
 }

 setCookie("MCCLSTB"+GetJB(),"",0)

 var hrf=HrefWithoutFirst()
 self.location.replace(hrf) 
}

function Submit(flag)
{
   var prm="w4mcclstb.Submit"
   var a=<m:serverExec expr='W $$SUBMIT^WMCCLSTB' varName='PRM' varValue='prm' />
   Back()
}


function Back()
{
 BackHref("HRFMC")
}

</script>

</head>

<body>

 <m:exec expr='D ^WMCCLSTB' />

 <iframe name="cwindow" id="ifr" class="ifr"></iframe>

</body>
</m:session>
</html>


















































































































































































