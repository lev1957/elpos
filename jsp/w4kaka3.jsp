<!DOCTYPE html>
<html>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<m:if expr='+$G(JB)=0' >
 <m:setSessionId expr='$$^%W1SsID("W4PLGN")' />
</m:if>

<head>
 //<script src="https://maps.googleapis.com/maps/api/js?key=AIzaSyApyJhT6NQb5Iv-llf5ACH1-LjXmzpov_0&v=3.exp&sensor=false&libraries=places"></script>
 src="https://maps.googleapis.com/maps/api/js?key=AIzaSyApyJhT6NQb5Iv-llf5ACH1-LjXmzpov_0&libraries=places">
</head>

<body>
 <input id="STREET" type="text" size="50">

 <script>

  function init() {
    var inp = document.getElementById('STREET');
    var autocomplete = new google.maps.places.Autocomplete(inp);
  }

  google.maps.event.addDomListener(window, 'load', init);
 </script>

</body>

</m:session>
</html>


