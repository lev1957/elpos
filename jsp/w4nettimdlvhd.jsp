<html>
<head>
<!-- --------------------- W4NETTIMDLVHD.JSP --------------------- -->
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">

<m:exec expr='S JB=$G(%ARG("JB")) D ^%W1ARG,^W3CSS D PUT^%W1PRM("MSDR",$G(%ARG("MSDR"))) S %W1LNG=$$GET^%W1PRM("LNG") S:%W1LNG["UNDEF" %W1LNG="H"' />

<%@ include file="w1jbarg.jsp" %>

<style>
td {
 <m:out expr='$$RAD^W3CSM(6)' />
}
</style>

<script>
<%@ include file="w1proc.jsp" %>

function ShowRep(msd)
{
  var prm="w4nettimdlvhd.ShowRep;"+msd
  var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) S A=$$SITE^W3R(PRM) S:A="" A="<PUSTO>" W A' varName='PRM' varValue='prm' />
  if ( a == "<PUSTO>" ) return
  if ( a.substr(a.length-1) !== "/" ) a=a+"/"
  //alert("a="+a)
  var to=a+"w4rep.jsp?JB="+GetJB()+"&REPN=TIMDLV&PROG=W4TIMDLV&FIRST=1&NETREP=1"
  //to="http://"+ParseTxt(to,"//",2,20)
  //alert("to="+to)
  //parent.bd.location.replace(to)
  OpenWindow(to)
}

var elold=null

function OnClick(msd)
{
  if ( typeof msd == null || typeof msd == 'undefined' ) msd=""  
  if ( msd == "" ) return

  if ( elold !== null )
  {
    elold.style.backgroundColor="white"
    elold.style.color="black"
    elold.style.fontWeight="normal"
  }
  var el=GetId("td"+msd)
  if ( el !== null && el !== undefined ) 
  { 
   el.style.backgroundColor="red"
   el.style.color="white"
   el.style.fontWeight="bold"

   ShowRep(msd)

   elold=el
  }

}


function GetStam()
{
 return "w3stam.jsp?JB="+GetJB()+"&MSDR=<m:out expr='$G(%ARG("MSDR"))' />"
}

function Stam()
{
 parent.bd.location.replace(GetStam())
}

function OnLoad()
{
}
</script>

</head>

<body onLoad='OnLoad()'>
<div align="center" >
<m:exec expr='D ^W4NETTIM' />
</div>
</m:session>
</body>
</html>

