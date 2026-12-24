<html>
<!-- -------------------- w3pwrlnk ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<script>
function OnLoad()
{
 var prm=escape(self.location.href)
 var a=<m:serverExec expr='W $$^W3PWRLNK(PRM)' varName='PRM' varValue='prm' />
 a=unescape(a)
 //alert("a="+a)
 self.location.replace(a)
}
</script>
</head>

<body onLoad='OnLoad()'>

</body>
</m:session>
</html>


















































































































































































