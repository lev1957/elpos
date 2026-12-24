
<html>
<!--  ----------- w4street.jsp ------------- -->      
<head>
<title>City - Streets Table</title>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">

<%@ include file="w1jbarg.jsp" %>

<m:exec expr='D ^%W1ARG' />
<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("W1G")' />
</m:if>
<m:exec expr='D ^W3CSS D:$G(%ARG("MSD")) PUT^%W1PRM("MSD",%ARG("MSD"))' /> 
<m:exec expr='I +$G(MSD)=0 S MSD=$$GET^%W1PRM("MSD")' /> 

<script>

<%@ include file="w1procg.jsp" %>

function OnKeyPress(ev)
{
 if ( ev.keyCode == 13 ) Edit()
 if ( ev.which == 13 ) Edit()
}

function ChangeCity()
{
 var city=GetVl("city")
 self.location.replace("w4street.jsp?JB="+GetJB()+"&CITY="+city)
}

function StreetChanged(sh)
{
 var el=GetId("chn"+sh)
 if (el) el.checked=true 
}

function Reload()
{
 var hrf=self.location.href
 self.location.replace(hrf)
}

function AddStreet()
{
  var vl=GetVl("newstreet")
  if ( vl == "" ) return
  var ir='<m:out expr='$G(%ARG("CITY"))' />'
  var prm="w4street.AddSteet;0~"+ir+"~"+vl
  //alert("prm="+prm)
  var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$SAVE^W4STREET(PRM,1)' varName='PRM' varValue='prm' />
  if ( a !== '1' )
  {
   MsgA(a)
   return
  } 

  MsgA("DONE")
  Reload()
}

function DelStreet(sh)
{
 var yes=confirm(Txt4Msg("AREYOUSURE"))
 if ( !yes ) return
 var Id="street"+sh
 var vl=ClrVl(Id)
 var ir='<m:out expr='$G(%ARG("CITY"))' />'
 var prm="w4street.DelSteet;"+ir+"~"+vl
 //alert("prm="+prm)
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$DEL^W4STREET(PRM)' varName='PRM' varValue='prm' />
 if ( a !== '1' )
 {
   MsgA(a)
   return
 }

 Reload()
}

function Submit()
{
 var i,tbl,prm,a,chnvl ;
 var tbl=GetId("TbStreet")
 var ir='<m:out expr='$G(%ARG("CITY"))' />'

 for (i=1 ; i<tbl.rows.length ; i++ )
 {
   chnvl=GetVl("chn"+i) 
   if ( chnvl == '1' )
   {
     prm="w4street.Submit;"+i+"~"+ir+"~"+ClrVl("street"+i)
     //alert("prm="+prm)
     a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$SAVE^W4STREET(PRM)' varName='PRM' varValue='prm' />
     //alert("a="+a)
   }
 }
 a=<m:serverExec expr='D SAVEND^W4STREET W 1' varName='PRM' varValue='prm' />
 MsgA("DONE")

 Reload()
}
 
function Back()
{
 if (BackHref("HRFB")) return
}


function OnLoad()
{
}

</script>

</head>

<body class="bodybg" onLoad="OnLoad()" >

<iframe name="cwindow" id="ifr" class="ifr"></iframe>
<iframe name="cwindow" id="ifrmsg" class="ifr"></iframe>

<m:exec expr='D ^W4STREET' />
</m:session>

</body> 
</html>


















































































