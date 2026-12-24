<html>
<!-- ----------------------- W3PRTHRHD.JSP ------------ -->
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

function GetSrcId()
{
 return document.getElementById("srcid")
}

function GetCDKV()
{
 return GetVl("arrgrid")
}

function ChangeMenu(sel)
{

 if ( sel == "EDIT" ) 
 {
  var prm="w3prthrhd.ChangeMenu0"
  var editmenu=<m:serverExec expr='S A=$$GETP^%W1PRM("EDITMENU") S:A="" A="<PUSTO>" W A' varName='PRM' varValue='prm' />
  editmenu=Trim(editmenu)
  if ( editmenu == "<PUSTO>" ) editmenu=""
  //alert("editmenu="+editmenu)
  if ( editmenu !=="" ) AskSave(false)

  var nom=GetVl("menu")
  var prm="w3prthrhd.ChangeMenu;"+nom 
  var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D PUT^%W1PRM("EDITMENU",PRM) W 1' varName='PRM' varValue='prm' />
  var to=HrefWithoutFirst(parent.prt)
  to=HrefWithoutPrmS(to,"&SHOW")
  to=to+"&SHOW=1"
  parent.prt.location.replace(to)
 }

}

function NewMenu()
{
 var to="w3prthrvv.jsp?JB="+GetJB()+"&PRM=NEW"
 self.location.replace(to)
}

function DelMenu()
{
 var nom=GetVl("menu")
 var actnom=GetVl("actmenu")
 if ( nom == actnom )
 {
   MsgA("NODELETECURRENTMENU")
   return
 }
 var nm=GetId("menu").name
 nm=ClrRkv(nm)
 var a=confirm(Txt4Msg("AREYOUSHUREDELMENU",nm))
 if (a) {
   var prm="w3prthrhd.DelMenu;"+nom
   var a1=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$DELMENU^W3PRTHR(PRM)' varName='PRM' varValue='prm' />
   var to=HrefWithoutFirst(parent)
   parent.location.replace(to)
 }
}

function ChnMenuName()
{
 var to="w3prthrvv.jsp?JB="+GetJB()+"&PRM=CHN"
 self.location.replace(to)
}


function SearchDisable()
{
 var el=document.getElementById("SearchTbl");
 //alert("SubmDisable: el="+el)
 if (el===null) return;
 if (el===undefined) return;
 el.style.visibility="hidden"
}

function SearchEnable()
{
 var el=document.getElementById("SearchTbl");
 if (el===null) return;
 if (el===undefined) return;
 el.style.visibility="visible"
}

function Search(VL)
{
  //if (VL.length===0) return;
  VL=U2L(VL)
  //alert("VL="+VL)
  var kv="" 
  if ( Trim(VL) == "") kv=GetVl("arrgrid")
  parent.prt.location.replace("w3prthridk.jsp?JB=<m:out expr='$G(%ARG("JB"))' />&MSD=<m:out expr='$G(%ARG("MSD"))' />&CDKV="+kv+"&SRCH="+VL) 
}

function ShowPrt(VL)
{
  //AskSave(false)
  GetId("days").selectedIndex=0
  GetId("hr1").selectedIndex=0
  GetId("hr2").selectedIndex=23
  GetId("mn2").selectedIndex=2
  GetId("timeitems").selectedIndex=0

  parent.prt.location.replace("w3prthridk.jsp?JB=<m:out expr='$G(%ARG("JB"))' />&MSD=<m:out expr='$G(%ARG("MSD"))' />&CDKV="+VL) 
}

function ChangeTime()
{
 var el=GetId("timeitems")
 if ( el !== null && el !== undefined ) 
 {
  el.selectedIndex=0
  el.style.border="3px red solid"
 }
} 

function ShowDay()
{
  GetId("timeitems").style.border="3px green solid"
  var hrf=HrefWithoutFirst(parent.prt)
  hrf=HrefWithoutPrmS(hrf,"DAY")
  hrf=HrefWithoutPrmS(hrf,"SHAA")
  hrf=HrefWithoutPrmS(hrf,"TIMEITEMS")
  for ( j=hrf.length-1 ; hrf.substr(j,1)=="\&" ; j-- )
  hrf=hrf.substr(0,j)
  //alert("hrf1="+hrf)
  hrf=hrf+"&DAY="+GetVl("days")
  hrf=hrf+"&SHAA="+GetVl("hr1")+":"+GetVl("mn1")+"-"+GetVl("hr2")+":"+GetVl("mn2")
  hrf=hrf+"&TIMEITEMS="+GetVl("timeitems")
  //alert("hrf="+hrf)
  parent.prt.location.replace(hrf) 
}

