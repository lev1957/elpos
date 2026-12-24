<html>
<!-- ----------------------- W3PRTHD.JSP ------------ -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr="D ^%W1ARG,^W3CSS" /> 
<m:if expr='$G(%ARG("MSD"))' >
<m:exec expr='D PUT^%W1PRM("MSD",%ARG("MSD")) M @$$^W4GL("PAR1")=@$$^W4GL("PAR")' /> 
</m:if>

<style>
 img { 
       width:<m:out expr='$$^W4KF(25)'/>px;
       height:<m:out expr='$$^W4KF(25)'/>px;
    }
</style>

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
 var to="w3prtidk.jsp?JB=<m:out expr='$G(%ARG("JB"))' />"
 to=to+"&MSD=<m:out expr='$G(%ARG("MSD"))' />"
 to=to+"&NOPICTURES=<m:out expr='$G(%ARG("NOPICTURES"))' />"
 to=to+"&CSR=<m:out expr='$G(%ARG("CSR"))' />"
 return to
}

function GroupSort(el)
{
 var vl
 if ( el.checked ) vl='1'
 else vl='0'
  
 //ChangeSort()
 AskSave(false)

 var hrf=HrefWithoutFirst(self)
 hrf=HrefWithoutPrmS(hrf,"&ABCKV")
 hrf=hrf+"&ABCKV="+vl
 //alert("hrf="+hrf)

 self.location.replace(hrf)

}

function ClickSearch()
{
 AskSave(false)
 var vl=GetId("srcid").value
 if ( !isNaN(vl) )
 {
  GetId("srcid").value=ClearScanCode(vl)
 }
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
  //alert("VL1="+VL+" LEN="+VL.length)
  //if (VL.length===0) return;
  VL=U2L(VL)
  //alert("VL2="+VL)
  var kv=""
  if (Clear(VL) == "" ) kv=GetCDKV()
  
  var prm="w3prthd.Search;"+VL
  var cdkvn=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) N A S A=$$SUG^W4P(PRM) S:A="" A="<PUSTO>" W A' varName='PRM' varValue='prm' />
  cdkvn=Trim(cdkvn)
  //alert("cdkvn="+cdkvn)
  if ( isNaN(cdkvn) || cdkvn == "" ) cdkvn=GetCDKV()

  var hrfhd=self.location.href
  hrfhd=HrefWithoutPrmS(hrfhd,"&CDKV")
  hrfhd=HrefWithoutPrmS(hrfhd,"&SRCH")

  hrfhd=hrfhd+"&CDKV="+cdkvn+"&SRCH="+VL
  self.location.replace(hrfhd)
}

function ShowPrt(VL)
{
  //AskSave(false)
  ShowGrMdp(VL)
  var to=HrefIdk()+"&CDKV="+VL+"&SORT="+GetVl("sort")+"&ABCKV="+GetVl("abcgrsort")
  to=to+"&SRCH="+GetVl("srcid")
  to=to+"&LMAM="+GetVl("lmam")
  //alert("w3prthd.ShowPrt.to="+to)
  parent.prt.location.replace(to)
}

function PrintPrt()
{
  var i,Id,divtr,btnlnk
  var t=GetId("TblPrt",parent.prt)
 
  for ( i=0 ; i < t.rows.length ; i++ )
  {
    Id=t.rows[i].id
    Id=Id.substr(2)
    divtr=GetId("divtree"+Id,parent.prt)
    btnlnk=GetId("btnlnk"+Id,parent.prt)

    if ( divtr !== null && divtr !== undefined ) divtr.style.display="none"
    if ( btnlnk !== null && btnlnk !== undefined ) btnlnk.style.visibility="hidden"

    t.rows[i].cells[0].style.display="none"
    t.rows[i].cells[5].style.display="none"
    t.rows[i].cells[9].style.display="none"
  }

  ChangeFontSize(-1,parent.prt)
  parent.prt.print()
  MsgIfr(parent.prt,"ifrmdg","PRINTED")
  Sleep(5)
  parent.prt.location.reload()
}

