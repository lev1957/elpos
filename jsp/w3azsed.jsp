
<html>
<title>Create & update "district-streets" table</title>
<!-- ---------------- w3azsed.jsp -------------- -->
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='D ^%W1ARG' />
<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("W3ORD")' />
</m:if>
<m:exec expr='D ^W3CSS' />
<m:exec expr='D INIT^W3AZSIDK' />
<head>
<script>

<%@ include file="w1procg.jsp" %>
<%@ include file="w1tbl.jsp" %>
<%@ include file="w3procbo.jsp" %>
var shmv=0

function GetIfrStr()
{
 return document.getElementById("idstr")
}

function GetIfrAzs()
{
 return document.getElementById("idazs")
}

function GetStrIfr()
{
 var a=self.str
 return a
}

function GetAzsIfr()
{
 return self.azs
}

function GetTblStr()
{ 
 var ifr=GetStrIfr()
 if (ifr==null || ifr==undefined) return null;
 var a=ifr.document.getElementById("TblStr")
 //alert("GetTblStr.a="+a.id)
 return a
} 

function GetTblAzs()
{ 
 var ifr=GetAzsIfr()
 if (ifr==null || ifr==undefined) return null;
 return ifr.document.getElementById("TblAzs")
} 


function GetCity()
{
 return document.getElementById("cityid")
}

function GetCityVl()
{
 var a=GetCity()
 if (a==null || a== undefined) return ""
 return a.options[a.selectedIndex].value
}

function NewCityDistrict()
{
 var ifrazs=GetAzsIfr()
 if (ifrazs==null || ifrazs==undefined) return;

 var a=ifrazs.document.getElementById("azor")

 if (a==null || a== undefined) return
 a.selectedIndex=0
}

function GetAzor()
{
 var ifrazs=GetAzsIfr()
 //alert("GetAzor:ifrazs="+ifrazs)
 
 if (ifrazs==null || ifrazs==undefined) return ""

 var a=ifrazs.document.getElementById("azor")
 //alert("GetAzor: a="+a)
 if (a==null || a== undefined) return ""

 //alert("GetAzor: si="+a.selectedIndex)
 if (a.selectedIndex<0) return ""
 //alert("GetAzor: vl="+a.options[a.selectedIndex].value)
 return a.options[a.selectedIndex].value
}

function ShowAzs(jb,prm)
{
 if (typeof prm=='undefined' ) prm='';
  //alert("ShowAzs")
  var to="w3azsidk.jsp?JB="+jb+"&CITY="+GetCityVl()+"&AZOR="+GetAzor()+"&SHMV="+GetShmv()+prm
  var ifrazs=GetIfrAzs()
  if (ifrazs !== null && ifrazs !== undefined )
   { ifrazs.src=to ;
     //alert("ShowAzs:to="+to) 
   }
}

function ShowStr(jb,prm)
{
 if (typeof prm=='undefined' ) prm='';
  //alert("ShowStr")
  var to="w3azsstr.jsp?JB="+jb+"&SHMV="+GetShmv()+"&CITY="+GetCityVl()+"&AZOR="+GetAzor()+prm
  var ifrstr=GetIfrStr()
  //alert("ifrstr="+ifrstr+"  to"+to)
  if (ifrstr !== null && ifrstr !== undefined )
   { ifrstr.src=to ;
     //alert("ShowStr:to="+to)
   }
}

function AzorChange(jb,sv)
{
 if ( typeof sv == 'undefined' ) { sv=1 }
 if ( sv == 1 )
  { SaveAzor(jb,0) }

 var prm=GetCityVl()+";"+GetAzor()
 //alert("AzorChange: prm="+prm)
 var a=<m:serverExec expr='D NEWAZOR^W3AZSIDK(PRM) W 1' varName='PRM' varValue='prm' />

 ShowStr(jb,"&SHOW=0")
 ShowAzs(jb)
 //ShowStr(jb)
}

function SaveAzor(jb,show)
{
 if ( typeof show == 'undefined' ) { show = 1 }
 var prm=""
 if (AskSave(1))
  {
    SaveAzs()
  }
 if (show)
 {
  ShowAzs(jb)
  //ShowStr(jb)
 }
}

