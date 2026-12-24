<html>
<!-- -------------------- w10bis.jsp ------------ -->
<head>

<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='D ^%W1ARG D ^W3CSS' /> 
<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("W10BIS")' />
</m:if>
</head>

<body>
<script>
 var url='https://www.10bis.co.il/services/testservice.svc/testxml/GetRestaurants/someName'
 var http = new XMLHttpRequest();
 http.open("POST", url, false);
 params="<Password>aaa</Password><UserName>bbb</UserName>"
 //Send the proper header information along with the request
 http.setRequestHeader("Content-type", "Application/xml");
 http.setRequestHeader("charset", "UTF-8");
 http.setRequestHeader("Connection", "close");

 http.onreadystatechange = function() {//Call a function when the state changes.
          if(http.readyState == 4 && http.status == 200) {
                    alert(http.responseText);
          }
 }
 http.send(params);

</script>
</m:session>
</body>
</html>






























































































































































































































































