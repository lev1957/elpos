<html>
<!-- ----------------------- W3MVCHD.JSP ------------ -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr="D ^%W1ARG,^W3CSS" /> 
<m:if expr='$G(%ARG("MSD"))' >
<m:exec expr='D PUT^%W1PRM("MSD",%ARG("MSD"))' /> 
</m:if>
<script>

<%@ include file="w1procg.jsp" %>
<%@ include file="w3procbo.jsp" %>

function ShowMvc(VL)
{
  AskSave(false)
  parent.mvc.location.replace("w3mvcidk.jsp?JB=<m:out expr='$G(%ARG("JB"))' />&MSD=<m:out expr='$G(%ARG("MSD"))' />") 
}

function Back()
{
 BackBO()
}

function SaveMvc()
{
  SaveScrollY(parent.mvc);
  Save(true)
}

var FUNC=0
var CODE=1
var NAME=2
var MH=3
var DESC=4
var GROUP=6
var SHOW=7 
var CHN=8


function AskSave(ShowGr)
{
 var tb=parent.mvc.GetTblMvc()
 var rowcng;
 var code,nm,mh,desc,show,gr;
 var chn=0
 for ( var i=1; i<tb.rows.length ; i++)
  {
   code=parent.mvc.GetCdI(i)
   if (code <0 ) continue;
   rowcng=GetMvcEl("chn"+code);
   if (rowcng===null || rowcng === undefined) continue;
   if (rowcng.checked) { chn=1; break;}
  }
  if (chn == 0 ) return;
  //alert("chn="+chn) 
  var sv=confirm(Txt4Msg("SAVECHANGES"))
  if (sv) {Save(ShowGr)}
}
 
function Save(ShowGr)
{
 //--- 915
 
 //alert("Save")
 var tb=parent.mvc.GetTblMvc()
 //alert("tb="+tb)
 var rowcng;
 var code,nm,mh,desc,show,gr;
 var nme,mhe,desce,showe,gre
 var VL;
 for ( var i=1; i<tb.rows.length ; i++)
  {
   code=parent.mvc.GetCdI(i)
   if (code<0) continue; 
   rowcng=GetMvcEl("chn"+code); //-- 951
   if (rowcng !== null && rowcng !== undefined )
    {
     if (rowcng.checked)
     { 
       nme=GetMvcEl("name"+code)
       if (nme==null || nme == undefined ) continue;
       nm=nme.value
       //alert("nm="+nm) 
       if (nm.length==0 ) continue;

       qne=GetMvcEl("qn"+code)
       if (qne===null || qne === undefined ) continue;
       qn=qne.value  
       if (qn.length==0 || isNaN(qn)) continue;

       mhe=GetMvcEl("mh"+code)
       if (mhe===null || mhe === undefined ) continue;
       mh=mhe.value  

       medatedd=GetMvcEl("MEDAT"+code+"IDdd")
       if (medatedd===null || medatedd === undefined ) continue;
       medd=medatedd.value  

       medatemm=GetMvcEl("MEDAT"+code+"IDmm")
       if (medatemm===null || medatemm === undefined ) continue;
       memm=medatemm.value  

       medateyy=GetMvcEl("MEDAT"+code+"IDyy")
       if (medateyy===null || medateyy === undefined ) continue;
       meyy=medateyy.value  //678
       //alert("meyy="+meyy) 

       addatedd=GetMvcEl("ADDAT"+code+"IDdd")
       if (addatedd===null || addatedd === undefined ) continue;
       addd=addatedd.value  

       addatemm=GetMvcEl("ADDAT"+code+"IDmm")
       if (addatemm===null || addatemm === undefined ) continue;
       admm=addatemm.value  

       addateyy=GetMvcEl("ADDAT"+code+"IDyy")
       if (addateyy===null || addateyy === undefined ) continue;
       adyy=addateyy.value  
       //alert("adyy="+adyy) 

       showe=GetMvcEl("show"+code)
       if (showe===null || showe===undefined) continue;
       if (showe.checked) show="1";
       else if (showe.disabled) show="-";
       else show="0";

       prm=code+"~"+qn+"~"+ClWeb(nm)+"~"+mh+"~"+medd+"."+memm+"."+meyy+"~"+addd+"."+admm+"."+adyy+"~"+show;
       //alert("prm="+prm);
       a=<m:serverExec expr='W $$SAVE^W3MVCIDK(PRM)' varName='PRM' varValue='prm' /> 
     } //--  checked
    } // -- !== null
  } //-- for

 var aa=""
 a=<m:serverExec expr='D SAVEND^W3MVCIDK W 1' varName='AA' varValue='aa' /> 
 if (ShowGr)
  { 
    parent.mvc.location.replace("w3mvcidk.jsp?JB=<m:out expr='$G(%ARG("JB"))' />&MSD=<m:out expr='$G(%ARG("MSD"))' />") 
  }
 
}

function GetMvcEl(id)
{
 return parent.mvc.document.getElementById(id)
}

function OnLoad()
{
}
</script>
</head>

<body style="<m:out expr='$$BGHDORD^W3CSS($$COLOR^W3CSS)' />"  >

<table dir="<m:out expr='$$^%W1DIR' />" border="0" width="100%" style="background-color:<m:out expr='$$BGHD^W3CSS($$COLOR^W3CSS)' />;color:<m:out expr='$$FRHD^W3CSS($$COLOR^W3CSS)' />;position:absolute;top:2pt">
<tr>
<td width="15%">&nbsp;</td>
<td width="70%" style="font-size:<m:out expr='$$^W3FSZ(18)' />;text-align:center" >
 <m:exec expr='W $$H2U^%L1FRM($$^W3MSDG(+MSD))_" - "_$$^%W1DICT("SALES")' />
</td>
<td width="7%"><img src="w3save.jpg" name="save" id="saveid" alt="<m:out expr='$$^%W1DICT("SAVE")' />" style="cursor:pointer" onClick="SaveMvc()" /></td>
<!--
<td width="7%"><img src="w3close.jpg" name="back" id="backid" alt="<m:out expr='$$^%W1DICT("BACK")' />" style="cursor:pointer" onClick="Back()" /></td>
-->
<td>&nbsp;</td>
</tr></table>
</m:session>
</body>
</html>




