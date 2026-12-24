<html>
<head>
<title>Create & update "Tree-Sets" table</title>
<!-- ---------------- W3TREEIDK --------------- -->
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<m:exec expr="D ^%W1ARG" />
<m:if expr="$G(MSD)" >
  <m:exec expr='D PUT^%W1PRM("MSD",MSD)' />
</m:if>

<m:exec expr="D ^W3CSS" />

<script>

<m:exec expr='D PARSE^%W1JS' />

<%@ include file="w1procg.jsp" %>
<%@ include file="w1tbl.jsp" %>

var chn=0
function AddChn()
{ chn=chn+1; }

function Vsv()
{
 parent.ShowCont(1) 
 //self.location.replace("w3treeidk.jsp?JB=<m:out expr="$G(JB)" />&MSD=<m:out expr='$G(%ARG("MSD"))' />&PARENT=<m:out expr='$G(%ARG("PARENT"))' />&SHMV="+AddChn())
 AddChn()
}

function GetCdI(cd)
{
 var tb=GetId("Tbls"+cd)
}

function Vverx(cd)
{
 parent.SetChn()
 cd=cd+""
 var a=<m:serverExec expr='D SWAP^W3TREIDK(CD,-1) W 1' varName='CD' varValue='cd' />
 Vsv()
}

function Vniz(cd)
{
 parent.SetChn()
 cd=cd+""
 var a=<m:serverExec expr='D SWAP^W3TREIDK(CD,1) W 1' varName='CD' varValue='cd' />
 Vsv()
}

function TstQn(cd,qn)
{
 var nset=GetId("qn"+cd).name
 //alert("nset="+nset)
 var ns=nset.substr(2)
 var prm="w3treeidk.TstQn;"+ns
 var max=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$COLSET^W3TREIDK(PRM)' varName='PRM' varValue='prm' />
 max=Trim(max)
 max=parseInt(max)
 //alert("max="+max)
 var arr=document.getElementsByName(nset)
 var sum=0
 var arln=arr.length 
 //alert("arln="+arln)
 for ( i=0 ; i<arln ; i++ )
 {
   arvl=arr[i].value
   if ( isNaN(arvl) ) arvl=0

   sum=+sum+(+arvl)
 } 
 //alert("sum="+sum) 
 if ( sum > max && max > 0 )
 {
  MsgA("QNTOOMUCH")
  //return false 
 }
 return true
} 

function ChnQn(Parent,Cd)
{
  var qn=GetVl("qn"+Cd)
  if ( !TstQn(Cd,qn) )
  {
    var prm=Parent+";"+Cd
    qn=<m:serverExec expr='W +$$GETQN^W3TREIDK(PRM)' varName='PRM' varValue='prm' />
    GetId("qn"+Cd).value=qn
    return
  }

  parent.SetChn()
  var prm=Parent+";"+Cd+";"+qn
  //alert("prm="+prm)
  var a=<m:serverExec expr='D SETQN^W3TREIDK(PRM) W 1' varName='PRM' varValue='prm' />
}

function ChnMh(Parent,Cd,Vl)
{
  parent.SetChn()
  var prm=Parent+";"+Cd+";"+GetVl("mh"+Cd)+";"+GetVl("comp"+Cd)
  //alert("prm="+prm)
  var a=<m:serverExec expr='D SETMH^W3TREIDK(PRM) W 1' varName='PRM' varValue='prm' />
}

function OnLoad()
{
 <m:if expr='+$G(%ARG("PARENT"))=0' >
   var par=parent.GetParent()
   if ( par > 0 )
    {
      parent.ShowTree(1)
    }
 </m:if>
}
</script>
</head>

<body onLoad="OnLoad()">
<m:if expr='$G(%ARG("PARENT"))!$G(%ARG("SEARCHTREE"))' >
 <m:exec expr='D ^W3TREIDK' />
</m:if>
<iframe name="cwindow" id="ifrmsg" class="ifr"></iframe>
</m:session>
</body>
</html>




