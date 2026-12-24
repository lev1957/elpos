<html>
<title>Create & update "items price per houer" table</title>
<!-- ---------------- w3mhpsha.jsp -------------- -->
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='D ^%W1ARG' />
<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("W3MHPSHA")' />
</m:if>
<m:exec expr='D ^W3CSS' />
<m:exec expr='I $G(%ARG("MSD")) D PUT^%W1PRM("MSD",%ARG("MSD"))' />
<m:exec expr='S MSD=$$GET^%W1PRM("MSD")' />
<head>

<script>

<%@ include file="w1procg.jsp" %>
<%@ include file="w3procbo.jsp" %>

var tc=0
function Find(idsrch,idto,gl,frleft,frtop,frwidth,frheight,show)
{
 if ( tc == 1) return ;
 tc=1
 //alert("Find")
 if ( typeof frleft == 'undefined' ) frleft="210px"
 if ( frleft == '' ) frleft="210px"
 if ( typeof frtop == 'undefined' ) frtop="150px"
 if ( frtop == '' ) frtop="150px"
 if ( typeof frwidth == 'undefined' ) frwidth="300px"
 if ( frwidth == '' ) frwidth="300px"
 if ( typeof frheight == 'undefined' ) frheight="340px"
 if ( frheight == '' ) frheight="340px"
 if ( typeof show == 'undefined' ) show='1'

 noIfrHide=0;
 var elv=GetVl(idsrch)
 if ( elv !== '' )
 {
  var a=<m:serverExec expr='W $D(@$$GLMHP^W3MHPSHA@(VL))' varName='VL' varValue='elv' />
  //alert("a="+a)
  if ( +a > 0 ) { ShowPage(elv); return; }
  if ( +a==0 && !(isNaN(elv)) )
  { ShowPage(elv); return; }
 }

 var fr=document.getElementById("ifr")
 var dop=""
 //if ( idto.indexOf("\!") > -1 )
 if ( show == '1' )
 { 
  idto=ParseTxt(idto,"!",1,1)
  dop="&SHOWPAGE=1"
 }

 var to="w4find.jsp?JB="+GetJB()+"&FIND="+ClWeb(U2L(elv))+"&ID="+idto+"&GL="+gl+dop
 //alert("to="+to) 
 fr.src=to

 fr.style.left=frleft
 fr.style.width=frwidth
 fr.style.height=frheight
 fr.style.top=frtop
 fr.style.backgroundColor="white"
 fr.style.visibility="visible"
}

function Hide()
{
 tc=0
 var fr=document.getElementById("ifr")
 //alert( fr.style.visibility)
 //if ( fr.style.visibility !== "visible" ) return
 ifrHide('MUST')
}

function SetChn()
{
 setCookie("CHNMHP"+GetJB(),'1','1')
}

function GetChn()
{
 var a=getCookie("CHNMHP"+GetJB())
 if ( a== null || a== undefined ) a=""
 return a
}

function ClearChn()
{
  setCookie("CHNMHP"+GetJB(),"0",0)
}

function Par2Tmp(mhp)
{
  var prm="w3mhpsha.Par2Tmp;"+mhp ;
  var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D PAR2TMP^W3MHPSHA(PRM) W 1' varName='PRM' varValue='prm' />;
}

function AskSave(stam)
 {
    var chnmhp=GetChn()
    ClearChn()
    var mhp=GetMHP()
    if ( +chnmhp == 1 )
    {
     var sv=confirm(Txt4Msg("SAVECHANGES"))
     if (!sv) 
      {
        Par2Tmp(mhp)
        return;
      }

     Save()
     return
    }

    Par2Tmp(mhp)
 }

function Save()
{
 ClearChn()
 var prm="w3mhpsha.Save;"+GetMHP()+";"+GetVl("dayFROM")+";"+GetVl("dayTO")
 prm=prm+";"+GetVl("hrFROM")+";"+GetVl("hrTO")+";"+ClrVl("mhp1")
 prm=prm+";"+GetVl("REST")+";"+GetVl("DLV")
 //alert("prm="+prm)
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D SAVE^W3MHPSHA(PRM) W 1' varName='PRM' varValue='prm' />
 MsgA("DONE")
}