function OldPrm(href)
{
 var oldazor=ParseTxt(ParseTxt(href,"AZOR=",2,2),"&",1,1)
 var oldcity=ParseTxt(ParseTxt(href,"CITY=",2,2),"&",1,1)
 return oldcity+";"+oldazor
}

function AskSave(Z)
{
 if (typeof Z == 'undefined' ) Z=true
 if (!Z) return
 return confirm(Txt4Msg("SAVE"))
}

function SaveAzs(prmsg)
{
   var prm="SaveAzs"
   var oldazor=<m:serverExec expr='N A S A=$$GET^%W1PRM("AZOR") S:A=""!(A["UNDEF") A="<PUSTO>" W A' varName='PRM' varValue='prm' />
   if ( oldazor == '<PUSTO>' ) oldazor=" "
   var oldcity=<m:serverExec expr='N A S A=$$GET^%W1PRM("CITY") S:A=""!(A["UNDEF") A="<PUSTO>" W A' varName='PRM' varValue='prm' />
   if ( oldcity == '<PUSTO>' ) oldcity=" "
   //alert("oldcity="+oldcity+"  oldazor="+oldazor)
   Save(oldcity,oldazor)
   if (prmsg) { MsgA("SAVED") }
}

function Save(city,az)
{
 var prm=city+";"+az
 //alert("prm="+prm)
 var a=<m:serverExec expr='D SAVE^W3AZSIDK(PRM) W 1' varName="PRM" varValue="prm" />
 return a
}

function Back()
{
 BackBO()
}

function NewView(jb)
{ //790 
 //alert("NewView")
 NewCityDistrict()
 ShowStr(jb,"&SHOW=0")
 ShowAzs(jb,"")
 //ShowStr(jb,"")
}

function OnUnload()
{
 var prm=""
 var a=<m:serverExec expr='D KILLGL^W3AZSIDK(PRM) W 1' varName='PRM' varValue='prm' />
}

function OnLoad()
{
 ShowAzs(GetJB())
 //AzorChange(<m:out expr='+$G(JB)' />,0)
}

</script>

</head>


<body onUnload='OnUnload()' onLoad='OnLoad()' >
<div align="center" >
<table width="100%" border="0" dir="<m:out expr='$$^%W1DIR' />" >
 <tr>
  <td style="text-align:center;<m:out expr='$$FONTFM^W3CSS' />;font-size:<m:out expr='$$^W3FSZ(16)' />; background-color:<m:out expr='$$BGHD^W3CSS($$COLOR^W3CSS)' />;color:<m:out expr='$$FRHD^W3CSS($$COLOR^W3CSS)' />" >
   <m:out expr='$$H2U^%L1FRM($$^W3MSDG(+MSD))_" - "_$$^%W1DICT("DISTRICTSTREETSTABLE")' />
  </td>
 </tr> 
</table>

<table width="100%" border="0" dir="<m:out expr='$$^%W1DIR' />" >
 <tr>
  <td width="17%" style="text-align:<m:out expr='$S($$^%W1DIR="LTR":"left",1:"right")' />" >
   <b><m:out expr='$$^%W1DICT("CITY")' />&nbsp;</b>
   <m:exec expr='D SELCITY^W3AZSIDK' />
  </td>
 </tr> 
</table>

<table align="center" width="100%" height="85%" border="1" dir="<m:out expr='$$^%W1DIR' />" >
 <tr height="100%">
  <td width="40%"><iframe width="100%" height="100%" src="w3azsidk.jsp?JB=<m:out expr='+$G(JB)' />&CITY=<m:out expr='$$FIRSTNIR^W3AZSIDK' />&AZOR=<m:out expr='$$FIRSTAZOR^W3AZSIDK' />&SHOW=0" name="azs" id="idazs" ></iframe></td>
  <td width="9%"><iframe width="100%" height="100%" src="w3azsmv.jsp?JB=<m:out expr='+$G(JB)' />" name="mv" id="idmv" ></iframe></td>
  <td width="51%"><iframe width="100%" height="100%" src="w3azsstr.jsp?JB=<m:out expr='+$G(JB)' />&CITY=<m:out expr='$$FIRSTNIR^W3AZSIDK' />&AZOR=<m:out expr='$$FIRSTAZOR^W3AZSIDK'/>" name="str" id="idstr" ></iframe></td>
 </tr>
</table>

</m:session>
</body>
</html>




