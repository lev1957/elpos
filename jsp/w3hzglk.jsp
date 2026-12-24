<html>
<head>
<!-- ---------------- W3HZGLK --------------- -->
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr="D ^%W1ARG" />
<m:if expr='+$G(%ARG("JB"))=0' >
  <m:setSessionId expr='$$^%W1SsID("W3HZGLK")' />
</m:if>
<m:exec expr="D ^W3CSS,INIT^W3HZGLK" />

<%@ include file="w3dhtml.jsp" %>

<script>
<%@ include file="w1procg.jsp" %>
<%@ include file="w4sort.jsp" %>
<%@ include file="w4mdb.jsp" %>
<%@ include file="w4search.jsp" %>

function SearchText()
{
  BOSearch("","")
}

function Print()
{
 GetId("divbut").style.visibility="hidden"
 GetId("trth").style.color="black"
 GetId("trth").style.backgroundColor="white"
 self.print()
 setTimeout(function(){Back()},PRINTDELAY)
}

function OpenCust(cust)
{
 <m:if expr='$G(%ARG("ADVSEARCH"))'>
  var prm='w3hzglk.OpenCust;'+cust
  var hrf=<m:serverExec expr='S A=$$GETP^%W1PRM("HRFLK") S:A="" A="NOK" W A' varName='PRM' varValue='prm' />
  hrf=Trim(hrf)
  hrf=unescape(hrf)
  //alert("hrf="+hrf) 
  if ( hrf == 'NOK' ) return
  hrf=HrefWithoutPrmS(hrf,"&CODE=")
  hrf=HrefWithoutPrmS(hrf,"&LKH=")
  hrf=HrefWithoutPrmS(hrf,"&SPK=")
  hrf=hrf+"&CODE="+cust
  hrf=HrefWithoutPrmS(hrf,"&NOSEARCH=")

  hrf=hrf+"&NOSEARCH=1"
  //alert("hrf1="+hrf) 
  parent.location.replace(hrf)
  return
 </m:if>

 <m:if expr='+$$GETP^%W1PRM("W4BO")=0&(+$$GETP^%W1PRM("BOR")=0)&($$DLV^W4DLVCSR!$$DLVWEB^W4DLVCSR)' >
  parent.location.replace("w3orddet.jsp?JB="+GetJB()+"&W4LKH=1&FIRST=1&LKH="+cust+"&CODE="+cust )
  return
 </m:if>



  SaveScrollY(self,"HZGLK")
  var prm="w3hzglk.OpenCust;"+cust
  var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D PUT^%W1PRM("CURLKH",PRM) W 1' varName='PRM' varValue='prm' /> 
  //PutHrf("HRFHL-S",HrefWithoutFirst(self))// -- 04.12.26
  PutHrf("HRFB-S",HrefWithoutFirst(self))// -- 04.12.26
  var to="w4custtb.jsp?JB="+GetJB()+"&FIRST=1&CODE="+cust+"&NOSEARCH=1"

  CallIfr(to,"ifr",self,10,"96%","96%","2%","2%")
  
  return
}

function Back()
{
 <m:if expr='$G(%ARG("FNDLK"))' >
 parent.Hide()
 return
 </m:if>

 //if ( BackHref("HRFHB") ) return  // -- 06/08/24

 BackHref("HRFL")
}
</script>
</head>

<body onLoad="SetScrollY('HZGLK')" >
<m:exec expr='D ^W3HZGLK' />
<iframe name="cwindow" id="ifrmsg" class="ifr"></iframe>
<iframe name="cwindow" id="ifr" class="ifr"></iframe>
</m:session>
</body>
</html>




