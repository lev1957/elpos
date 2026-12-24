<html>
<head>
<title>Create & update "set-items" table</title>
<!-- ---------------- W3SETIDK --------------- -->
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='I $G(%ARG("FIRST")) D INIT^W3SETIDK' />
<m:exec expr="D ^%W1ARG" />

<m:exec expr="D ^W3CSS" />
<script>

<m:exec expr='D PARSE^%W1JS' />

<%@ include file="w1procg.jsp" %>
<%@ include file="w1tbl.jsp" %>
<%@ include file="w1swapline.jsp" %>

var chn=0
function AddChn()
{ chn=chn+1; }

function CngQnMax(vl)
{
 parent.SetChn() 
 vl=vl+""
 var a=<m:serverExec expr='W $$SETQNMAX^W3SETIDK(VL)' varName='VL' varValue='vl' />
}

function CngNmSet(vl)
{
 parent.SetChn()
 vl=U2L(vl)
 var a=<m:serverExec expr='W $$SETNMSET^W3SETIDK(VL)' varName='VL' varValue='vl' />
}

function ShowSet()
{
 var nset=GetVl("copyfrom")
 if ( isNaN(nset) ) return
 if ( nset < 1 ) return
 var to="w3setvw.jsp?JB="+GetJB()+"&SET="+nset+"&SETKIND=1&FIRST=1"
 CallIfr(to,"ifr",self,10,"96%","96%","2%","2%")
}

function CopySet()
{
 var nset=GetVl("copyfrom")
 if ( isNaN(nset) ) return
 if ( nset < 1 ) return

 parent.SetChn() 

 var to="w3setidk.jsp?JB="+GetJB()+"&SET=<m:out expr='$G(%ARG("SET"))' />&COPYSET="+nset+"&FIRST=1"
 //alert("to="+to)
 self.location.replace(to)
}

function Vsv()
{
 self.location.replace("w3setidk.jsp?JB=<m:out expr="$G(JB)" />&MSD=<m:out expr='$G(%ARG("MSD"))' />&SET=<m:out expr='$G(%ARG("SET"))' />&SHMV="+AddChn())
 AddChn()
}

function Vverx(cd)
{
 cd=cd+""
 parent.Save(0,1)
 var a=<m:serverExec expr='D SWAP^W3SETIDK(CD,-1) W 1' varName='CD' varValue='cd' />
 Vsv()
}

function Vniz(cd)
{
 cd=cd+""
 parent.Save(0,1)
 var a=<m:serverExec expr='D SWAP^W3SETIDK(CD,1) W 1' varName='CD' varValue='cd' />
 Vsv()
}

function NewNmb(cd)
{
 var nvel=document.getElementById("newvalue")
 if (nvel==null || nvel == undefined) return;
 nv=nvel.value
 if (nv=="") {MsgA("ENTERNUMBER");nvel.focus();return; }
 var len= document.getElementById("TblSet").rows.length - 1
 //alert("len="+len)
 if (+nv < 1 || nv>len)
  {
    MsgA("INVALIDNUMBER");nvel.focus();return;
  }
  var prm=nv+ ";" + cd
  //alert("prm="+prm)
  var a=<m:serverExec expr='W $$SWAPN^W3SETIDK(PRM)' varName='PRM' varValue='prm' />
  if (a==0) { MsgA("ERROR"); return; }
  Vsv()
}

function NewNp(cd,npold)
{
 var nv=GetVl("newnp"+cd)
 if (nv=="") {MsgA("ENTERNUMBER");nvel.focus();return; }

 var len= document.getElementById("TblSet").rows.length - 1
 //alert("len="+len)
 if (+nv < 1 || nv>len)
  {
    MsgA("INVALIDNUMBER");nvel.focus();return;
  }
  var prm=nv+ ";" + npold
  //alert("prm="+prm)
  var a=<m:serverExec expr='W $$SWAPN^W3SETIDK(PRM)' varName='PRM' varValue='prm' />
  if (a==0) { MsgA("ERROR"); return; }
  Vsv()
}

function SwapLineAction(newline)
{
 var oldcrd=getCookie("OLDCRD"+GetJB())
 if ( oldcrd==null || oldcrd == 'undefined' ) return

 prm="w3setidk.Action;"+newline+";"+oldcrd
 //alert("SwapLineAction.prm="+prm)

 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$SWAPN^W3SETIDK(PRM)' varName='PRM' varValue='prm' />

 a=Trim(a)
 if ( a !=='1')
 {
   MsgA("ERROR")
   return false
 }

  parent.SetChn() 
  var to=HrefWithoutFirst(self)
  self.location.replace(to)

  return true
} 


function ShowConflict(prm)
{
 var to="w4showcnfl.jsp?JB="+GetJB()+"&TXT="+prm
 //alert("ShowConflict:to="+to)
 CallIfr(to,"ifr",self,10,"80%","80%","10%","10%")
}

function ShowPrint(cd)
{
 var to="w4vwprn.jsp?JB="+GetJB()+"&CD="+cd
 CallIfr(to,"ifr",self,10,"50%","80%","25%","10%")
}

function OnUnload()
{
}
</script>
</head>

<body onUnload='OnUnload()' >

<m:if expr='$G(%ARG("SET"))' >
 <m:exec expr='D ^W3SETIDK' />
</m:if>

<m:if expr='$D(@$$^W3GL("PAR"))=0' >
 <script>
  MsgA("NOITEMS");
  //parent.close();
 </script>
</m:if>

<iframe name="cwindow" id="ifr" class="ifr"></iframe>

<div id="divbrd"
 style="position:absolute;border:solid 2px brown;visibility:hidden"
 onmouseup="MouseUp(event,'TblSet')"
 onmousemove="MouseMove(event,'TblSet')"
>

</m:session>
</body>
</html>



