function ShowMenu()
{
  //AskSave(false)
  var hrf=parent.location.href
  hrf=HrefWithoutPrmS(hrf,"&CDKV")
  hrf=hrf+"&CDKV="+GetCDKV()
  PutHrf("HRFBACK-S",hrf)

  var to="w3prtpc.jsp?JB="+GetJB() //+"&MSD=<m:out expr='$$GETP^%W1PRM("MSD")' />&NOPICTURES=<m:out expr='$G(%ARG("NOPICTURES"))' />"
  to=to+"&CDKV="+GetCDKV()
  to=to+"&MSD=<m:out expr='$G(%ARG("MSD"))' />"
  to=to+"&NOPICTURES=<m:out expr='$G(%ARG("NOPICTURES"))' />"
  to=to+"&CSR=<m:out expr='$G(%ARG("CSR"))' />"

  parent.location.replace(to)
}

function ChangeSort()
{
 AskSave(false)

 ShowPrt(GetCDKV())
}

function ChangeGroup(el)
{
 GetId('srcid').value=""
 AskSave(false)
 //ShowPrt(el.value)
 var hrf=HrefWithoutFirst(self)
 hrf=HrefWithoutPrmS(hrf,"&CDKV") 
 hrf=HrefWithoutPrmS(hrf,"&SORT") 
 var cdkv=GetCDKV()
 hrf=hrf+"&CDKV="+cdkv
 hrf=hrf+"&SORT="+GetVl("sort")
 //setCookie("NOSHOWPRT"+GetJB(),"1",1)
 //alert("HRF="+hrf)
 //ShowPrt(cdkv)
 //Sleep(.5)
 self.location.replace(hrf)
}

function OpenItemsOrderTable(gr)
{
 var hrf=HrefWithoutFirst(parent)
 hrf=HrefWithoutPrmS(hrf,"&CDKV")
 hrf=hrf+"&CDKV="+gr
 PutHrf("HRFB-S",hrf)
 var to="w3prsded.jsp?JB="+GetJB()+"&CDKV="+gr
 parent.location.replace(to)
}

function Back()
{
  AskSave(false)

  <m:if expr='+$$GETP^%W1PRM("ELPOS")=0'>
   BackHref("HRFB",parent)
   return
  </m:if>

  <m:if expr='$$TELEPHONE^W4PRM' >
   parent.location.replace("w3stam.jsp?JB="+GetJB())
   return
  </m:if> 

  if ( BackHref("HRFB2M",parent) ) return ;

  var to="w4mitems.jsp?JB="+GetJB()
  parent.location.replace(to)
}

function SavePrt()
{
  SaveScrollY(parent.prt);
  Save(true)
  //BackBO(false)
}

var FUNC=0
var CODE=1
var NAME=2
var MH=3
var DESC=4
var GROUP=6
var SHOW=7 


function AskSave(ShowGr)
{
 var tb=parent.prt.GetTblPrt()
 var rowcng;
 var code,nm,mh,desc,show,gr;
 var chn=getCookie("CHNPRT"+GetJB())
 //alert("chn="+chn)
 if ( chn == null || chn == undefined ) chn=0
 setCookie("CHNPRT"+GetJB(),"",0)
 if ( isNaN(chn) ) chn=0
 chn=+chn

 for ( var i=1; i<tb.rows.length ; i++)
  {
   code=parent.prt.GetCdI(i)
   if (code <0 ) continue;
   rowcng=parent.prt.document.getElementById("chn"+code);
   if (rowcng===null || rowcng === undefined) continue;
   if (rowcng.checked) { chn=1; break;}
  }
  if (chn == 0 ) return;

  //alert("chn="+chn) 

  var sv=confirm(Txt4Msg("SAVECHANGES"))

  if (sv) {Save(ShowGr)}

  if (!sv)
  { 
   //alert("killcopy")
   var prm='w3prthd.AskSave'
   var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D KILLCOPY^W3PRTIDK W 1' varName='PRM' varValue='prm' />
  }
}
 
function ChkGrMdp()
{
  var gr=GetCDKV()
  var grmdp=GetVl("grmdp")
  var grmdp1=grmdp.substr(0,1)

  if ( isNaN(grmdp1) ) 
  {
    ShowGrMdp(gr)
    return
  }

  if ( !isNaN(grmdp) && grmdp.length>2 ) 
  {
    ShowGrMdp(gr)
    return
  }

  WasChange()
} 

