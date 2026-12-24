<html>
<head>
<!-- ---------------- W4SPSLRBD --------------- -->
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='S EEFROM="W4SPSLRBD" D ^%W1ARG,^W3CSS' />

<script>

<m:exec expr='D PARSE^%W1JS' />

<%@ include file="w1proc.jsp" %>

function ColJ()
{
 return Tbl().rows[0].cells.length
}

function Tbl()
{
 return GetId("Tbl")
}

function OnChange(cd)
{
 var chn=document.getElementById("chn"+cd)
 if (chn==null || chn== undefined ) return;
 chn.checked=true
}

function GetCdI(i)
{ 
 var tb=Tbl()
 if (tb===null || tb===undefined) return -1
 var cdel=tb.rows[i].cells[1];
 if (cdel===null || cdel===undefined) return -1;
 var cd=cdel.innerHTML;
 if ( cd.indexOf("&nbsp;")>-1 ) { cd=cd.replace(/\&nbsp\;/g,"") ;} 
 return cd
}

function OnLoad()
{
 SetScrollY()
}

</script>
</head>

<body onLoad="OnLoad()">
<m:exec expr='D ^W4SPSLR' />
</m:session>
</body>
</html>





