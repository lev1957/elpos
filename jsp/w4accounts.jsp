<html>
<!-- ----------- w4accounts.jsp ------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<script>
<%@ include file="w1proc.jsp" %>
<m:exec expr='D ^%W1ARG' />

function Click(nomstac)
{
   var nomst="<m:out expr='$G(%ARG("NOMST"))' />"
   var prm="w4accounts.Click;"+nomstac
   //alert("nomstac="+nomstac)
   var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$CHOICE^W4ACNT(PRM)' varName='PRM' varValue='prm' />
   //alert("a="+a)
   if ( a.length > 10 ) 
   {
    parent.document.getElementById("bank"+nomst).value=ParseTxt(a,";",1,1)
    parent.document.getElementById("snif"+nomst).value=ParseTxt(a,";",2,2)
    parent.document.getElementById("tz"+nomst).value=ParseTxt(a,";",3,3)
    parent.document.getElementById("hesh"+nomst).value=ParseTxt(a,";",4,4)
   }

   parent.ifrHide()

}
</script>

</head>

<body>
<m:exec expr='D ^W4ACNT' />
</m:session>
</body>
</html>


