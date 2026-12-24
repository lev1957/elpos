<html>
<!-- ----------------------- W4MVCHRHD.JSP ------------ -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr="D ^%W1ARG,^W3CSS" /> 
<script>

<%@ include file="w1procg.jsp" %>
<%@ include file="w3procbo.jsp" %>

function SetMod()
{
 parent.bd.SetMod()
}

function KillMod()
{
 setCookie("MOD"+GetJB(),"",0)
}

function Back()
{
 AskSave()
 BackHref('HRFMVCHR',parent)
}

function DiscWrong(cd)
{
   MsgA("DISCOUNTVALUEISWRONG")
   GetId("disc"+cd,parent.bd).focus()
}

function CheckDisc(tb)
{
 var trid,disc,cd

 for ( var i=1; i<tb.rows.length ; i++)
  {
       if ( tb.rows[i].cells[1].style.backgroundColor=="red" ) continue

       trid=tb.rows[i].id
       cd=trid.substr(2)
       //alert("cd="+cd) 
       disc=GetVl("disc"+cd,parent.bd)
       //alert("disc="+disc)
       if ( isNaN(disc) ) { DiscWrong(cd) ; return false }
       if ( +disc<.5 ) { DiscWrong(cd) ; return false }
  }
  return true
}

function SaveMvc()
{
  SaveScrollY(parent.bd);
  Save(true)
  BackHref('HRFMVCHR',parent)
}

function AskSave()
{
 var mod=getCookie("MOD"+GetJB())
 KillMod()
 if ( mod == null || mod == undefined ) return
 if ( mod !== '1' ) return
 var sv=confirm(Txt4Msg("SAVECHANGES"))
 if (sv) {Save(false)}
}
 
function Save(show)
{
 //--- 915
 KillMod()
 var tb=parent.bd.GetTblMvc()
 //alert(1)
 if ( !CheckDisc(tb) ) return
 //alert(2)
 var prm="w4mvchrhd.Save.Bg"

 a=<m:serverExec expr='W $$SAVEBG^W4MVCHR' varName='PRM' varValue='prm' /> 
 if ( a== '0' )
 { 
   MsgA("WORKFROMOTHERTERMINAL")
   return
 }
 
 var trid
 for ( var i=1; i<tb.rows.length ; i++)
  {
       if ( tb.rows[i].cells[1].style.backgroundColor=="red" ) continue ;

       trid=tb.rows[i].id
       var cd=trid.substr(2)

       fromgr=GetVl("grfrom"+cd,parent.bd)
       togr=GetVl("grto"+cd,parent.bd)

       fromday=GetVl("dayfrom"+cd,parent.bd)
       today=GetVl("dayto"+cd,parent.bd)

       fromhr=GetVl("hrfrom"+cd,parent.bd)
       tohr=GetVl("hrto"+cd,parent.bd)

       tbkind=GetVl("sugs"+cd,parent.bd)

       custgr=GetVl("grcust"+cd,parent.bd)

       diap=GetVl("diap"+cd,parent.bd)
 
       disc=GetVl("disc"+cd,parent.bd)

       prm=fromgr+";"+togr+";"+fromday+";"+today+";"
       prm=prm+fromhr+";"+tohr+";"+tbkind+";"+custgr+";"  
       prm=prm+diap+";"+disc

       prm="w4mvchrhd.Save;"+prm

       //alert("i="+i+" prm="+prm)

       a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$SAVE^W4MVCHR(PRM)' varName='PRM' varValue='prm' /> 
  }

 prm="w4mvchdhr.Save.End"
 prm=prm+";"+GetVl("discvis")+";"+GetVl("discopnord")+";"+GetVl("discadd")
 //alert("prm="+prm)

 a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D SAVEND^W4MVCHR(PRM) W 1' varName='PRM' varValue='prm' /> 

 MsgA("SAVED")

 if (show)
 {
  parent.bd.location.reload()
 }
}

function OnLoad()
{
}
</script>
</head>

<body onLoad="OnLoad()" >
<table dir="<m:out expr='$$^%W1DIR' />" border="0" width="100%" style="background-color:<m:out expr='$$BGHD^W3CSS($$COLOR^W3CSS)' />;color:<m:out expr='$$FRHD^W3CSS($$COLOR^W3CSS)' />;margine:0" cellspacing="0" cellpadding="0" >
<tr>
<td width="12%">&nbsp;</td>
<td width="65%" style="font-size:<m:out expr='$$^W3FSZ(18)' />;text-align:center" >
 <m:exec expr='W $$H2U^%L1FRM($$^W3MSDG(+$$GET^%W1PRM("MSD")))_" - "_$$^%W1DICT("DISCOUNTSPERDAYSANDHOUERS")' />
</td>
<td width="10%">&nbsp;</td>
<td><img src="w3save.jpg" name="save" id="saveid" alt="<m:out expr='$$^%W1DICT("SAVE")' />" style="cursor:pointer" onClick="SaveMvc()" /></td>
<td><img src="w3close.jpg" name="back" id="back" alt="<m:out expr='$$^%W1DICT("BACK")' />" style="cursor:pointer" onClick="Back()" /></td>
</tr>

<m:if expr='+$$GET^%W1PRM("PR800")' >
 <tr>
  <td>&nbsp;</td> 
  <td>&nbsp;</td> 
  <td>&nbsp;</td> 
 </tr>
</m:if>
</table>

<table dir="<m:out expr='$$^%W1DIR' />" border="0" width="100%" style="background-color:<m:out expr='$$BGHD^W3CSS($$COLOR^W3CSS)' />;color:<m:out expr='$$FRHD^W3CSS($$COLOR^W3CSS)' />">
 <tr>
  <td>
   <m:exec expr='D SELDISCVIS^W4MVCHR' />
  </td>
  <td>
   &nbsp;
  </td>
  <td>
   <m:exec expr='D SELDISCOPNORD^W4MVCHR' />
  </td>
  <td>
   <m:exec expr='D SELDISCADD^W4MVCHR' />
  </td>
  <td width="5%">
  </td>
 </tr>
</table>


</m:session>
</body>
</html>










