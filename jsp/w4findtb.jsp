<html>
<!-- ----------- w4findtb.jsp ------------- -->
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
  parent.ifrHide('MUST')
}

function ClickItem(par,par1)
{
  if ( typeof par1 == 'undefined' ) par1=""
  //alert("par1="+par)
  var item=parent.document.getElementById("<m:out expr='$G(%ARG("ID"))' />") 
  if (item !==null && item !== undefined) item.value=par
  var id1="<m:out expr='$G(%ARG("ID1"))' />"
  //alert("id1="+id1+" par1="+par1)
  if ( id1 !== "" )
  {
   var item1=parent.document.getElementById(id1) 
   if ( item1 !== null && item1 !== undefined )
   { 
     item1.value=Txt4Inp(unescape(par1))
   }

  }
  parent.ifrHide("MUST")

}
</script>

</head>
<body>
<m:exec expr='D ^%W1ARG,^W4FIND($G(%ARG("FIND")),$G(%ARG("GL")))' />
</m:session>
</body>
</html>


