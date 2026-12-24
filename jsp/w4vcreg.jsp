<html>
<!-- ----------- w4vcreg.jsp ------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='D ^%W1ARG,^W4CSS' />
<script>
function Back() 
{
 parent.ifrHide('MUST')
}
</script>

</head>

<body>
<iframe name="cwindow" id="ifrmsg" 
 style="position:absolute;top:5px;left:2%;width:96%;height:90%"
 src="<m:out expr='$G(@$$^WVG@("ADRREG"))' />"
>
</iframe>
<div style="position:absolute;top:93%;left:47%" dir="<m:out expr='$$^%W1DIR' />" 
>
<m:exec expr='D SBMBCK^W4SBM' />
</div>
</m:session>
</body>
</html>






