<html>
<!-- ----------- w4spfind.jsp ------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<script>
<%@ include file="w1proc.jsp" %>

function BodyLoad()
{
 
}
function ClickItem(vl,vl1)
{
  var item=parent.document.getElementById("<m:out expr='$G(%ARG("IDTO"))' />") 
  if (item==null) return;
  if (item==undefined) return;
  //alert(itemName)
  item.value=vl

  var itemName=parent.document.getElementById("<m:out expr='$G(%ARG("ID"))' />") 
  if (itemName==null) return;
  if (itemName==undefined) return;
  itemName.value=vl1
  
  <m:if expr='$G(%ARG("K"))=2' >
   parent.OnChangedKey(item)
  </m:if>

  parent.ifrHide("MUST")
}
</script>

</head>
<body>
<m:exec expr='D ^%W1ARG,^W4SPFIND($G(%ARG("FIND")),$G(%ARG("GLB")))' />
</m:session>
</body>
</html>


