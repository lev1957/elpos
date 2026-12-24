<html>
<!-- -------------------- w3itclr.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='S EEFROM="W3ITCLR" S W3CSS("NOBODY")="" D ^%W1ARG,^W3CSS' />

<script>

<%@ include file="w1procg.jsp" %>

function ChoiceColor(color,prm)
{
 var idpreview=GetId("preview")
 
 if ( prm == 'BG' )
 {
  idpreview.style.backgroundColor="#"+color
 }
 if ( prm == 'FG' )
 {
  idpreview.style.color="#"+color
 }
}

function Submit()
{
 var idto=GetId("<m:out expr='$G(%ARG("IDTO"))' />",parent)
 var fg=GetId("preview").style.color
 var bg=GetId("preview").style.backgroundColor

 if ( idto !== undefined && idto !== null )
 {
   idto.style.color=fg
   idto.style.backgroundColor=bg
 }

 parent.CloseColor()
}

function Back()
{
 parent.CloseColor()
}
</script>
</head>

<body style="background-color:white">

 <m:exec expr='D ^W3ITCLR' />

</body>
</m:session>
</html>


















































































































































































