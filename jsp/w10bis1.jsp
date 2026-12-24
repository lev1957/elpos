<html>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<m:exec expr='D ^%W1ARG D ^W3CSS' /> 
<m:if expr="'$G(JB)" >
 <m:setSessionId expr='$$^%W1SsID("W10BIS")' />
</m:if>
<head>
 <meta http-equiv="Content-Type" content="Application/xml; charset=UTF-8">
 <title>Tranzila Test</title>
</head>

<body dir="rtl">

 <form action="https://www.10bis.co.il/services/testservice.svc/testxml/GetAuthentication/aaa/bbb" method="GET" >

<!--
 <form action="https://www.10bis.co.il/services/testservice.svc/testxml/GetRestaurants/someName" method="POST" >
-->

          <input type="submit" style="<m:out expr='$$FONTFM^W3CSS' />;color:green" value="<m:out expr='$$^%W1DICT("SUBMIT")'/>" >
          <input type="reset" style="<m:out expr='$$FONTFM^W3CSS'/>;color:red" value="<m:out expr='$$^%W1DICT("BACK")'/>" >

 </form>

</m:session>

</body>
</html>

























































