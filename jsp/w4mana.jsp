<html>
<!-- -------------------- w4mana.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">

<m:exec expr='S EEFROM="W4GLIST" D ^%W1ARG D ^W4CSS' /> 

<script>

<%@ include file="w1procg.jsp" %>

function Close()
{
  parent.ifrHide('MUST')
}

function Click(nommana) 
{
 var td=GetId("td"+nommana)
 if ( td == null || td == undefined ) return ;
 
 var bg=td.style.backgroundColor
 var clr
 if ( bg == 'yellow' ) 
 {
  td.style.backgroundColor="white"
  return
 }

 td.style.backgroundColor="yellow"

 var Nst="<m:out expr='$G(%ARG("NST"))' />"
 var nomtmp=Nst.substr(3)
 var prm="w4mana;"+nomtmp+";"+nommana
 //alert("prm="+prm)
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$SUBMIT^W4MANA(PRM)' varName='PRM' varValue='prm' />
 a=Trim(a)
 parent.HideIfr()
 
 var tdmana=GetId(Nst+"mana",parent)
 if ( tdmana !== null && tdmana !== undefined )
 {
   tdmana.innerHTML=ParseTxt(a,";",2,2)
 }
}
</script>
</head>

<body style="background-color:white">
<div align="center">
 <m:exec expr='D ^W4MANA' />
</div>
</body>
</m:session>
</html>


















































































































































































