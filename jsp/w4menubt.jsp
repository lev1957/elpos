<html>
<!--   ------------------- w4menubt.jsp -------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<m:exec expr='S EEFROM="W4MENUBT" D ^%W1ARG,^W4CSS D KILL^%W1PRM("EMVARM")' />

<style>
</style>

<script>

<m:exec expr="D FORMAT^%W1JS" />
<%@ include file="w1proc.jsp" %>
<%@ include file="w4proc.jsp" %>
<%@ include file="w4procord.jsp" %>
<%@ include file="w4showend.jsp" %>
<%@ include file="w4mychcode.jsp" %>
<%@ include file="wbproc.jsp" %>
<%@ include file="w4procbt.jsp" %>

function OnLoad()
{
 //alert("BotOnLoad")
 ItFocus()

 //var btnterm=document.getElementById("termid");

 var pord=POrd()
 if ( pord !== null && pord !== undefined )
 {
  var tblord=pord.document.getElementById("TblOrd");
  //alert("tblord="+tblord)
  if (tblord === null) return;
  if (tblord === undefined) return;
  //alert("tblord.length="+tblord.rows.length)
  
  if (tblord.rows.length>1)
   {
     //alert("w4menubt.Onload-ShowSum") 
     ShowSum()
   }
 }

 var discont=document.getElementById("iddiscont")
 if (discont !== undefined && discont !== null )
 {
   discont.readOnly=true
 }

 var sum=document.getElementById("idsum")
 if (sum !== undefined && sum !== null )
 {
  sum.readOnly=true
 }
 
 //SaveTmpOrd1() // -- 10/04/17
}

function DelOrd()
{
  <m:if expr='$G(@$$^W4PRM@("PSWDELORD"))'>
  var mnpp=parent.ord // mnp.prt
  if ( mnpp == null || mnpp == undefined ) return
  setCookie("PSW"+GetJB(),"DELORDPSW",1)

  var to="w4chkpsw.jsp?JB="+GetJB()+"&LVL=DELORDPSW"

  CallIfr(to,"ifr",mnpp,10,"60%","80%","20%","10%")
  
  return
  </m:if>

  var to="w4yesno.jsp?JB="+GetJB()+"&YES=DelItems()&NO=RestView()"
  <m:if expr='+$$CSRMOUSE^W4PRM=0'>
  parent.tfr.location.replace(to)
  return
  </m:if> 

  <m:if expr='+$$CSRMOUSE^W4PRM'>
  parent.ord.location.replace(to)
  return
  </m:if> 
}

function ShowPayments()
{
  var ord=1 //GetPrmOrd()
  if ( + ord > 0 )
  {
    var to="w4payvw.jsp?JB="+GetJB()+"&VW=ORD&FIRST=1"
    CallIfr(to,"ifr",parent.ord,10,"80%","80%","10%","10%")
  }
}

function CancelOrd()
{
  var prm="DelOrd"
  var a=<m:serverExec expr='S A=$$TV^W4HZDEL D ^W4CLEAR W 1' varName='PRM' varValue='prm' />

  MsgZicEr()

  var to="w4hzgmlz.jsp?JB="+GetJB()+"&FIRST=1"
  parent.location.replace(to)
}

function SoadVis()
{
  if ( Tfr() == undefined || Tfr()== null ) { return false }
  var ifr=Tfr().document.getElementById("ifr")
  if ( ifr == null || ifr == undefined ) return false
  if ( ifr.style.visibility == 'visible' ) return true
  return false
}

</script>
</head>

<body class="hdord noselect" onLoad="OnLoad()" >

<m:exec expr='D ^W4MENUBT' />
</m:session>

</body>
</html>























