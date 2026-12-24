<html>
<!-- -------------------- w3prtpc.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("W3PRTPC")' />
</m:if>

<m:exec expr='S EEFROM="W3PRTPC" D ^%W1ARG,^W3CSS,^W4CSS' /> 

<script>

<%@ include file="w1procg.jsp" %>

function ShowPrt()
{
  //AskSave(false)
  var VL=GetVl("arrgrid")
  var to=HrefWithoutPrm(self,"&CDKV")
  to=HrefWithoutPrmS(to,"&ADD")
  to=HrefWithoutPrmS(to,"&CLOSED")
  to=HrefWithoutPrmS(to,"&DLV")

  to=to+"&CDKV="+VL+"&ADD="+GetVl("add")
  to=to+"&CLOSED="+GetVl("closed")
  to=to+"&DLV="+GetVl("dlv")
  //alert("to="+to)
  self.location.replace(to) 
}

function Print()
{
 GetId("divbut").style.visibility="collapse" //"hidden"
 self.print()
 setTimeout(function(){Back()},20000)
}

function CSRPrint()
{
 var hrf=HrefWithoutFirst(self)
 hrf=HrefWithoutPrmS(hrf,"&CSRPRINT")
 hrf=hrf+"&CSRPRINT=1"
 self.location.replace(hrf)
}

function Lng(lng)
{
  if ( typeof lng == 'undefined' ) lng='0'
  var hrf=self.location.href
  hrf=HrefWithoutPrmS(hrf,"&ENG")
  hrf=hrf+"&ENG="+lng
  self.location.replace(hrf)
}

function Back()
{
 <m:if expr='$G(%ARG("BACK"))="SF"'>
 self.close() 
 return
 </m:if>
 BackHref("HRFBACK",self)
}

function OnLoad()
{
  <m:if expr='$G(%ARG("CSRPRINT"))'>
   MsgI("MENUPRINTED")
   Sleep(2)
   Back()
  </m:if>
}

</script>
</head>

<body style="background-color:white;color:black" onLoad="OnLoad()">

 <m:exec expr='D ^W3PRTPC' />
 <iframe name="cwindow" id="ifrmsg" class="ifr"></iframe>
</body>
</m:session>
</html>


















































































































































