function DelMhP()
{
 ClearChn()
 var del=confirm(Txt4Msg("AREYOUSURE"))
 if (!del) return

 var mhp=GetMHP()
 var a=<m:serverExec expr='D DEL^W3MHPSHA(MHP) W 1' varName="MHP" varValue="mhp" />
 MsgA("DONE")
 PageReload()
}

function PriceListPrice(codp,vl)
{
 //alert("codp="+codp+" vl="+vl)
 var prm="w3mhpsha.CustomerPrice;"+codp+";"+vl
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D SETMH^W3MHPSHA(PRM) W 1' varName='PRM' varValue='prm' />
 SetChn()
}

function GetSrcId()
{
 return document.getElementById("srcid")
}

function GetKV()
{
 return document.getElementById("grprt").value
}

function GetMHP()
{
 return GetVl("mhp")
}

function PageReload(prm)
{

 if (typeof prm == 'undefined' ) prm=''

 var hrf=HrefWithoutFirst(self)
 hrf=HrefWithoutPrmS(hrf,"&MHP")+prm
 //alert("hrf="+hrf)
 self.location.replace(hrf)
}

function ChangeMhp()
{
 if ( tc ==1 ) return
 AskSave()
 Find('mhp','mhp','PARSHA','700px','120px','400px','400px','1')
} 

function ShowMhP(VL,prm)
{
 if (typeof VL == 'undefined' ) VL=GetMHP();
 if (typeof prm == 'undefined' ) prm=""
  //alert("VL="+VL)
  var ifrmhp=document.getElementById("idmhp")
  ifrmhp.src="w3mhpidk.jsp?JB=<m:out expr='$G(JB)' />&MHP="+VL+"&SHMV="+GetShmv()+prm
}

function ShowPrt(VL,prm,NoClrSrc)
{
  if (typeof NoClrSrc=='undefined' ) NoClrSrc=0
  //alert("KV="+VL+" CDKV="+GetCDKV())
  if (typeof VL == 'undefined' ) VL=GetKV()
  if (typeof prm == 'undefined' ) prm=""
  var ifrprt=document.getElementById("idprt")
  if (!NoClrSrc)
  { ClearSrc() }
  ifrprt.src="w3mhprt.jsp?JB=<m:out expr='$G(JB)' />&KV="+VL+"&MHP="+GetMHP()+"&SHMV="+GetShmv()+"&SRCH="+U2L(GetSRCH())+prm
}

function Search()
{
  var kv=GetKV()
  if ( GetSRCH() !== "" ) kv=""
  ShowPrt(kv,"",1)
}

function Unload()
{
 var prm="w3mhpsha.Unload"
 var a=<m:serverExec expr='K @$$^W4MAIN("TMPPAR") W 1' varName="PRM" varValue="prm" />
}

function ShowPage(vl)
{
 PageReload("&MHP="+vl)
}

function OnLoad()
{
 Par2Tmp('<m:out expr='$G(%ARG("MHP"))' />')
 ShowMhP('<m:out expr='$G(%ARG("MHP"))' />')
 ShowPrt(GetKV())
 <m:if expr='$G(%ARG("MHP"))' >
  setTimeout(function(){GetId("mhp1").focus()},200)
 </m:if>
 <m:if expr='+$G(%ARG("MHP"))=0' >
  setTimeout(function(){GetId("mhp").focus()},200)
 </m:if>
}

</script>
</head>

<body onLoad="OnLoad()" onUnload="Unload()" onMouseDown="Hide()" >

<div align="center" >

<table width="100%" border="0" dir="<m:out expr='$$^%W1DIR' />" >
 <tr>
  <td style="text-align:center;<m:out expr='$$FONTFM^W3CSS' />;font-size:<m:out expr='$$^W3FSZ(16)' />; background-color:<m:out expr='$$BGHD^W3CSS($$COLOR^W3CSS)' />;color:<m:out expr='$$FRHD^W3CSS($$COLOR^W3CSS)' />" >
   <m:out expr='$$H2U^%L1FRM($$^W3MSDG(+MSD))_" - "_$$^%W1DICT("ITEMSPERHOUERSPRICELIST")' />
  </td>
 </tr> 
