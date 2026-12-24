<html>
<!-- -------------------- w4clrpck.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<script>

<%@ include file="w1procg.jsp" %>

function ChoiceColor(color)
{
 var idto=GetId("color")
 var idpreview=GetId("preview")
 
 idto.value=color
 idpreview.style.backgroundColor=color
}

function Submit()
{
 var idto=GetId("<m:out expr='$G(%ARG("IDTO"))' />",parent)
 var idpreview=GetId("<m:out expr='$G(%ARG("IDPREVIEW"))' />",parent)
 var idex=GetId("<m:out expr='$G(%ARG("IDEXAMPLE"))' />",parent)
 var idfg=GetId("<m:out expr='$G(%ARG("IDFG"))' />",parent)
 var kind="<m:out expr='$G(%ARG("KIND"))' />"
 color=GetVl("color")

 //alert("color="+color)
 if ( idto !== undefined && idto !== null )
 {
   idto.value=color
 }

 if ( idfg !== undefined && idfg !== null )
 {
   if ( !isNaN(color) ) color="#"+color
   idfg.style.color=color
 }

 //alert("idpreview="+idpreview+" color="+color)
 if ( idpreview !== undefined && idpreview !== null )
 {
   if ( !isNaN(color) ) color="#"+color
   idpreview.style.backgroundColor=color
 }

 if ( idex !== undefined && idex !== null )
 {
   if ( kind == 'BG' )
   {
    idex.style.backgroundColor=color
    ParentPreview(idex)
   }
   if ( kind == 'FG' )
   {
    idex.style.color=color
    ParentPreview(idex)
   }
 }


 parent.CloseColor()

}

function ParentPreview(el)
{
  if ( el !== null && el !== undefined )
  { 
    el.style.textAlign="center"
    <m:if expr='$G(%ARG("NUM"))'>
     var bg=el.style.backgroundColor
     if ( !isNaN(bg) ) bg="#"+bg
     el.value=bg 
     return
    </m:if>
    el.value="Preview"
  }
}

function Back()
{
 parent.CloseColor()
}
</script>
</head>

<body style="background-color:white">

 <m:exec expr='D ^W4CLRPCK' />

</body>
</m:session>
</html>


















































































































































































