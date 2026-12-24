<html>
<!-- -------------------- w4ordend.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">

<%@ include file="w1jbarg.jsp" %>

<m:exec expr='S W3CSS("NOBODY")="" D ^%W1ARG,^W3CSS' />

<script>
<%@ include file="w1prcg.jsp" %>

function POrd()
{
  var pord=parent.parent.ord
  if ( pord== null || pord == undefined) pord=parent.parent.parent.ord
  return pord
}

function PBot()
{
  var pbot=parent.parent.bot
  if ( pbot== null || pbot == undefined) pbot=parent.parent.parent.bot
  return pbot
}


function Submit()
{
 var i,t,cd,ch,prm
 prm="w4ordend.Submit;"

 t=GetId("TblEnd")
 for ( i=0 ; i< t.rows.length ; i++ )
 {
   cd=t.rows[i].id
   //alert("cd0="+cd) 
   cd=cd.substr(2)
   ch=GetVl("chk"+cd)
   //alert("cd="+cd+"  ch="+ch) 
   
   if ( ch == '1' )
   {
    prm=prm+cd+";"
   }
 }

 //alert("prm="+prm)
 var res=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$SBM^W4ORDEND(PRM)' varName='PRM' varValue='prm' />

 Back()
 POrd().location.reload()
 var pbot=parent.parent.parent.bot
 if ( pbot !== null && pbot !== undefined )
 {
   var vt=getCookie("MOUSEVT"+GetJB())
   setCookie("MOUSEVT"+GetJB(),"",0)
   if ( vt==null || vt==undefined) vt=""
   pbot.TermOrd(vt)
 }
}

function Back()
{
 parent.ifrHide('MUST')
}

function OnLoad()
{
 PBot().location.reload()
}

</script>

</head>

<body bgcolor="#fafad2" onLoad="OnLoad()">

 <m:exec expr='D ^W4ORDEND' />

</body>
</m:session>
</html>


















































































































































































