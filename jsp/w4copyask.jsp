
<html>
<!-- ----------- w4copyask.jsp ------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<m:if expr='$G(%ARG("FIRST"))' >
 <m:exec expr='S EEFROM="W4COPYASK" D CLEAR^W4SCASK D PUT^%W1PRM("VP","COPY")' />
</m:if>

<m:exec expr='S EEFROM="W4COPYASK" D ^%W1ARG,^W4CSS' />

<script>
<%@ include file="w1procg.jsp" %>
<%@ include file="w4proc.jsp" %>

function MsgI(Txt,Prm,Style,wd,hg,left,top,kind)
 {
  if ( POrd() !== null && POrd() !== undefined )
  {
   //alert("ord.msgi")
   POrd().MsgI(Txt,Prm,Style,wd,hg,left,top,kind)
  }
 }

function Ord()
{
  return "<m:out expr='$G(%ARG("ORD"))' />"
}

function ClickMenu(vl,cdnm)
{
  var prm="w4copyask.ClickMenu;"+vl
  //alert("prm="+prm)
  var a=<m:serverExec expr='S PRM=$P(PRM,";",2,20) W $$SBM^W4SCASK(PRM)' varName='PRM' varValue='prm' />
  //alert("a="+a)
  if ( a=='END' )
   {
      CopyOrd(Ord())
      return
   }

  ShowPage()
}

function CopyOrd(oldord)
{
  var prm="w4ordvwfn.CopyOrder;"+oldord
  var res=<m:serverExec expr='N ORD S ORD=$$^W4PRMSRV(PRM) W $$COPY^W4HZBIT(ORD_";C")' varName='PRM' varValue='prm' />
  res=Trim(res)
  //alert("res="+res)
  var er=ParseTxt(res,":",1,1)
  var neword=ParseTxt(res,":",2,2)
  var msg=ParseTxt(res,":",3,3)
  if ( er== "ER" )
  { 
   MsgI(msg)
   return
  }

  if ( +neword>0 )
  {
    var to="w4ordvw.jsp?JB="+GetJB()+"&ORD="+neword
    parent.location.replace(to)
    return
  }
}

function Back(prm)
{
  BackHref("HRFN")
}

function ShowPage()
{
 self.location.replace('w4copyask.jsp?JB='+GetJB()+'&VZ=<m:out expr='$G(%ARG("VZ"))' />&ORD=<m:out expr='$G(%ARG("ORD"))' />')
}

function Cnc()
{
  var prm="w4copyask.Cnc; "
  var a=<m:serverExec expr='W $$CNC^W4SCASK(PRM)' varName='PRM' varValue='prm' />
  BackHref("HRFN")
}

function OnLoad()
{
} 

function OnUnload()
{ 
} 
</script>

</head>
<body onLoad='OnLoad()' onUnload="OnUnload()" >
<m:exec expr='D ^W4SCASK' />

</m:session>
</body>
</html>



