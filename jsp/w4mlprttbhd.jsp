<html>
<!-- ----------------------- W4MLPRTTBHD.JSP ------------ -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='D ^%W1ARG,^W3CSS D:$G(%ARG("MSD")) PUT^%W1PRM("MSD",%ARG("MSD")) S MSD=$$GETP^%W1PRM("MSD")' /> 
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

function HrefIdk()
{
 var to="w4mlprttbbd.jsp?JB=<m:out expr='$G(%ARG("JB"))' />"
 return to
}

function ClickSearch()
{
 AskSave(false)
 var hrf=self.location.href
 hrf=HrefWithoutPrmS(hrf,"&SEARCH")
 ClickSrch()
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
  VL=VL+""
  VL=U2L(VL)
  var kv=""
  if (Clear(VL) == "" ) kv=ClrVl("arrgrid")
  parent.prt.location.replace(HrefIdk()+"&CDKV="+kv+"&SRCH="+VL) 
}

function ShowPrt(VL)
{
  //AskSave(false)
  parent.prt.location.replace(HrefIdk()+"&CDKV="+VL+"&SORT="+GetVl("sort")) 
}

function PrintPrt()
{
  //AskSave(false)
  var hrf=parent.location.href
  hrf=HrefWithoutPrmS(hrf,"&CDKV")
  hrf=hrf+"&CDKV="+GetVl("arrgrid")

  PutHrf("HRFBACK-S",hrf)

  var to="w4mlprttbpc.jsp?JB="+GetJB()
  to=to+"&CDKV="+GetVl("arrgrid")

  parent.location.replace(to)
}

function ChangeSort()
{
 ShowPrt(GetVl("arrgrid"))
}

function ChangeGroup(el)
{
 GetId('srcid').value=""
 AskSave(false)
 ShowPrt(el.value)
}

function Back()
{
 if ( !AskSave(false)) return 
 BackHref("HRFBMLT",parent)
}

function SavePrt()
{
  SaveScrollY(parent.prt);
  Save(true)
}

var FUNC=0
var CODE=1
var NAME=2
var GROUP=3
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
   //alert("code="+code)
   rowcng=parent.prt.document.getElementById("chn"+code);
   if (rowcng===null || rowcng === undefined) continue;
   if (rowcng.checked) { chn=1; break;}
  }
  //alert("chn="+chn) 
  if (chn == 0 ) return true;
  var sv=confirm(Txt4Msg("SAVECHANGES"))
  if (sv) { if ( !Save(ShowGr) ) return false }
  return true
}
 
function Save(ShowGr)
{
 //--- 915
 
 var tb=parent.prt.document.getElementById("TblPrt")
 var rowcng;
 var code,nm,mh,desc,show,gr,weight;
 var nme,mhe,desce,showe,gre
 //alert("tb="+tb)
 //alert("prtdocid="+prtdocid) 

 var VL,chn;
 for ( var i=1; i<tb.rows.length ; i++)
  {
   code=parent.prt.GetCdI(i)
   if (code<0) continue; 
   rowcng=parent.prt.document.getElementById("chn"+code); //-- 951
   if (rowcng !== null && rowcng !== undefined )
    {
     chn=0
     if (rowcng.checked) chn=1
     if (true)
     { 
       nm=GetVl("name"+code, parent.prt)
       if ( nm == "" ) continue

       gr=GetVl("gr"+code,parent.prt) 
       emhz=GetVl("emhzm-"+code,parent.prt) 
       emsfr=GetVl("emsfr-"+code,parent.prt) 
       mlmin=GetVl("mlmin-"+code,parent.prt) 
       nkhzm=GetVl("nkhzm-"+code,parent.prt) 
       rama=GetVl("rama-"+code,parent.prt) 

       showe=parent.prt.document.getElementById("show"+code)
       show="1"
       if (showe===null || showe===undefined) continue;
       if (showe.checked) show="0";

       prm=code+"~"+ClWeb(nm)+"~"+gr+"~"+emhz+"~"+emsfr+"~"+mlmin+"~"+nkhzm+"~"+rama+"~"+show+"~"+chn
       //alert("prm="+prm)
       a=<m:serverExec expr='W $$SAVE^W4MLPRTB(PRM)' varName='PRM' varValue='prm' /> 
     } //--  checked
    } // -- !== null
  } //-- for

 if (ShowGr)
 { 
    VL=GetCDKV()
    //alert("VL="+VL)
    parent.prt.location.replace(HrefIdk()+"&CDKV="+VL) 
 }

 var aa=""
 a=<m:serverExec expr='D SAVEND^W4MLPRTB W 1' varName='AA' varValue='aa' /> 

 MsgA("SAVED")
 return true
}

