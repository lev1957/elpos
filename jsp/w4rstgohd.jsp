<html>
<!-- ----------------------- W4RSTGOHD.JSP ------------ -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr="D ^%W1ARG,^W3CSS" /> 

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
 var waschn=getCookie("CHNPRT"+GetJB())
 setCookie("CHNPRT"+GetJB(),"0",0)
 //alert("waschn="+waschn)
 if ( +waschn == 1 )
 {
  sv=confirm(Txt4Msg("SAVECHANGES"))
  if (sv) {Save(0)}
 }
}
 
function Save(Ask)
{
 if (typeof Ask == 'undefined' ) Ask=1
 if (+Ask !==0) 
 { var sv=confirm(Txt4Msg("SAVECHANGES")) ;
   if (!sv) return; 
 } 
 var t=GetId("Tbl",parent.prt)
 var prm="w4rstgohd.Save;"
 var i,Id
 var tlen=t.rows.length

 for ( i=1 ; i<tlen; i++ )
 {
   Id=t.rows[i].id
   Id=Id.substr(2)
   Vl=GetId("dep"+Id,parent.prt).value
   prm=prm+Id+":"+Vl+";"   
 }
 //alert("prm="+prm)
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$SAVE^W4RSTGO(PRM)' varName='PRM' varValue='prm' /> 
 //alert("a="+a)

 if ( a !== '1' )
 {
   MsgA("DATAINVALID")
   return
 }

 MsgA("DONE")
 
 setCookie("CHNPRT"+GetJB(),"0",0)
 
 var href=parent.prt.location.href
 //alert("href="+href)
 parent.prt.location.replace(href)
 //Back()
}

function OnLoad()
{
}
</script>
</head>

<body style="<m:out expr='$$BGHDORD^W3CSS($$COLOR^W3CSS)' />" onLoad="OnLoad()" >

<table dir="<m:out expr='$$^%W1DIR' />" border="0" width="98%" style="background-color:<m:out expr='$$BGHD^W3CSS($$COLOR^W3CSS)' />;color:<m:out expr='$$FRHD^W3CSS($$COLOR^W3CSS)' />;position:absolute;top:2pt">
<tr>
<td width="20%" >&nbsp;
</td> 
<td style="font-size:<m:out expr='$$^W3FSZ(16)' />;text-align:center" >
 <m:exec expr='W $$H2U^%L1FRM($$^W3MSDG(+$$GET^%W1PRM("MSD")))_" - "_$$^%W1DICT("RSTGOGROUPS")' />
</td>
<td width="15%">&nbsp;</td>

<td><img src="w3save.jpg" style="cursor:pointer" name="save" id="saveid" alt="Save" onMouseUp="Save(0);BackBO(false)" /></td>
<td><img src="w3close.jpg" style="cursor:pointer" name="back" id="back" alt="Close" onMouseUp="Back()" /></td>
</tr></table>
</m:session>
</body>
</html>