</table>

<table width="100%" border="0" dir="<m:out expr='$$^%W1DIR' />" >
 <tr>

  <td 
   <m:if expr='$$^W4TABLET=2'> 
    colspan="2"
   </m:if>
    style="text-align:<m:out expr='$S($$^%W1DIR="LTR":"left",1:"right")' />"
  > 
   <m:exec expr='D MHP^W3MHPSHA($G(%ARG("MHP")))' />
  </td>

 <m:if expr='($$^W4TABLET=2)=0'> 
  <td width="10%">&nbsp</td>
</m:if>

 <m:if expr='$$^W4TABLET=2'> 
 </tr><tr>
 </m:if>

  <td width="<m:out expr='$S($$^W4TABLET=2:"45%",1:"27%")' />" >
   <m:out expr='$$^%W1DICT("GROUP")' />&nbsp; 
   <m:exec expr='S EEFROM="W3MHPED" N FIRSTGR S FIRSTGR="KVPRT" D GROUP^W3MHPSHA K FIRSTGR' />
  </td>

 <m:if expr='$$^W4TABLET=2'> 
  <td>
   <input type="text" id="srcid" maxlength="14" size="14" onFocus="this.select()"/>
   <input type="button" id="srcsbm" value="<m:out expr='$$^%W1DICT("SEARCHITEM")' />" onClick="Search()" />
  </td>
  </m:if>
 </tr> 
</table>

<table width="100%" border="0" dir="<m:out expr='$$^%W1DIR' />" >
 <tr>
  <td><m:out expr='$$SELDAY^W3MHPSHA("FROM",$$MEYOM^W3MHPSHA($G(%ARG("MHP"))))' /></td>
  <td><m:out expr='$$SELDAY^W3MHPSHA("TO",$$ADYOM^W3MHPSHA($G(%ARG("MHP"))))' /></td>
  <td><m:out expr='$$SELSHAA^W3MHPSHA("FROM",$$MESHAA^W3MHPSHA($G(%ARG("MHP"))))' /></td>
  <td><m:out expr='$$SELSHAA^W3MHPSHA("TO",$$ADSHAA^W3MHPSHA($G(%ARG("MHP"))))' /></td>
  <td><m:out expr='$$^%W1DICT("RESTAURANT")' />&nbsp;<input type="checkbox" id="REST" <m:out expr='$S($$RANGE^W3MHPSHA($G(%ARG("MHP")),"REST"):" checked=""checked""",1:"")' /> onClick="SetChn()" > </td>
  <td><m:out expr='$$^%W1DICT("DELIVERY")' />&nbsp;<input type="checkbox" id="DLV" <m:out expr='$S($$RANGE^W3MHPSHA($G(%ARG("MHP")),"DLV"):" checked=""checked"" ",1:"")' /> onClick="SetChn()" > </td>
 <m:if expr='($$^W4TABLET=2)=0'> 
  <td>
   <input type="text" id="srcid" maxlength="14" size="14" onFocus="this.select()"/>
   <input type="button" id="srcsbm" value="<m:out expr='$$^%W1DICT("SEARCHITEM")' />" onClick="Search()" />
  </td>
 </m:if>
 </tr>
</table>

<table align="center" width="100%" height="85%" border="0" dir="<m:out expr='$$^%W1DIR' />" >
 <tr>
  <td width="48%"><iframe style="width:100%;height:100%" name="mhp" id="idmhp" ></iframe></td>
  <td width="9%"><iframe style="width:100%;height:100%" src="w3mhpmv.jsp?JB=<m:out expr='+$G(JB)' />&MHP=<m:out expr='$$FIRSTGR^W3MHPSHA' />" name="mv" id="idmv" ></iframe></td>
  <td width="43%"><iframe style="width:100%;height:100%" name="prt" id="idprt" ></iframe></td>
 </tr>
</table>

<iframe name="cwindow" id="ifr" class="ifr"></iframe>
</m:session>
</body>
</html>