function WasChange()
{
  setCookie("CHNPRT"+GetJB(),"1",1)
}

function Save(ShowGr)
{
 //--- 915
 setCookie("CHNPRT"+GetJB(),"",0)

 var prm="<m:out expr='$G(%ARG("CDKV"))' />;"+GetVl("grmdp")
 //alert("prm="+prm)
 a=<m:serverExec expr='W $$SVGRMDP^W3PRTIDK(PRM)' varName='PRM' varValue='prm' /> 
 
 var tb=parent.prt.document.getElementById("TblPrt")
 var rowcng;
 var code,nm,mh,desc,show,gr,weight;
 var nme,mhe,desce,showe,gre
 //alert("tb="+tb)
 //alert("prtdocid="+prtdocid) 

 var VL,chn,ezm;

 for ( var i=1; i<tb.rows.length ; i++)
  {
   code=parent.prt.GetCdI(i)
   //alert("code="+code)
   if (code<0) continue; 
   rowcng=parent.prt.document.getElementById("chn"+code); //-- 951
   if (rowcng !== null && rowcng !== undefined )
    {
     chn=0
     if (rowcng.checked) chn=1
     if ( chn == 1 )
     { 
       nm=GetVl("name"+code, parent.prt)
       var nmeng=GetVl("engname"+code, parent.prt)
       if ( nm == "" && nmeng == "" ) continue

       mh=GetVl("mh"+code,parent.prt)
       if ( GetVl("lmam") == '1' )
       {
         mh=mh*0.01*<m:out expr='100+$$MAM^W4PRM' /> 
       }
       desc=GetVl("desc"+code,parent.prt)
       desceng=GetVl("desceng"+code,parent.prt)
       if ( desceng !== "" )
       {
         desc=desceng + " == " + ClWeb(desc)
       }
     
       itclr=""
       itclre=parent.prt.document.getElementById("itclr"+code)
       if (itclre !==null && itclre !==undefined)
       {
        itclr=itclre.style.backgroundColor+"-"+itclre.style.color 
       }
     
       showe=parent.prt.document.getElementById("show"+code)
       if (showe===null || showe===undefined) continue;
       if (showe.checked) show="1";
       else if (showe.disabled) show="-";
       else if (!showe.checked) show="0";

       gr=GetVl("gr"+code,parent.prt) 
       subgr=GetVl("subgr"+code,parent.prt) 

       weight=GetVl("weight"+code,parent.prt)

       
       prm=code+"~"+ClWeb(nm)+"^^"+ClWeb(nmeng)+"~"+mh+"~"+desc+"~"+gr+"~"+subgr+"~"+itclr+"~"+weight+"~"+show+"~"+chn+"~"+GetVl("printer"+code,parent.prt)
       ezm=GetVl("ezm"+code,parent.prt)
       prm=prm+"~"+ezm
       //alert("prm="+prm)
       a=<m:serverExec expr='W $$SAVE^W3PRTIDK(PRM)' varName='PRM' varValue='prm' /> 
     } //--  checked
    } // -- !== null
  } //-- for

 if (ShowGr)
 { 
    VL=GetCDKV()
    //alert("VL="+VL)
    //parent.prt.location.replace(HrefIdk()+"&CDKV="+VL) 
    ShowPrt(VL)
 }

 var aa="<m:out expr='$G(%ARG("MSD"))' />"
 a=<m:serverExec expr='D SAVEND^W3PRTIDK(AA) W 1' varName='AA' varValue='aa' /> 


 MsgA("SAVED")
}

function ShowGrMdp(gr)
{
 var prm="w3prmdphd.ShowGrMdp;"+gr
 var grmdp=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) S A=$$GRPRINT^W3PRMDP(PRM) S:A="" A="<PUSTO>" W A' varName='PRM' varValue='prm' />
 grmdp=Trim(grmdp)
 if ( grmdp == "<PUSTO>" ) grmdp=""
 var grmdpel=GetId("grmdp")
 if ( grmdpel !== null && grmdpel !== undefined )
 {
  grmdpel.value=grmdp
 }
}

