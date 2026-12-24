<html>
<!-- ----------------------- W3THUMHS.JSP ------------ -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr="D ^%W1ARG,^W3CSS K ^[$$^W3MAIN]TMPLAST(+$G(JB))" /> 

<script>

<%@ include file="w1procg.jsp" %>
<%@ include file="w3procbo.jsp" %>

function Back()
{
 var upd=getCookie("thum"+GetJB())
 if ( upd !== null && upd !== undefined )
 {
   setCookie("thum"+GetJB(),0,0)
   if ( upd == '1' ) AskSave(true)
 }

 BackHref("HRFIT",parent)
}

var chn=0
function AddChn()
{ chn=chn+1; }


function AskSave(Z)
{
 if ( typeof Z == 'undefined' ) { Z= false }
 if (chn===0  && !Z ) return false
 chn=0
 var sv=confirm(Txt4Msg("SAVECHANGES"))
 if (sv) {Save(0)}
}
 
function Save(Ask)
{
 var prm="w4thumhd"
 var a=<m:serverExec expr='D SAVEND^W4THUM W 1' varName='PRM' varValue='prm' /> 

 setCookie("thum"+GetJB(),'',0)
 MsgA("SAVED")
 //Back()
}

function ShowKvp(VL)
{
  parent.par.location.replace("w4thumidk.jsp?JB=<m:out expr='$G(%ARG("JB"))' />&MSD=<m:out expr='$G(%ARG("MSD"))' />&CDKV="+VL) 
}

function ShowPrt()
{
}

function ProcSrch()
{
 var upd=getCookie("thum"+GetJB())
 if ( upd !== null && upd !== undefined )
 {
   if ( upd == '1' ) AskSave(true)
 }

 ClickSrch()
}

function GetSrcId()
{
 return document.getElementById("srcid")
}

function Search(VL)
{
  VL=VL+""
  //alert("VL1="+VL+" LEN="+VL.length)
  //if (VL.length===0) return;
  VL=U2L(VL)
  //alert("VL2="+VL)
  var kv=""
  if (Clear(VL) == "" ) kv=ClrVl("grkvp")
  parent.par.location.replace("w4thumidk.jsp?JB="+GetJB()+"&CDKV="+kv+"&SRCH="+VL) 
}

function OnLoad()
{
}
</script>
</head>
<!--
<body style="<m:out expr='$$BGHDORD^W3CSS($$COLOR^W3CSS)' />" onLoad="OnLoad()" >
-->
<body onLoad="OnLoad()" >
<table dir="<m:out expr='$$^%W1DIR' />" border="0" width="98%" style="background-color:<m:out expr='$$BGHD^W3CSS($$COLOR^W3CSS)' />;color:<m:out expr='$$FRHD^W3CSS($$COLOR^W3CSS)' />;position:absolute;top:2pt">
<tr>
 <td colspan="4" style="font-size:<m:out expr='$$^W3FSZ(16)' />;text-align:center" >
 <m:exec expr='W $$H2U^%L1FRM($$^W3MSDG(+MSD))_" - "_$$^%W1DICT("ITEMSDIAP")' />
 </td>
</tr>

<tr>
 <td width="30%" >
  <b><m:out expr='$$^%W1DICT("GROUP")' /></b>&nbsp;
  <m:exec expr='N FIRSTGR S FIRSTGR="ALL" D GROUP^W3KVPIDK K FIRSTGR' />
 </td> 

 <td width="15%">&nbsp;</td>

 <td><input type="text" id="srcid" name="SRCH" size="16" onFocus="Select('srcid')" onKeyPress="KeyPress(this.value,event)"  />&nbsp;
   <input type="button" name="submhip" id="submhip" style="<m:out expr='$$FONTFM^W3CSS' />;color:green" value="<m:out expr='$$^%W1DICT("SEARCHITEMALLGROUPS")' />" onClick="ProcSrch()" />
 </td>
 <td><img src="w3save.jpg" style="cursor:pointer" name="save" id="saveid" alt="Save" onClick="Save()" /></td>

<m:if expr='$$^W4TABLET=2'>
 <td width="3%">&nbsp;</td>
</m:if>

 <td><img src="w3close.jpg" style="cursor:pointer" name="back" id="back" alt="Close" onClick="Back()" /></td>
</tr></table>
</m:session>
</body>
</html>




