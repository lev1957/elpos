<html>
<!-- ----------------------- W4GRPOSHD.JSP ------------ -->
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

function AskSave()
{
 var waschn=getCookie("CHNPOS"+GetJB())
 setCookie("CHNPOS"+GetJB(),"0",0)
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

 var i,j,prm,gr,nopos,posid
 var tb=GetId("TblKvz",parent.gr)
 var arrpos,mpos

 for ( i=1 ; i < tb.rows.length ; i++ )
 {
  gr=tb.rows[i].id
  gr=gr.substr(2)
  //alert("gr="+gr)
  if ( !(GetId("chn"+gr,parent.gr).checked) ) continue ;

  arrpos=parent.gr.document.getElementsByName("posn"+gr)
  mpos=gr

  for ( j=0; j<arrpos.length; j++ )
  {
    posid=arrpos[j].id
    pos=ParseTxt(posid,"_",2,2)
    if ( !arrpos[j].checked ) mpos=mpos+"^"+pos
  }

  prm="w4grposhd.Save;"+mpos
  //alert("prm="+prm)
  var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D SAVEND^W4GRPOS(PRM) W 1' varName='PRM' varValue='prm' /> 
 }

 MsgA("DONE")
 
 setCookie("CHNPOS"+GetJB(),"0",0)
 
 var href=parent.gr.location.href
 //alert("href="+href)
 parent.gr.location.replace(href)
}

function Sort()
{
 var sort=GetVl("sort")
 var hrf=HrefWithoutFirst(parent.gr)
 hrf=HrefWithoutPrmS(hrf,"&SORT")
 hrf=hrf+"&SORT="+sort
 parent.gr.location.replace(hrf)
}

function OnLoad()
{
}

</script>
</head>

<body onLoad="OnLoad()" >

<table dir="<m:out expr='$$^%W1DIR' />" border="0" width="98%" style="background-color:<m:out expr='$$BGHD^W3CSS($$COLOR^W3CSS)' />;color:<m:out expr='$$FRHD^W3CSS($$COLOR^W3CSS)' />;position:absolute;top:2pt">
<tr>
<td width="15%"><m:exec expr='D SORT^W4GRPOS' /></td>
<td style="font-size:<m:out expr='$$^W3FSZ(14)' />;text-align:center" >
 <m:exec expr='W $$H2U^%L1FRM($$^W3MSDG(+$$GET^%W1PRM("MSD")))_" - "_$$^%W1DICT($$OPTNAME^W4GRPOS)' />
</td>
<td width="3%" >&nbsp;</td>
<td><img src="w3save.jpg" style="cursor:pointer" name="save" id="saveid" alt="Save" onMouseUp="Save(0)" /></td>

<m:if expr='$$^W4TABLET=2'>
 <td width="3%">&nbsp;</td>
</m:if>


<td><img src="w3close.jpg" style="cursor:pointer" name="back" id="back" alt="Close" onMouseUp="Back()" /></td>
</tr></table>
</m:session>
</body>
</html>




