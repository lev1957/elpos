<html>
<!-- ------------------- w4cardmsg.jsp --------------- -->
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='D ^%W1ARG' />
<head>
<script>

<%@ include file="w1procg.jsp" %>

var wa,sh=0

function WaitAns()
{
 if ( typeof sh == 'undefined' ) sh=0

 var prm="w4cardmsg.WaitAns"
 var er=<m:serverExec expr='N A S A=$$GETP^%W1PRM("CARDANS") S:A="" A="<PUSTO>" W A' varName='PRM' varValue='prm' />
 if ( er == '<PUSTO>' ) er =' '

 if ( er == ' ' )
  { wa=setTimeout(function(){WaitAns()},1000);sh=sh+1 }
 else 
  {
    clearTimeout(wa)
  }
}

function OnLoad()
{
 WaitAns() 
}
</script>
</head>

<body bgcolor="yellow" onLoad="OnLoad()">
<div id="divid" dir="<m:out expr='$$^%W1DIR' />" align="center">
<br /><br /><br />
 <!--
 <marquee direction="<m:out expr='$S($$^%W1DIR="RTL":"right",1:"left")' />" >
 -->
  <span style="font-size:<m:out expr='$$^W3FSZ(12)_";"_$$FONTFM^W3CSS' />;font-weight:bold" >
   <m:out expr='$$^%W1DICT("WAITCARDTEST")' />
  </span>
 <!--
 </marquee>
 -->
</div>
</body>
</m:session>
</html>



