function ChangeGroup(el)
{
 GetId('srcid').value=""
 AskSave(false)
 ShowPrt(el.value)
}

function Back()
{
 BackBO()
}

function SavePrt()
{
  SaveScrollY(parent.prt);
  Save(true)
  //BackBO(false)
}

function SaveAndBack()
{
  Save(false)
  Back()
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
 var tb=parent.prt.GetTblPrt()
 var rowcng;
 var code,nm,mh,desc,show,gr;
 var chn=0
 for ( var i=1; i<tb.rows.length ; i++)
  {
   code=parent.prt.GetCdI(i)
   if (code <0 ) continue;
   rowcng=parent.prt.document.getElementById("chn"+code);
   if (rowcng===null || rowcng === undefined) continue;
   if (rowcng.checked) { chn=1; break;}
  }
  //if (chn == 0 ) return;
  //alert("chn="+chn) 
  var sv=confirm(Txt4Msg("SAVECHANGES"))
  if (sv) {Save(ShowGr)}
}
 
function Save(ShowGr)
{
 //--- 915
 
 var tb=parent.prt.document.getElementById("TblPrt")
 var rowcng;
 var code,show;
 var showe
 //alert("tb="+tb)
 //alert("prtdocid="+prtdocid) 
 var VL,days,meshaa,adshaa
 for ( var i=1; i<tb.rows.length ; i++)
  {
   code=parent.prt.GetCdI(i)
   if (code<0) continue; 
   rowcng=parent.prt.document.getElementById("chn"+code); //-- 951
   if (rowcng !== null && rowcng !== undefined )
    {
     if (rowcng.checked)
     { 
       showe=parent.prt.document.getElementById("show"+code)
       if (showe===null || showe===undefined) continue;
       if (showe.checked) show="1";
       else if (showe.disabled) show="-";
       else if (!showe.checked) show="0";

       prm=code+"~"+show ;
       days=""
       for ( j=1 ; j<8 ; j++ )
       { days=days+GetVl("day"+j+"i"+code,parent.prt)+"," }
       prm=prm+"~"+days+"~"+GetVl("p1i"+code+"hr",parent.prt)+":"+GetVl("p1i"+code+"mn",parent.prt)+"-"+GetVl("p2i"+code+"hr",parent.prt)+":"+GetVl("p2i"+code+"mn",parent.prt)
       //alert("prm="+prm);
       a=<m:serverExec expr='W $$SAVE^W3PRTHR(PRM)' varName='PRM' varValue='prm' /> 
     } //--  checked
    } // -- !== null
  } //-- for

 /*
 if (ShowGr)
  { 
    VL=GetCDKV()
    //alert("VL="+VL)
    ShowPrt(VL)
  }
 */
 var aa=""
 a=<m:serverExec expr='D SAVEND^W3PRTHR W 1' varName='AA' varValue='aa' /> 

 MsgA("SAVED")
}

function ShowMenuPerDays()
{
  var to="w3prthrdays.jsp?JB="+GetJB()+"&FIRST=1"
  CallIfr(to,"ifr",parent.prt,10,"30%","60%","10%","20%")
}

function OnLoad()
{
}

</script>
</head>

<body onLoad="OnLoad()" >

<table dir="<m:out expr='$$^%W1DIR' />" border="0" width="100%""
 style="background-color:<m:out expr='$$BGHD^W3CSS($$COLOR^W3CSS)' />;color:<m:out expr='$$FRHD^W3CSS($$COLOR^W3CSS)' />;"
>
<tr>
 <td 
   style="font-size:<m:out expr='$$^W3FSZ(16)' />;text-align:center"
 > 
  <m:exec expr='W $$H2U^%L1FRM($$^W3MSDG(+$$GETP^%W1PRM("MSD")))_" - "_$$^%W1DICT("MENU")' />
 </td>

<m:if expr='$$^W4TABLET=2'>
 <td>&nbsp;
  <m:exec expr='D SHOWDAYSMENU^W3PRTHR' />
 </td>

 <td><img src="w3save.jpg" name="save" id="saveid" alt="<m:out expr='$$^%W1DICT("SAVE")' />" style="cursor:pointer" onClick="Save(true)" /></td>

<m:if expr='$$^W4TABLET=2'>
 <td width="3%">&nbsp;</td>
