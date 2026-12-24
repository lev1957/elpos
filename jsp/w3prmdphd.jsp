<html>
<!-- ----------------------- W3PRMDPHD.JSP ------------ -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr="D ^%W1ARG,^W3CSS K ^[$$^W3MAIN]TMPLAST(+$G(JB))" /> 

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

function WasChange()
{
 setCookie("CHNPRN"+GetJB(),"1",1)
}

function AskSave()
{
 var waschn=getCookie("CHNPRN"+GetJB())
 setCookie("CHNPRN"+GetJB(),"0",0)
 //alert("waschn="+waschn)
 if ( +waschn == 1 )
 {
  sv=confirm(Txt4Msg("SAVECHANGES"))
  if (sv) {Save(0)}
 }
}
 
function SaveAndBack()
{
 Save(0)
 Back()
}

function Save(Ask)
{
 if (typeof Ask == 'undefined' ) Ask=1
 if (+Ask !==0) 
 { var sv=confirm(Txt4Msg("SAVECHANGES")) ;
   if (!sv) return; 
 } 

 var prm="w3prmdphd.Save;"+GetVl("grkvp")+";"+GetVl("grmdp")
 //alert("prm="+prm)
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D SAVEND^W3PRMDP(PRM) W 1' varName='PRM' varValue='prm' /> 
 MsgA("DONE")
 
 setCookie("CHNPRN"+GetJB(),"0",0)
 
 var href=parent.par.location.href
 //alert("href="+href)
 parent.par.location.replace(href)
}

function ShowKvp(VL)
{
  //alert(1)
  AskSave(false)
  ShowGrMdp(VL)
  parent.par.location.replace("w3prmdpidk.jsp?JB=<m:out expr='+$G(%ARG("JB"))' />&CDKV="+VL) 
}

function GetSrcId()
{
 return document.getElementById("srcid")
}

function Search(VL)
{
  VL=VL+""
  //alert("VL1="+VL+" LEN="+VL.length)
  VL=U2L(VL)
  //alert("VL2="+VL)
  var kv=""
  if ( Trim(VL) == "" ) { kv=GetVl("grkvp") }
  var to="w3prmdpidk.jsp?JB=<m:out expr='+$G(%ARG("JB"))' />&SRCH="+VL+"&CDKV="+kv
  //alert("to="+to)
  parent.par.location.replace(to) 
}

function ShowGrMdp(gr)
{
 var prm="w3prmdphd.ShowGrMdp;"+gr
 var grmdp=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) S A=$$GRPRINT^W3PRMDP(PRM) S:A="" A="<PUSTO>" W A' varName='PRM' varValue='prm' />
 grmdp=Trim(grmdp)
 if ( grmdp == "<PUSTO>" ) grmdp=""
 GetId("grmdp").value=grmdp
}

function HdRefresh()
{
  var hrf=self.location.href
  hrf=HrefWithoutPrmS(hrf,"&CDKV") 
  hrf=hrf+"&CDKV="+GetVl("grkvp")
  self.location.replace(hrf) 
}

function OnLoad()
{
 ShowGrMdp(GetVl("grkvp"))
}
</script>
</head>

<body style="<m:out expr='$$BGHDORD^W3CSS($$COLOR^W3CSS)' />" onLoad="OnLoad()" >

<table dir="<m:out expr='$$^%W1DIR' />" border="0" width="98%" style="background-color:<m:out expr='$$BGHD^W3CSS($$COLOR^W3CSS)' />;color:<m:out expr='$$FRHD^W3CSS($$COLOR^W3CSS)' />">
<tr>
 <td style="font-size:<m:out expr='$$^W3FSZ(14)' />;text-align:center" >
  <m:exec expr='W $$H2U^%L1FRM($$^W3MSDG(+$$GET^%W1PRM("MSD")))_" - "_$$^%W1DICT($$OPTNAME^W3PRMDP)' />
 </td>

<m:if expr='$$GRMDP^W3PRMDP' >
 <td width="3%" >&nbsp;</td>
 <td><img src="w3save.jpg" style="cursor:pointer" name="save" id="saveid" alt="Save" onMouseUp="Save(0)" /></td>

 <m:if expr='$$^W4TABLET=2'>
  <td width="3%">&nbsp;</td>
 </m:if>

 <td><img src="w3close.jpg" style="cursor:pointer" name="back" id="backid" alt="Close" onMouseUp="Back()" /></td>
</m:if>


<m:if expr='$$GRMDP^W3PRMDP=0' >
 </tr></table>
 <table dir="<m:out expr='$$^%W1DIR' />" border="0" width="98%" style="background-color:<m:out expr='$$BGHD^W3CSS($$COLOR^W3CSS)' />;color:<m:out expr='$$FRHD^W3CSS($$COLOR^W3CSS)' />">
 <tr>
 <td >
  <m:out expr='$$^%W1DICT("GROUP")' />&nbsp;
  <m:exec expr='D GROUP^W3PRMDP' />
  &nbsp;
 </td> 

 <td colspan="2">
  <m:out expr='$$^%W1DICT("GROUPPRINTERDEFINITIONS")' />
  &nbsp;
  <input type="text" dir="LTR" size="14" id="grmdp" onChange="WasChange()" />
 </td> 

 <m:if expr='$$^W4TABLET=2'> 
  </tr><tr>
 </m:if>

 <td><input type="text" id="srcid" name="SRCH" size="16" onFocus="Select('srcid')" onKeyPress="KeyPress(this.value,event)"  />
 <input type="button" name="submhip" id="submhip" style="<m:out expr='$$FONTFM^W3CSS' />;color:green" value="<m:out expr='$$^%W1DICT("SEARCH")' />" onClick="ClickSrch()" /></td>

 <td width="3%" >&nbsp;</td>
 <td>
  <m:if expr='$$^W4TABLET=2'> 
  <m:out expr='$$NBSP^%L1FRM(61)' />
  </m:if>
  <img src="w3save.jpg" style="cursor:pointer" name="save" id="saveid" alt="Save" onMouseUp="Save(0)" />
   &nbsp;&nbsp;&nbsp;&nbsp;
  <img src="w3close.jpg" style="cursor:pointer" name="back" id="backid" alt="Close" onMouseUp="Back()" />
 </td>
</m:if>

</tr></table>
</m:session>
</body>
</html>










