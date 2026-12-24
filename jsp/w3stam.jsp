<html>
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<m:exec expr='D ^%W1ARG,^W3CSS' />
<script>
<%@ include file="w1prcg.jsp" %>

function OnLoad()
{
  <m:if expr='$G(%ARG("SEL2ZERO"))'>
  var hd=parent.hd
  if ( hd !==null && hd !== undefined )
  {
    var hdref=hd.location.href
    if ( hdref.indexOf("w3tables.jsp")>-1 || hdref.indexOf("w3bocchd1.jsp") > -1 )
    {
     var mas=hd.document.getElementsByTagName("select")
     var k
     for ( k=0 ; k < mas.length ; k++ )
     {
      mas[k].selectedIndex=0
     }
    }
  }
 </m:if>

}
</script>


</head>

<body onLoad="OnLoad()" style="height:100%;overflow:hidden">
 <m:if expr='$L($G(%ARG("TXT")))>0'>
   <br><br><br>
   <div align="center" dir="<m:out expr='$$^%W1DIR' />"
     style="text-align:center;<m:out expr='$$FONTFM^W4CSS1' />;font-size:<m:out expr='$$^W3FSZ(18)' />"
   >
     <m:out expr='$$^%W1DICT(%ARG("TXT"))' />
   </div>
 </m:if>
</m:session>
</body>
</html>
