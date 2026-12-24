<html>
<!-- ----------------------- W3TRITHD.JSP ------------ -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr="D ^%W1ARG,^W3CSS" /> 

<script>

<%@ include file="w1procg.jsp" %>
<%@ include file="w3procbo.jsp" %>

function Back()
{
 BackBO()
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
 var a,prm,tb,cd,id,i,vl

 tb=GetId("TblPrt",parent.par)
 if ( tb == undefined || tb == null ) return

 for ( i=1 ; i < tb.rows.length ; i++ )
 {
  cdid=tb.rows[i].id
  //alert("cdid"+i+" = "+cdid)
  cd=cdid.substr(2)
  vl=GetVl("custit"+cd,parent.par)
  if ( isNaN(vl) )
  {
   MsgA("CODENOTVALID")
   GetId("custit"+cd,parent.par).select()
   return
  }
  prm="w3trithd.Save;"+cd+";"+vl
  //alert("prm="+prm)
  var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D SAVE^W3TRITDK(PRM) W 1' varName='PRM' varValue='prm' /> 
 }

 prm="w3trithd2.Save-End"
 a=<m:serverExec expr='D SAVEND^W3TRITDK(PRM) W 1' varName='PRM' varValue='prm' /> 
 parent.par.location.replace(HrefWithoutFirst(parent.par))
 chn=0

 MsgA("SAVED")
}

function ShowKvp(VL)
{
  parent.par.location.replace("w3tritdk.jsp?JB=<m:out expr='$G(%ARG("JB"))' />&MSD=<m:out expr='$G(%ARG("MSD"))' />&CDKV="+VL) 
}

function ShowPrt()
{
}

function OnLoad()
{
}
</script>
</head>

<body onLoad="OnLoad()" >
<table dir="<m:out expr='$$^%W1DIR' />" border="0" width="98%" style="background-color:<m:out expr='$$BGHD^W3CSS($$COLOR^W3CSS)' />;color:<m:out expr='$$FRHD^W3CSS($$COLOR^W3CSS)' />;position:absolute;top:2pt">
<tr>
<td width="30%" >
  <b><m:out expr='$$^%W1DICT("GROUP")' /></b>&nbsp;
  <m:exec expr='N FIRSTGR S FIRSTGR="KVP" D GROUP^W3KVPIDK K FIRSTGR' />
</td> 
<td style="font-size:<m:out expr='$$^W3FSZ(16)' />;text-align:left" >
 <m:exec expr='W $$H2U^%L1FRM($$^W3MSDG(+MSD))_" - "_$$^%W1DICT("ITEMSTRANSLATIONTABLE")' />
</td>
<td width="15%">&nbsp;</td>

<td><img src="w3save.jpg" style="cursor:pointer" name="save" id="saveid" alt="Save" onClick="Save()" /></td>
<td><img src="w3close.jpg" style="cursor:pointer" name="back" id="backid" alt="Close" onClick="Back()" /></td>
</tr></table>
</m:session>
</body>
</html>




