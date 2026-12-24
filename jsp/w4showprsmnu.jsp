<html>
<!-- -------------------- w4showprsmnu.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<m:exec expr='D ^%W1ARG,^W3CSS D:$G(%ARG("FIRST")) INIT^W4PRSMNU' />

<style>
 <m:exec expr='D PUT^%W1PRM("SIMUL",1) D ^W3CSM' />
</style>

<script>
<%@ include file="w1procg.jsp" %>

function ChangeNom(i)
{
  var newnom=GetVl("nom"+i)
  var max=GetId("tbprsmnu").rows.length
  //alert("i="+i+"  newnom="+newnom+"  max="+max)

  if ( newnom == "" || isNaN( newnom ) ) 
  {
    MsgA("WRONGNUMBER")
    return
  }

  if ( +newnom > max ) 
  {
    MsgA("WRONGNUMBER")
    return
  }

 var prm=i+";"+newnom 
 var a=<m:serverExec expr='W $$CHN^W4PRSMNU(PRM)' varName='PRM' varValue='prm' />
 var hrf=HrefWithoutFirst()
 self.location.replace(hrf)
}

function Submit()
{
 var prm="Submit"    
 var a=<m:serverExec expr='W $$SBM^W4PRSMNU' varName='PRM' varValue='prm' />
 Back()
}

function Back()
{
   parent.ifrHide('MUST')
   return
}

</script>

</head>

<body>

 <m:exec expr='D SHOWMENU^W4PRSMNU' />

</body>
</m:session>
</html>


















































































































































