function OnLoad()
{
 GetId("srcid").focus()
}
</script>
</head>

<body onLoad="OnLoad()" >
<table dir="<m:out expr='$$^%W1DIR' />" border="0" width="98%" style="background-color:<m:out expr='$$BGHD^W3CSS($$COLOR^W3CSS)' />;color:<m:out expr='$$FRHD^W3CSS($$COLOR^W3CSS)' />;position:absolute;top:2pt">
 <tr>
  <td  colspan="6" style="font-size:<m:out expr='$$^W3FSZ(18)' />;text-align:center" >
   <m:exec expr='W $$H2U^%L1FRM($$^W3MSDG(+MSD))_" - "_$$^%W1DICT("STOCKITEMSTABLE")' />
  </td>
 </tr>

 <tr>
  <td width="<m:out expr='$S($$GET^%W1PRM("PR800"):"40%",1:"30%")' />"
   <m:if expr='$G(%ARG("SEARCH"))=""' >&nbsp;
    <b><m:out expr='$$^%W1DICT("GROUP")' /></b>&nbsp;
    <m:exec expr='N FIRSTGR,GRSEL S:$G(%ARG("CDKV"))="" FIRSTGR="" S:$G(%ARG("CDKV")) GRSEL=%ARG("CDKV"),GRSEL("CDKV")="" D GROUP^W4MLPRTB K FIRSTGR' />
   </m:if> 
  </td> 

  <td>
   &nbsp;
   <m:if expr='$G(%ARG("SEARCH"))=""' >
    <m:exec expr='D SELSORT^W4MLPRTB' />
   </m:if>
  </td>

  <m:if expr='+$$GET^%W1PRM("PR800")=0' >
   <td><input type="text" id="srcid" name="SRCH" size="16" onFocus="Select('srcid')" onKeyPress="KeyPress(this.value,event)"  />&nbsp;
   <input type="button" name="submhip" id="submhip" style="<m:out expr='$$FONTFM^W3CSS' />;color:green" value="<m:out expr='$$^%W1DICT("SEARCHITEMALLGROUPS")' />" onClick="ClickSearch()" /></td>
  </m:if>


  <td>&nbsp;</td>

  <td><img src="w3save.jpg" name="save" id="saveid" alt="<m:out expr='$$^%W1DICT("SAVE")' />" style="cursor:pointer" onClick="SavePrt()" /></td>

  <td><img src="w3print.jpg" name="print" id="printid" alt="<m:out expr='$$^%W1DICT("PRINT")' />" style="cursor:pointer" onClick="PrintPrt()" /></td>

  <td><img src="w3close.jpg" name="back" id="back" alt="<m:out expr='$$^%W1DICT("BACK")' />" style="cursor:pointer" onClick="Back()" /></td>
  </tr>


  <m:if expr='+$$GET^%W1PRM("PR800")' >
  <tr>
   <td><input type="text" id="srcid" name="SRCH" size="16" onFocus="Select('srcid')" onKeyPress="KeyPress(this.value,event)" />&nbsp;&nbsp;
    <input type="button" name="submhip" id="submhip" style="<m:out expr='$$FONTFM^W3CSS' />;color:green" value="<m:out expr='$$^%W1DICT("SEARCHITEMALLGROUPS")' />" onClick="ClickSearch()" />
   </td> 

   <td>&nbsp;</td> 
   <td>&nbsp;</td> 
   <td>&nbsp;</td> 
  </tr>
  </m:if>

</table>
</m:session>
</body>
</html>




