<html>
<!-- ----------------------- W3MVCSHD.JSP ------------ -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr="D ^%W1ARG,^W3CSS" /> 
<script>

<%@ include file="w1proc.jsp" %>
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
 //AskSave()
 //BackHref('HRFMVCS',parent)
 BackBO()
}

function SaveMvc()
{
  SaveScrollY(parent.bd);
  Save(true)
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
 
function Vl(ID)
{
 return GetVl(ID,parent.bd)
}

function CheckSale(tbl)
{
 var dt1,dt2,i,ind,IdTr
 for ( i=1 ; i< tbl.rows.length ; i++ )
 {
  IdTr=tbl.rows[i].id
  ind=IdTr.substr(2)
  //alert("ind="+ind)
  if ( !DatVld("MEDAT"+ind,parent.bd) ) { MsgA("DATENOTVALID") ;return false }
  if ( !DatVld("ADDAT"+ind,parent.bd) ) {  MsgA("DATENOTVALID") ;return false }

  dt1=Dt("MEDAT"+ind,parent.bd)
  dt2=Dt("ADDAT"+ind,parent.bd)
  //alert("dt1"+i+"="+dt1+"  dt2"+i+"="+dt2)
  if ( +dt2 < +dt1 || +dt1 == 0 || +dt2 == 0 ) 
  {
   MsgA("INVALIDRANGE")
   GetId("MEDAT"+ind+"IDdd",parent.bd).select()
   GetId("MEDAT"+ind+"IDdd",parent.bd).focus()
   return false
  }
  
  if ( isNaN(GetVl("sum"+ind,parent.bd) ) ) { MsgA("SUMNOTVALID") ; GetId("sum"+ind,parent.bd).select() ;return false }
  if ( +GetVl("sum"+ind,parent.bd) < 1 ) { MsgA("SUMNOTVALID") ; GetId("sum"+ind,parent.bd).select() ;return false }

  if ( GetVl("cd"+ind,parent.bd) == "" ) { MsgA("CODENOTVALID") ; GetId("cd"+ind,parent.bd).select() ;return false }

  if ( isNaN(GetVl("qn"+ind,parent.bd) )) { MsgA("QNNOTVALID") ; GetId("qn"+ind,parent.bd).select() ;return false }
  if ( +GetVl("qn"+ind,parent.bd) <1 ) { MsgA("QNNOTVALID") ; GetId("qn"+ind,parent.bd).select() ;return false }
 }

 return true
}

function Save(show)
{
 //--- 915
 KillMod()
 var tb=parent.bd.GetTblMvc()
 //alert(1)
 if ( !CheckSale(tb) ) return false
 //alert(2)
 var prm="w3mvcshd.Save.Bg"
 a=<m:serverExec expr='K @$$GLMVCS^W3MVCS W 1' varName='PRM' varValue='prm' /> 

 var trid,cd
 for ( var i=1; i<tb.rows.length ; i++)
  {
       if ( tb.rows[i].cells[1].style.backgroundColor=="red" ) continue ;

       trid=tb.rows[i].id
       nomst=trid.substr(2)
       //alert("nomst="+nomst)
       prm=nomst+";"+Vl("MEDAT"+nomst+":D")+";"+Vl("ADDAT"+nomst+":D")+";"
       prm=prm+Vl("sum"+nomst)+";"+Vl("cd"+nomst)+";"
       prm=prm+Vl("qn"+nomst)+";"+Vl("mh"+nomst)+";"
       prm=prm+Vl("thum"+nomst)+";"
       prm=prm+Vl("ishur"+nomst)

       prm="w3mvcshd.Save;"+prm

       //alert("i="+i+" prm="+prm)

       a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$SAVE^W3MVCS(PRM)' varName='PRM' varValue='prm' /> 
  }

 prm="w3mvcshd.Save.End"

 //alert("prm="+prm)

 a=<m:serverExec expr='D SAVEND^W3MVCS W 1' varName='PRM' varValue='prm' /> 

 if (show)
 {
  MsgA("SAVED")
  parent.bd.location.reload()
 }
 return true
}

function OnLoad()
{
}
</script>
</head>

<body onLoad="OnLoad()" >
<table dir="<m:out expr='$$^%W1DIR' />" border="0" width="98%" style="background-color:<m:out expr='$$BGHD^W3CSS($$COLOR^W3CSS)' />;color:<m:out expr='$$FRHD^W3CSS($$COLOR^W3CSS)' />;position:absolute;top:2pt">
<tr>
<td width="12%">&nbsp;</td>
<td width="65%" style="font-size:<m:out expr='$$^W3FSZ(18)' />;text-align:center" >
 <m:exec expr='W $$H2U^%L1FRM($$^W3MSDG(+$$GET^%W1PRM("MSD")))_" - "_$$^%W1DICT($S($$GET^%W1PRM("LKM"):"CLUBSALE",1:"SALEPERSUM"))' />
</td>
<td width="10%">&nbsp;</td>
<td><img src="w3save.jpg" name="save" id="saveid" alt="<m:out expr='$$^%W1DICT("SAVE")' />" style="cursor:pointer" onClick="SaveMvc()" /></td>
<td><img src="w3close.jpg" name="back" id="backid" alt="<m:out expr='$$^%W1DICT("BACK")' />" style="cursor:pointer" onClick="Back()" /></td>
</tr>

<m:if expr='+$$GET^%W1PRM("PR800")' >
 <tr>
  <td>&nbsp;</td> 
  <td>&nbsp;</td> 
  <td>&nbsp;</td> 
 </tr>
</m:if>
</table>

<table dir="<m:out expr='$$^%W1DIR' />" border="0" width="98%" style="background-color:<m:out expr='$$BGHD^W3CSS($$COLOR^W3CSS)' />;color:<m:out expr='$$FRHD^W3CSS($$COLOR^W3CSS)' />;position:absolute;top:36px">
 <tr>
 </tr>
</table>
</m:session>
</body>
</html>





