<html>
<!-- ----------- w3street.jsp ------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<m:exec expr='N W3CSS D ^%W1ARG,^W3CSS' />

<script>
<%@ include file="w1proc.jsp" %>
function BodyLoad()
{
 
}
function ClickStreet(sh)
{
  var strid=document.getElementById("tdid"+sh)
  if (strid===null) return;
  if (strid===undefined) return;
  var strName=strid.innerHTML
  strName=ParseTxt(strName,">",2,2)
  strName=ParseTxt(strName,"<",1,1)
  strName=strName.trim()

  var street=parent.document.getElementById("STREET") 
  if (street==null) return;
  if (street==undefined) return;
  //alert(strName)
  street.value=strName
  var tbind=getCookie("tbind"+GetJB())
  
  if ( tbind !== null && tbind !== undefined && tbind !=="")
   {
    street.tabIndex=tbind
    setCookie("tbind"+GetJB(),"",0)
   }

  var hrf=parent.location.href
  if (hrf.indexOf("w3orddet.jsp") > -1 )
  {
   //alert("w3street.ClickStreet")
   parent.LoadBt('1')
  }
  parent.ifrHide("MUST")
}
</script>

</head>
<body style="background:white">
<m:exec expr='D ^%W1ARG,^W3STREET' />

</m:session>
</body>
</html>


