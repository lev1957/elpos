<html>
<!-- -------------------- w4ordenr.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">

<%@ include file="w1jbarg.jsp" %>

<m:exec expr='S W3CSS("NOBODY")="" D ^%W1ARG,^W3CSS' />

<script>
<%@ include file="w1prcg.jsp" %>
<%@ include file="w4proc.jsp" %>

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
   qn=GetVl("qn"+cd)
   //alert("cd="+cd+"  qn="+qn) 
   
   if ( +qn > 0 )
   {
    prm=prm+cd+"~"+qn+";"
   }
 }

 var res=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$SBM^W4ORDENR(PRM)' varName='PRM' varValue='prm' />


 //POrd().location.reload()

 parent.ifrHide('MUST')
 var pbot=parent.parent.bot
 //alert("pbot="+pbot)
 if ( pbot !== null && pbot !== undefined )
 {
   var vt=getCookie("MOUSEVT"+GetJB())
   setCookie("MOUSEVT"+GetJB(),"",0)
   if ( vt==null || vt==undefined) vt=""

   var proc=getCookie("PROCEND"+GetJB())
   setCookie("PROCEND"+GetJB(),"",0)
   //alert("proc="+proc)
   if ( proc == null || proc == undefined || proc =="" )
   {
    pbot.TermOrd(vt)
   }
   else {
    var proc1="pbot."+proc
    //alert("proc1="+proc1)
    eval(proc1)
   }
 }

 POrd().location.reload()

}

function Plus(cd,pr)
{
 var qn=GetVl("qn"+cd) 
 if ( pr == "+" )
 {
   GetId("qn"+cd).value=+qn+1
 }

 if ( pr == "-" && qn > 0 )
 {
   GetId("qn"+cd).value=qn-1
 }
}

function Back(rl)
{
 if ( typeof rl == 'undefined' ) rl="1"
 var prm=""
 var a=<m:serverExec expr='D KILL^%W1PRM("ORDEND") W 1' varName='PRM' varValue='prm' />
 //alert("Back")
 parent.ifrHide('MUST')
 if ( rl == "1" )
 {
  PBot().location.reload()
 }
}

function OnLoad()
{
 PBot().location.reload()
}

</script>

</head>

<body bgcolor="#fafad2" onLoad="OnLoad()">

 <m:exec expr='D ^W4ORDENR' />

</body>
</m:session>
</html>


















































































































































































