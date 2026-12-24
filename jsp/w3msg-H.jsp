<html>
<!-- ------------------- w3msg.jsp --------------- -->
<head>
<title>Message</title>
</head>
<body bgcolor="white" onBlur='self.focus()' >
<!--
<body bgcolor="fafad2" onBlur="window.close()">
-->
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<m:exec expr='D PUT^%W3DEB("W3MSG","ARG=[%ARG")' />
<m:if expr='$D(%ARG("MSG"))&$D(%ARG("PRM"))' >

<div align="center">
<m:exec expr='W $$^W3MSG(%ARG("MSG")_"~"_%ARG("PRM"))' />
</div> 

</m:if>
<!--
<div align="center" >
<input type="button" value="Close" onClick="window.close()" />
</div>
-->
</m:session>
</body>
</html>



























