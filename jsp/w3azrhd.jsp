<html>
<!-- ----------------------- W3AZRHD.JSP ------------ -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<m:exec expr='S EEFROM="W3AZRHD" D ^%W1ARG,^W3CSS K ^[$$^W3MAIN]TMPLAST(+$G(JB))' /> 
<%@ include file="w1jbarg.jsp" %>

<script>

<%@ include file="w1procg.jsp" %>
<%@ include file="w3procbo.jsp" %>

function Back()
{
 var a=false
 var upd=getCookie("upd"+GetJB())
 if ( upd == '1' ) a=true
 BackBO(a)
}

var FUNC=0
var CODE=1
var NAME=2
var DLVPAY=4 
var SHOW=4
var CHN=5

function GetTblAzr()
{
  return parent.azr.GetTblAzr()
}

function azrdocid(ID)
{  return parent.azr.document.getElementById(ID) }

function Snifim(code)
{
 var snifim="" 
 var prm="w3azrhd.Snifim;"
 var mrklst=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) N NMAP,A S NMAP=+$$GETP^%W1PRM("NIR") S A=$$MRKLST^W4PLGN(NMAP) S:A="" A="<PUSTO>" W A' varName='PRM' varValue='prm' />
 mrklst=Trim(mrklst)
 var qnsn=LenDelim(mrklst,",")
 //alert("mrklst="+mrklst+"  qnsn="+qnsn)
 var mrk,j
 for ( j=1 ; j < ( +qnsn+1 ) ; j++ )
 {
  mrk=ParseTxt(mrklst,",",j,j)
  vl=GetVl("snif"+code+"_"+mrk,parent.azr)
  if ( vl == '1' )
  {
   snifim=snifim+mrk+","
  } 
 }

 //alert("Snifim0.snifim="+snifim)
 snifim=snifim.substr(0,snifim.length-1)
 //alert("Snifim.snifim="+snifim)
 return snifim 
}

function AskSave(ShowAzr)
{
 var tb=GetTblAzr()
 if (tb == null || tb == undefined) return ;

 var rowcng;
 var code,nm,mh,desc,show,gr;
 var chn=0

 for ( var i=1; i<tb.rows.length ; i++)
  {
   code=parent.azr.GetCdI(i)
   if (code < 0 ) continue;
   rowcng=parent.azr.document.getElementById("chn"+code);
   if (rowcng===null || rowcng === undefined) continue;
   if (rowcng.checked) { chn=1; break;}
  }

  // if (chn == 0 ) return;
  var sv=confirm(Txt4Msg("SAVECHANGES"))
  if (sv) {Save(ShowAzr)}
}


function Save(ShowAzr)
{
 SaveScrollY(parent.azr)

 var tb=GetTblAzr()
 if ( tb == null || tb == undefined ) return ;

 var rowcng;
 var code,nm,show,dlvp,dlvpay,chn,prm;
 var nme,showe,gre,chne,i;
 var VL;
 var oldcity=GetOldCity()
 var olddo=GetOldDO()

 if ( +oldcity<1  ) oldcity=1
 for ( i=1; i<tb.rows.length ; i++)
  {
   code=parent.azr.GetCdI(i)
   //alert("code="+code)
   if (code<0) continue; 

   rowcng=azrdocid("chn"+code);

   if (rowcng !== null && rowcng !== undefined )
    {
     if (rowcng.checked)
     { 
       nme=azrdocid("name"+code)
       if (nme==null || nme == undefined ) continue;
       nm=nme.value
       if (nm.length==0 ) continue;

       dlvp=azrdocid("dlvp"+code)
       if (dlvp===null || dlvp===undefined) continue;
       dlvpay=dlvp.value

       dlvtmel=azrdocid("dlvtm"+code)
       if (dlvtmel===null || dlvtmel===undefined) continue;
       dlvtm=dlvtmel.value

       dlvcncel=azrdocid("dlvcnc"+code)
       if (dlvcncel===null || dlvcncel===undefined) continue;
       dlvcnc=dlvcncel.value

       mhminel=azrdocid("mhmin"+code)
       if (mhminel===null || mhminel===undefined) continue;
       mhmin=mhminel.value

       showe=azrdocid("show"+code)
       if (showe===null || showe===undefined) continue;
       if (showe.checked) show="1";
       else if (showe.disabled) show="-";
       else show="0";
       //console.log("oldcity="+oldcity)
       prm=oldcity+";"+code+";"+ClWeb(nm)+";"+dlvpay+";"+dlvtm+";"+dlvcnc+";"+mhmin+";"+show

       <m:if expr='$$POLYGON^W4PRM'>
       prm=prm+";"+Snifim(code)
       </m:if>

       //alert("prm="+prm);
       a=<m:serverExec expr='S SEFROM="W3AZRHD" W $$SAVE^W3AZRIDK(PRM)' varName='PRM' varValue='prm' /> 
     } //--  checked
    } // -- !== null
  } //-- for

 var aa=""
 var dflt=GetVl("dflt",parent.azr)
 prm=dflt+"~"+oldcity+"~"+olddo
 //alert("SaveEnd : prm="+prm)
 a=<m:serverExec expr='S SEFROM="W3AZRHD" D SAVEND^W3AZRIDK(PRM) W 1' varName='PRM' varValue='prm' /> 

 ShowTable(oldcity)

 setCookie("upd"+GetJB(),"",0)

 MsgA("SAVED")
}

