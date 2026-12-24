<html>
<!-- ----------- w1edprg.jsp ------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<link rel="stylesheet" href="./jqw/styles/jqx.base.css" type="text/css" />
<meta http-equiv="X-UA-Compatible" content="IE=edge,chrome=1" />
<meta name="viewport" content="width=device-width, initial-scale=1 maximum-scale=1 minimum-scale=1" />

<m:session namespace="USER">
<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("W4BO")' />
</m:if>

<%@ include file="w1jbarg.jsp" %>
<m:exec expr='D ^W3CSS,^W4CSS' />

<script>
<%@ include file="w1procg.jsp" %>

function Edit()
{
 var hrf=self.location.href
 hrf=ParseTxt(hrf,"?",1,1)
 var prog=GetVl("prog")
 prog=prog.replace(/\%/g,"_")
 hrf=hrf+"?JB="+GetJB()+"&PRG="+prog
 self.location.replace(hrf)
}

function Submit(prg)
{
  var i
  var vl=GetVl("editor")
  var prm="w1edprg.Submit-Prg;"+prg
  var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) K @$$GL^W1EDPRG(PRM) S @$$GL^W1EDPRG(PRM)=PRM W 1' varName='PRM' varValue='prm' />
  var dlm="\n"
  var count =(vl.split(dlm)).length
  var a,st
  //console.log("vl="+vl+"  dlm="+dlm +" count="+count)
  for ( i=1 ; i< count+1 ; i++ )
  {
    st=ParseTxt(vl,dlm,i,i)
    //console.log("i="+i+" st="+st)
    var prm="w1edprg.Submit-Save-"+i+";"+st
    //alert("prm="+prm) 
    a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$SAVE^W1EDPRG(PRM)' varName='PRM' varValue='prm' />
    //alert("a="+a) 
    if ( i % 100 == 0 ) GetId("msg").innerHTML=i+""
  } 

  var prm="w1edprg;Submit-Write"
  var a=<m:serverExec expr='W $$WRITE^W1EDPRG' varName='PRM' varValue='prm' />
  alert("Done [ "+a+" ]")
  self.location.replace(self.location.href)
}

function OnLoad()
{
} 

function OnUnload()
{ 
} 
</script>

</head>
<body onLoad='OnLoad()' onUnload="OnUnload()" >

 <m:exec expr='D ^W1EDPRG($G(%ARG("PRG")))' />

</m:session>
</body>
</html>