</m:if>

 <td><img src="w3close.jpg" name="back" id="backid" alt="<m:out expr='$$^%W1DICT("BACK")' />" style="cursor:pointer" onClick="Back()" /></td>
</m:if>
</tr>
</table>


<table dir="<m:out expr='$$^%W1DIR' />" border="0" width="100%""
 style="background-color:<m:out expr='$$BGHD^W3CSS($$COLOR^W3CSS)' />;color:<m:out expr='$$FRHD^W3CSS($$COLOR^W3CSS)' />;"
>
<tr>
 <td width="8%">&nbsp;
  <m:out expr='$$^%W1DICT("DISPLAYMENU")' />
 </td>

 <td colspan="3">
  <m:exec expr='D SELMENU^W3PRTHR("EDIT")' />
  &nbsp;&nbsp;
  <input type="button" id="newmenu" value="<m:out expr='$$^%W1DICT("NEWMENU")' />" onClick="NewMenu()" style="color:green" />
  &nbsp;&nbsp;&nbsp;
  <input type="button" id="delmenu" value="<m:out expr='$$^%W1DICT("DELMENU")' />" onClick="DelMenu()" style="color:red" />
  &nbsp;&nbsp;
  <input type="button" id="chnname" value="<m:out expr='$$^%W1DICT("CHNMENUNAME")' />" onClick="ChnMenuName()" style="color:blue" />
 </td> 

 <td>&nbsp;</td>

<m:if expr='($$^W4TABLET=2)=0'>
 <td>&nbsp;
  <m:exec expr='D SHOWDAYSMENU^W3PRTHR' />
 </td>

 <td><img src="w3save.jpg" name="save" id="saveid" alt="<m:out expr='$$^%W1DICT("SAVE")' />" style="cursor:pointer" onClick="Save(true)" /></td>
 <td><img src="w3close.jpg" name="back" id="backid" alt="<m:out expr='$$^%W1DICT("BACK")' />" style="cursor:pointer" onClick="Back()" /></td>
</m:if>
</tr>

<tr>
 <td>
  <m:out expr='$$^%W1DICT("GROUP")' />&nbsp;
 </td> 
 <td>
  <m:exec expr='N FIRSTGR,GRSEL S:$G(%ARG("CDKV"))="" FIRSTGR="" S:$G(%ARG("CDKV")) GRSEL=%ARG("CDKV"),GRSEL("CDKV")="",%ARG("ABCKV")=1 D GROUP^W3PRTIDK K FIRSTGR' />
 </td> 

 <td>
  <input type="text" id="srcid" name="SRCH" size="14" onFocus="Select('srcid')" onKeyPress="KeyPress(this.value)" />&nbsp;&nbsp;
  <input type="button" name="submhip" id="submhip" style="<m:out expr='$$FONTFM^W3CSS' />;color:green" value="<m:out expr='$$^%W1DICT("SEARCHITEMALLGROUPS")' />" onClick="ClickSrch()" />
 </td>

 <td>&nbsp;</td>
 <td>&nbsp;</td>

 <td>
  &nbsp;
  </td>

</tr>
</table>

<table dir="<m:out expr='$$^%W1DIR' />" border="0" width="100%"
  style="background-color:<m:out expr='$$BGHD^W3CSS($$COLOR^W3CSS)' />;color:<m:out expr='$$FRHD^W3CSS($$COLOR^W3CSS)' />"
>
 <tr>
  <td width="8%">&nbsp;
   <m:out expr='$$^%W1DICT("SHOWDAYS")' />
  </td>
  <td>
   <m:exec expr='D SELDAY^W3PRTHR' />
  </td>
  <td>&nbsp;</td>
  <td colspan="2" align="center">
   <table style="color:white" width="<m:out expr='$S($$1024^W4WDSCR:"100%",1:"60%")' />">
    <tr>
     <td dir="LTR" <m:out expr='$$^%W1ALIGN' /> >
      <m:exec expr='D SHAA^W3PRTHR("",1) W $$NBSP^%L1FRM(5)' />
     </td>
     <td dir="LTR" <m:out expr='$$^%W1ALIGN' /> ">
      <m:exec expr='D SHAA^W3PRTHR("",2)' />
     </td>
    </tr> 
   </table>
  </td> 
  <td colspan="4">&nbsp;</td>
  <td>
   <m:exec expr='D SELTIMEITEMS^W3PRTHR' />
  </td>
 </tr>
</table>

</m:session>
</body>
</html>




