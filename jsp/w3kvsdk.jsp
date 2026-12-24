<html>
<head>
<!-- ---------------- W3KVSDK --------------- -->
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='S EEFROM="W3KVSDK" D ^%W1ARG,^W3CSS' />
<m:if expr="$G(MSD)" >
  <m:exec expr='D PUT^%W1PRM("MSD",MSD)' />
</m:if>

<script>

<m:exec expr='D PARSE^%W1JS' />

<%@ include file="w1procg.jsp" %>
<%@ include file="w1swapline.jsp" %>
<%@ include file="w1tbl.jsp" %>

function NewOrdiNumber(cd)
{
 var td=document.getElementById("newnmb"+cd)
 if ( td== null || td== undefined) return;
 var a='<input type="text" id="newvalue" maxlength="5" size="5" />'
 a=a+'&nbsp;<input type="button" value="<m:out expr='$$^%W1DICT("SUBMIT")' />" onClick="NewNmb('+cd+')" />'
 //alert("a="+a)
 td.innerHTML=a
 var tm=setTimeout(function(){document.getElementById("newvalue").focus()},300)
}

function NewNmb(cd)
{
 var nvel=document.getElementById("newvalue")
 if (nvel==null || nvel == undefined) return;
 nv=nvel.value
 if (nv=="") {MsgA("ENTERNUMBER");nvel.focus();return; }
 var len= document.getElementById("TblKvz").rows.length - 1
 //alert("len="+len)
 if (+nv < 1 || nv>len)
  {
    MsgA("INVALIDNUMBER");nvel.focus();return; 
  }
  var prm=nv+ ";" + cd
  //alert("prm="+prm)
  var a=<m:serverExec expr='S SEFROM="W3KVSDK" W $$SWAPN^W3KVSDK(PRM)' varName='PRM' varValue='prm' />
  if (a==0) { MsgA("ERROR"); return; }
  Vsv()

}
function Vverx(cd)
{
 var a=<m:serverExec expr='S SEFROM="W3KVSDK" D SWAP^W3KVSDK(CD,-1) W 1' varName='CD' varValue='cd' />
 Vsv()
}

function Vniz(cd)
{
 var a=<m:serverExec expr='S SEFROM="W3KVSDK" D SWAP^W3KVSDK(CD,1) W 1' varName='CD' varValue='cd' />
 Vsv()
}

function Vsv()
{
 parent.kvz.location.replace("w3kvsdk.jsp?JB=<m:out expr="$G(JB)" />&MSD=<m:out expr='$G(%ARG("MSD"))' />&SWAP=1")
 parent.hd.AddChn()
 //parent.document.getElementById("ifrkv").src="w3kvsdk.jsp?JB=<m:out expr="$G(JB)" />&MSD=<m:out expr='$G(%ARG("MSD"))' />&SWAP=1"
}

function SwapLineAction(newline)
{
 var oldcrd=getCookie("OLDCRD"+GetJB())
 if ( oldcrd==null || oldcrd == 'undefined' ) return

 prm="w3ptsidk.Action;"+newline+";"+oldcrd
 //alert("prm="+prm)
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$SWAPN1^W3KVSDK($P(PRM,";"),$P(PRM,";",2))' varName='PRM' varValue='prm' />
 a=Trim(a)
 //alert("a="+a)
 if ( a !=='1')
 {
   //alert("a="+a)
   MsgA("ERROR")
   return false
 }

  //parent.SetChn()
  Vsv()

  return true
} 

</script>
</head>

<body>
<m:exec expr='D ^W3KVSDK' />
<m:if expr='$D(@$$^W3GL("PARSUG"))=0' >
</m:if>

<div id="divbrd"
 style="position:absolute;border:solid 2px brown;visibility:hidden"
 onmouseup="MouseUp(event,'TblKvz')"
 onmousemove="MouseMove(event,'TblKvz')"
>

</m:session>
</body>
</html>