function OnLoad()
{
 //var a=getCookie("NOSHOWPRT"+GetJB())
 //if ( a !=='1')
 //{
  ShowPrt(GetCDKV())
 //}
 //getCookie("NOSHOWPRT"+GetJB(),"",0)
 //ShowGrMdp(GetCDKV()) 
 GetId("srcid").focus()
}

</script>
</head>

<body onLoad="OnLoad()" >
<table id="hdtbl" dir="<m:out expr='$$^%W1DIR' />" border="0" width="98%" height="99%" style="background-color:<m:out expr='$$BGHD^W3CSS($$COLOR^W3CSS)' />;color:<m:out expr='$$FRHD^W3CSS($$COLOR^W3CSS)' />;position:absolute;top:2pt">
 <tr>
  <td width="17%">
    <m:if expr='$$LMAM^W4PRM'>
     <m:out expr='$$^%W1DICT("MHLMAM")'/>
    <input type="checkbox" id="lmam" onClick="ShowPrt(GetCDKV())" />
    </m:if>
    </td>
  </td>

  <td colspan="2" style="font-size:<m:out expr='$$^W3FSZ(18)' />;text-align:center" >
   <m:exec expr='W $$H2U^%L1FRM($$^W3MSDG(+MSD))_" - "_$$^%W1DICT("MENU")' />
  </td>

  <td>
   &nbsp;
  </td>
  <td colspan="2">
   <img src="w3save.jpg" name="save" id="saveid" alt="<m:out expr='$$^%W1DICT("SAVE")' />" style="cursor:pointer" onClick="SavePrt()" />
   &nbsp;
   <img src="w3print.jpg" name="print" id="printid" alt="<m:out expr='$$^%W1DICT("PRINT")' />" style="cursor:pointer" onClick="PrintPrt()" />
   &nbsp;
   <img src="w4menu.png" name="menu" id="menuid" alt="<m:out expr='$$^%W1DICT("MENU")' />" style="cursor:pointer" onClick="ShowMenu()" />
   &nbsp;
   <img src="w3close.jpg" name="back" id="backid" style="cursor:pointer" alt="<m:out expr='$$^%W1DICT("BACK")' />" onClick="Back()" />
  </td>
 </tr>

 <tr>
  <td>
   <m:out expr='$$^%W1DICT("GROUP")' />&nbsp;&nbsp;&nbsp;
   &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
   <m:out expr='$$^%W1DICT("ABC")' />
   &nbsp;
   <input id="abcgrsort" type="checkbox" onClick="GroupSort(this)"
   <m:if expr='$G(%ARG("ABCKV"))' >
   checked="checked"
   </m:if>
   /><br>
   <m:exec expr='N FIRSTGR,GRSEL S:$G(%ARG("CDKV"))="" FIRSTGR="" S:$G(%ARG("CDKV")) GRSEL=%ARG("CDKV"),GRSEL("CDKV")="" D GROUP^W3PRTIDK K FIRSTGR' />
  </td> 

  <td><input type="text" id="srcid" name="SRCH" size="12"
    value='<m:out expr='$$H2U^%L1FRM($$INVH^%L1FRM($G(%ARG("SRCH"))))' />'
    onFocus="Select('srcid')" onKeyPress="KeyPress(this.value,event)"  />&nbsp;
   <input type="button" name="submhip" id="submhip" style="<m:out expr='$$FONTFM^W3CSS' />;color:green" value="<m:out expr='$$^%W1DICT("SEARCHITEMALLGROUPS")' />" onClick="ClickSearch()" />
  </td>

  <td>
   <m:exec expr='D SELSORT^W3PRTIDK' />
  </td>
  
  <td>
   <m:exec expr='D SIDPRT^W3PRTIDK' />
  </td>

  <td align="center" >
   <m:out expr='$$^%W1DICT("GROUPPRINTERDEFINITIONS")' /><br>
   <input type="text" dir="LTR" size="14" id="grmdp" onChange="ChkGrMdp()" />
  </td>

  </tr>

</table>
</m:session>
</body>
</html>




