<html>
<!-- ----------------------- W3KVZHD.JSP ------------ -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='S EEFROM="W3KVZHD" D ^%W1ARG,^W3CSS K ^[$$^W3MAIN]TMPLAST(+$G(JB))' /> 

<script>

<%@ include file="w1procg.jsp" %>
<%@ include file="w3procbo.jsp" %>

function Back()
{
 BackBO()
}

var FUNC=0
var CODE=1
var NAME=2
var SHOW=3
var CHN=4

function AskSave(ShowGr)
{
 var tb=parent.kvz.document.getElementById("TblKvz");
 var rowcng;
 var code,nm,mh,desc,show,gr;
 var chn=0
 for ( var i=1; i<tb.rows.length ; i++)
  {
   code=parent.kvz.GetCdI(i)
   if (code < 0 ) continue;
   rowcng=parent.kvz.document.getElementById("chn"+code);
   if (rowcng===null || rowcng === undefined) continue;
   if (rowcng.checked) { chn=1; break;}
  }
  if (chn == 0 ) return;
  var sv=confirm(Txt4Msg("SAVECHANGES"))
  if (sv) {Save(ShowGr)}
}
function kvzdocid(ID)
{  return parent.kvz.document.getElementById(ID) }

function Save(ShowGr)
{
 //--- 915
 SaveScrollY(parent.kvz)

 var tb=parent.kvz.document.getElementById("TblKvz");
 var rowcng;
 var code,nm,show,chn;
 var nme,showe,gre,chne;
 var VL;
 for ( var i=1; i<tb.rows.length ; i++)
  {
   code=parent.kvz.GetCdI(i)
   if (code<0) continue; 
   rowcng=kvzdocid("chn"+code); //-- 951
   if (rowcng !== null && rowcng !== undefined )
    {
     if (rowcng.checked)
     { 
       nme=kvzdocid("name"+code)
       if (nme==null || nme == undefined ) continue;
       nm=nme.value
       if (nm.length==0 ) continue;

       cmnte=kvzdocid("cmnt"+code)
       if (cmnte==null || cmnte == undefined ) continue;
       cmnt=cmnte.value

       showe=kvzdocid("show"+code)
       if (showe===null || showe===undefined) continue;

       if (showe.checked) show="1";
       else if (showe.disabled) show="-";
       else show="0";

       prm=code+"~"+ClrRkv(nm)+"~"+ClrRkv(cmnt)+"~"+show;
       //alert("prm="+prm);
       a=<m:serverExec expr='S SEFROM="W3KVZHD" W $$SAVE^W3KVZIDK(PRM)' varName='PRM' varValue='prm' /> 
     } //--  checked
    } // -- !== null
  } //-- for

 if (ShowGr)
  {
   parent.kvz.location.replace("w3kvzidk.jsp?JB=<m:out expr='$G(%ARG("JB"))' />&MSD=<m:out expr='$G(%ARG("MSD"))' />") 
  }
 var aa=""
 a=<m:serverExec expr='S SEFROM="W3KVZHD" D SAVEND^W3KVZIDK W 1' varName='AA' varValue='aa' /> 

 MsgA("SAVED")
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
<td width="25%">&nbsp;</td>
<td width="50%" style="font-size:<m:out expr='$$^W3FSZ(16)' />;text-align:center" >
 <m:exec expr='S EEFROM="W3KVZHD" W $$H2U^%L1FRM($$^W3MSDG(+MSD))_" - "_$$^%W1DICT("ITEMSGROUPS")' />
</td>
<td width="12%"></td>
<td><img src="w3save.jpg" name="save" id="saveid" style="cursor:pointer" alt="<m:out expr='$$^%W1DICT("SAVE")' />" onClick="Save(true)" /></td>
<td><img src="w3close.jpg" name="back" id="backid" style="cursor:pointer" alt="<m:out expr='$$^%W1DICT("BACK")' />" onClick="Back()" /></td>
</tr></table>
</m:session>
</body>
</html>




