<html>
<!-- ----------------------- w4tatsughd.jsp ------------ -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<m:exec expr='S EEFROM="W3AZRHD" D ^%W1ARG,^W3CSS K ^[$$^W3MAIN]TMPLAST(+$G(JB)),^[$$^W3MAIN]TMPDEL(+$G(JB))' /> 
<%@ include file="w1jbarg.jsp" %>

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
var DLVPAY=4 
var SHOW=4
var CHN=5

function GetTbl()
{
  return parent.bd.GetTbl()
}

function bddocid(ID)
{  return parent.bd.document.getElementById(ID) }

function AskSave(Show)
{
 var tb=GetTbl()
 if (tb == null || tb == undefined) return ;

 var rowcng;
 var code,nm,mh,desc,show,gr;
 var chn=0

 for ( var i=1; i<tb.rows.length ; i++)
  {
   code=parent.bd.GetCdI(i)
   if (code < 0 ) continue;
   rowcng=bddocid("chn"+code);
   if (rowcng===null || rowcng === undefined) continue;
   if (rowcng.checked) { chn=1; break;}
  }

  if (chn == 0 ) return;
  var sv=confirm(Txt4Msg("SAVECHANGES"))
  if (sv) {Save(Show)}
}


function Save(Show)
{
 SaveScrollY(parent.bd)

 var tb=GetTbl()
 if ( tb == null || tb == undefined ) return ;

 var rowcng;
 var code,nm,show,dlvp,dlvpay,chn,prm;
 var nme,showe,gre,chne,i;
 var VL;
 var oldgr=GetOldGr()
 //alert("oldgr="+oldgr)

 prm="w4tatsug.Save;"+oldgr
 a=<m:serverExec expr='N GLTSUG,GR S GR=$$^W4PRMSRV(PRM) D GLTSUG^W4TATSUG K:$L(GR) @GLTSUG W 1' varName='PRM' varValue='prm' /> 

 for ( i=1; i<tb.rows.length ; i++)
  {
   code=parent.bd.GetCdI(i)
   //alert("code="+code)
   if (code<0) continue; 

   rowcng=bddocid("chn"+code);

   if (rowcng !== null && rowcng !== undefined )
    {
       nme=bddocid("name"+code)
       if (nme==null || nme == undefined ) continue;
       nm=nme.value
       if (nm.length==0 ) continue;

       prm=oldgr+";"+code+";"+ClWeb(nm)

       //alert("prm="+prm);
       a=<m:serverExec expr='W $$SAVE^W4TATSUG(PRM)' varName='PRM' varValue='prm' /> 
    } // -- !== null
  } //-- for

 var aa=""
 prm=oldgr
 //alert("Save: prm="+prm)
 a=<m:serverExec expr='D SAVEND^W4TATSUG(PRM) W 1' varName='PRM' varValue='prm' /> 

 ShowTable(oldgr)

 MsgA("SAVED")
}

function GetGr()
{
 var vl=GetVl("grid")
 //alert("GetGr="+vl)
 return vl
}

function GetOldGr()
{
 var prm=""
 var a=<m:serverExec expr='W +$$GETP^%W1PRM("GROLD")' varName="PRM" varValue="prm" />
 if ( a == 0 ) { a=GetGr() }
 return a
}

function ShowTable(gr)
{
 parent.bd.location.replace("w4tatsugidk.jsp?JB="+GetJB()+"&GR="+gr)
}

function ChangeGr()
{
 AskSave(0)
 var prm=GetGr()
 ShowGr()
}

function ShowGr()
{ 
 var gr=GetGr()
 var prm=gr
 //alert ("prm="+prm)
 var a=<m:serverExec expr='D PUTPRM^W4TATSUG(PRM) W 1' varName='PRM' varValue='prm' />
 ShowTable(gr)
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

function OnLoad()
{
 ShowGr()
}
</script>
</head>

<body onLoad="OnLoad()" >
<table dir="<m:out expr='$$^%W1DIR' />" border="0" width="98%" style="background-color:<m:out expr='$$BGHD^W3CSS($$COLOR^W3CSS)' />;color:<m:out expr='$$FRHD^W3CSS($$COLOR^W3CSS)' />;position:absolute;top:2pt">
<tr>

<td width="30%"><m:exec expr='D SELGR^W4TATSUG' /></td>

<td width="45%" style="font-size:<m:out expr='$$^W3FSZ(16)' />;text-align:center" >
 <m:exec expr='W $$H2U^%L1FRM($$^W3MSDG(+$$GETP^%W1PRM("MSD")))_" - "_$$^%W1DICT("SUBGROUPS")' />
</td>
<td width="12%"></td>
<td><img src="w3save.jpg" name="save" id="saveid" style="cursor:pointer" alt="<m:out expr='$$^%W1DICT("SAVE")' />" onClick="Save(true)" /></td>

<m:if expr='$$^W4TABLET=2'>
 <td width="3%">&nbsp;</td>
</m:if>

<td><img src="w3close.jpg" name="back" id="backid" style="cursor:pointer" alt="<m:out expr='$$^%W1DICT("BACK")' />" onClick="Back()" /></td>

</tr></table>
</m:session>
</body>
</html>




