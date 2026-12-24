<html>
<!-- -------------------- w3ccord.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<m:setSessionId expr='$$^%W1SsID("W4BO")' />
<script>
function OnLoad()
{
 var arr=new Array(5);
 var hrf=self.location.href
 arr=hrf.split("w3ccord.");
 var hrf= arr[0]+"w3orddet."+arr[1]+"&JB=<m:out expr='JB' />"
 //alert("hrf="+hrf)
 self.location.replace(hrf)
}

</script>
</head>

<body onLoad="OnLoad()" >
</body>

</m:session>
</html>


















































































































































































