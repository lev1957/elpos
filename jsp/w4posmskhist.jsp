<html>
<!-- -------------------- w4posmskhist.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<m:exec expr='D ^%W1ARG,^W3CSS' />

<style>
 <m:exec expr='D ^W3CSM' />
</style>

<script>
<%@ include file="w1procg.jsp" %>

function ShowHzmMsk(hzmsk)
{
 var to="w4posmskshow.jsp?JB="+GetJB()+"&HZMSK="+hzmsk
 CallIfr(to,"ifr",self,10,"90%","90%","5%","5%")
}

function ShowHzKup(hzkup)
{
 var to="w4hzmmskshow.jsp?JB="+GetJB()+"&ORD="+hzkup
 CallIfr(to,"ifr",self,10,"90%","90%","5%","5%")
}

function Back()
{
 BackHref("HREFLS")
}
</script>
</head>

<body>

 <m:exec expr='D ^W4MSKHST' />
 <iframe name="cwindow" id="ifr" class="ifr"></iframe>
</body>
</m:session>
</html>


















































































































































































