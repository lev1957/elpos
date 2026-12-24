<html>
<!-- ----------- w4finditem.jsp ------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<script>
<%@ include file="w1proc.jsp" %>

function BodyLoad()
{
 
}

function Close()
{
 var ifrid='<m:out expr='$G(%ARG("MYID"))' />'
 var rkv=GetId("rkvid",parent)
 if ( rkv !== null && rkv !== undefined ) rkv.focus()
 parent.ifrHide('MUST',ifrid)
}

function ClickItem(par)
{
  var item=parent.document.getElementById("<m:out expr='$G(%ARG("ID"))' />") 
  if (item==null) return;
  if (item==undefined) return;
  //alert(itemName)
  item.value=par
  
  parent.ifrHide("MUST")
}
</script>

</head>
<body>
<m:exec expr='D ^%W1ARG,^W4FINDIT(%ARG("FIND"))' />
</m:session>
</body>
</html>


