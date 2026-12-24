<html>
<head>
<title>See Again</title>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
</head>
<body>
<!--
<br><br><br>
<div align="center" />
<span style="color:red;font-size:72"><m:out expr='$$^%W1DICT("THANKS")' /></span>
</div> 
--> 
<m:if expr='$$^%W1LNG="H"'>

 <object classid="clsid:d27cdb6e-ae6d-11cf-96b8-444553540000"
 codebase="http://download.macromedia.com/pub/shockwave/cabs/flash/swflash.cab#version=6,0,0,0"
 width="983" height="550" id="w3thanks" align="">
 <param name=movie value="w3thanks.swf"><param name=quality value=high>
 <embed src="w3thanks.swf" quality=high  width="983" height="550" name="w3thanks" align=""
 type="application/x-shockwave-flash" pluginspage="http://www.macromedia.com/go/getflashplayer">
</embed></object>

</m:if>

<m:if expr='$$^%W1LNG="E"'>
<object classid="clsid:d27cdb6e-ae6d-11cf-96b8-444553540000"
codebase="http://download.macromedia.com/pub/shockwave/cabs/flash/swflash.cab#version=6,0,0,0"
width="983" height="550" id="w3thanks2" align="">
<param name=movie value="w3thanks2.swf"><param name=quality value=high>
<embed src="w3thanks2.swf" quality=high  width="777" height="777" name="w3thanks2" align=""
type="application/x-shockwave-flash" pluginspage="http://www.macromedia.com/go/getflashplayer">
</embed></object>
</m:if>

</m:session>
</body>
</html>





















