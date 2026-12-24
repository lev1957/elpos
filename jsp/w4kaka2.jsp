
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">

<%@ include file="w1jbarg.jsp" %>

<head>
<script>
<%@ include file="w1prcg.jsp" %>

function OnLoad()
{
  //window.top.w1prcgAlert(Txt4Msg("DONE")) 
  window.top.w1prcgAlert("error") 
}
</script>
</head>

<body onLoad="OnLoad()">
<%@ include file="w4alert.jsp" %>
</m:session>
</body>



