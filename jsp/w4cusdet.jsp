
<html>
<!-- ----------- w4cusdet.jsp ------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<m:if expr='$G(%ARG("FIRST"))' >
 <m:exec expr='D INIT^W4CUSDET' />
</m:if>

<m:exec expr='S EEFROM="W4CUSDET" D ^%W1ARG,^W4CSS' />

<script>
<%@ include file="w1procg.jsp" %>
<%@ include file="w4proc.jsp" %>
<%@ include file="w4digit.jsp" %>

function OnKeyPress(ev)
{
 var cd=ev.keyCode
 if (!cd) cd=ev.which
 if ( EnterPressed(cd) ) { Sbm() ; return }
}


function PswOk()
{
 Pay()
}

function Pay()
{
  var prm='w4cusdet.Sbm'
  var ai=<m:serverExec expr='W $$INVOICE^W4PAYKB' varName='PRM' varValue='prm' />
  //alert("Pay.ai1="+ai)
  var prm="w4payfn.Sbm"
  //alert("prm="+prm)
  ai=<m:serverExec expr='W $$CB^W4CUSDET' varName='PRM' varValue='prm' />
  ai=Trim(ai)
  //alert("ai2="+ai)
  
  if ( ai !== '1' )
  {
   if ( ParseTxt(ai,";",1,1) == "0" )
    {
     a=ParseTxt(ai,";",2,20)
     //alert("ai="+ai) 
     var ermsg=ParseTxt(a,"^",1,1)
     var prmmsg=ParseTxt(a,"^",2,2)
     //alert("ermsg="+ermsg+" prmmsg="+prmmsg)
     MsgI(ermsg,prmmsg)
     var to="w4pay.jsp?JB="+GetJB()+"&FIRST=1"
     parent.location.replace(to)
     return
    }
  }

  var to="w4pay.jsp?JB="+GetJB()+"&FIRST=1"
  //alert("w4cusdet.to="+to)
  parent.location.replace(to)
  return
}

function Sbm()
{
 var rkv=GetVl("rkvid")
 var prm="w4cusdet.Sbm;"+ClrRkv(rkv)
 //alert("prm="+prm)
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$SBM^W4SCASK(PRM)' varName='PRM' varValue='prm' />
 a=Trim(a) 

 //alert("a="+a)

 if ( a =='END') { Pay(); return }

 if ( a =='1')
 {
  ShowPage()
  return
 }

 if ( ParseTxt(a,";",1,1) == "0" )
 {
   a=ParseTxt(a,";",2,20)
   var a1=ParseTxt(a,";",1,1)
   var a2=ParseTxt(a,";",2,2)

   if ( a1 == 'PSW' )
   {
    noIfrHide=0;
    var fr=document.getElementById("ifr")
    var to="w4chkpsw.jsp?JB="+GetJB()+"&LVL=2&HEAD="+a2
    fr.src=to
    //alert("src="+fr.src)
    fr.style.left="25%"
    fr.style.width="50%"
    fr.style.height="90%"
    fr.style.top="5%"    
    fr.style.backgroundColor="white"
    fr.style.visibility="visible"
    return
   }

   var ermsg=ParseTxt(a,"^",1,1)
   var prmmsg=ParseTxt(a,"^",2,2)
   //alert("ermsg="+ermsg+" prmmsg="+prmmsg)
   MsgI(ermsg,prmmsg)
   setTimeout(function(){ self.location.reload() },2000)
 }
}

function WriteCusDet()
{
 var prm="w4cusdet.WriteCusDet"
 var a=<m:serverExec expr='W $$W^W4CUSDET' varName='PRM' varValue='prm' />
}

function ShowPage()
{
  var wd="<m:out expr='+$G(%ARG("WIDTH"))' />"
  if (+wd > 0 ) wd="&WIDTH="+wd
  var to="w4cusdet.jsp?JB="+GetJB()+"&VZ=PAY"+wd
  self.location.replace(to)
}

function Cnc()
{
  var prm="w4cusdet.Cnc; "
  var a=<m:serverExec expr='W $$CNC^W4SCASK(PRM)' varName='PRM' varValue='prm' />
  a=Trim(a)
  //alert("Cnc: a="+a)
  if (a == '1') 
   {
     ShowPage()
     return 
   }

  if (a == 'BEG') 
   {
     var to="w4pay.jsp?JB="+GetJB()+"&FIRST=1"
     parent.location.replace(to)
   }
}

function OnLoad()
{
  //alert("parent.name="+parent.name)
 var rkv=GetId("rkvid")
 if (rkv == null || rkv == undefined ) return ;
 textSelect(rkv,rkv.value.length)
 rkv.focus()
} 

function OnUnload()
{ 
} 
</script>

</head>

<body onLoad='OnLoad()' onUnload="OnUnload()" >
<m:exec expr='D ^W4SCASK' />

<iframe name="cwindow" id="ifrmsg" class="ifr"></iframe>
<iframe name="cwindow" id="ifr" class="ifr"></iframe>

</m:session>
</body>
</html>