function GetCity()
{
 var vl=GetVl("cityid")
 //alert("GetCity="+vl)
 return vl
}

function GetDO()
{
 var prnt=parent.azr
 if ( prnt == null || prnt == undefined ) { return '0' }
 var district=prnt.document.getElementById("districtonly")
 if ( district == null || district == undefined ) { return '0' }
 if ( district.checked )
 {
   return '1'
 }
 else { return '0' ; }
  
}

function GetOldCity()
{
 var prm=""
 var a=<m:serverExec expr='W +$$GET^%W1PRM("NIR")' varName="PRM" varValue="prm" />
 if ( a.indexOf("UNDEF") > -1 ) { a=GetCity() }
 return a
}

function GetOldDO()
{
 var prm=""
 var a=<m:serverExec expr='W +$$GET^%W1PRM("DO")' varName="PRM" varValue="prm" />
 if ( a.indexOf("UNDEF") > -1 ) { a=GetDO() }
 return a
}

function ClickDO()
{
 var prm=""
 var donly=GetDO()
 var a=<m:serverExec expr='D PUT^%W1PRM("DO",DO) W 1' varName="DO" varValue="donly" />
}

function ShowTable(city)
{
 parent.azr.location.replace("w3azridk.jsp?JB="+GetJB()+"&MSD=<m:out expr='$G(%ARG("MSD"))' />&NIR="+city)
}

function ChangeCity()
{
 AskSave(0)
 ShowCity()
}

function ShowCity()
{ 
 var city=GetCity()
 var prm=city+";"+GetDO()
 //alert ("prm="+prm)
 var a=<m:serverExec expr='D PUTPRM^W3AZRIDK(PRM) W 1' varName='PRM' varValue='prm' />
 ShowTable(city)
}

function OnLoad()
{
 ShowCity()
}
</script>
</head>
<body onLoad="OnLoad()" >
<table dir="<m:out expr='$$^%W1DIR' />" border="0" width="98%" style="background-color:<m:out expr='$$BGHD^W3CSS($$COLOR^W3CSS)' />;color:<m:out expr='$$FRHD^W3CSS($$COLOR^W3CSS)' />;position:absolute;top:2pt">
<tr>

<m:if expr='+$$POLYGON^W4PRM=0'>
<td width="25%"><b><m:out expr='$$^%W1DICT("CITY")' />&nbsp;</b><m:exec expr='D SELCITY^W3AZRIDK' /></td>
</m:if>

<m:if expr='+$$POLYGON^W4PRM'>
<td width="25%"><b><m:out expr='$$^%W1DICT("MAP")' />&nbsp;</b><m:exec expr='D SELMAP^W3AZRIDK' /></td>
</m:if>

<td width="50%" style="font-size:<m:out expr='$$^W3FSZ(16)' />;text-align:center" >
 <m:exec expr='S EEFROM="W3AZRHD" W $$H2U^%L1FRM($$^W3MSDG(+MSD))_" - "_$$^%W1DICT("DISTRICTS")' />
</td>
<td width="12%"></td>
<td><img src="w3save.jpg" name="save" id="saveid" style="cursor:pointer" alt="<m:out expr='$$^%W1DICT("SAVE")' />" onClick="Save(true)" /></td>
<td>&nbsp;</td>
<td><img src="w3close.jpg" name="back" id="backid" style="cursor:pointer" alt="<m:out expr='$$^%W1DICT("BACK")' />" onClick="Back()" /></td>

</tr></table>
</m:session>
</body>
</html>




