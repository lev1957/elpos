<html>
<!-- -------------------- w3choicerest.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<m:exec expr='D ^%W1ARG,^W3CSS' />

<script>
<%@ include file="w1prcg.jsp" %>

function Click(nom)
{
  var cur='<m:out expr='$$GETP^%W1PRM("MRKTO")'/>'
  //alert("Click. JB="+GetJB()+" nom="+nom+"  cur="+cur)
  if ( !isNaN(cur))
  {
   if ( +cur > 0 )
   {
    if ( parseInt(nom) !== parseInt(cur) )
    {
     var yes=confirm(Txt4Msg("CHOICEDRESTNOTEQCOMPREST"))
     if ( !yes ) return
    }
   }
  }

  var prm="w3choicerest.Click;"+nom
  var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D PUT^%W1PRM("MRKTO",PRM_"!") W 1' varName='PRM' varValue='prm' />
  var to="w3msgterm.jsp?JB="+GetJB()+"&CODE=<m:out expr='$G(%ARG("CODE"))' />&FULLWIN=1&FIRST=1"
  parent.location.replace(to)
}

function Back()
{
   parent.ifrHide('MUST')
}

</script>

</head>

<body>

 <m:exec expr='D ^W3CHRST' />

</body>
</m:session>
</html>


















































































































































































