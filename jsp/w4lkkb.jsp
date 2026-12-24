
<html>
<!-- ----------- w4lkkb.jsp ------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<m:if expr='$G(%ARG("FIRST"))' >
 <m:exec expr='D INIT^W4LKKB' />
</m:if>

<m:exec expr='S EEFROM="W4LKKB" D ^%W1ARG,^W4CSS' />

<script>
<%@ include file="w1procg.jsp" %>
<%@ include file="w4digit.jsp" %>

function OnKeyPress(ev)
{
 var cd=ev.keyCode
 if (!cd) cd=ev.which
 if ( EnterPressed(cd) ) { Sbm() ; return }
}

function Sbm()
{
 var rkv=GetVl("rkvid")
 var prm="w4advpay.Sbm;"+ClrRkv(rkv)
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$SBM^W4SCASK(PRM)' varName='PRM' varValue='prm' />
 a=Trim(a) 
 //alert("a="+a)

 if ( a =='END')
 {
  var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D CRORD^W4CARDVW(PRM) W 1' varName='PRM' varValue='prm' />
   
  PutHrf("HREF",HrefWithoutFirst(parent,"&FIRST"))
  var to="w4pay.jsp?JB="+GetJB()+"&FIRST=1"
  parent.location.replace(to)
  return
 }

 if ( a == '0;FINDCUST' )
 {
  FindCust("rkvid","rkvid")
  return
 }

 if ( ParseTxt(a,";",1,1) == "0" )
 {  
   var ermsg=ParseTxt(a,";",2,2)
   MsgI(ermsg)
 }
}

function FindCust(idsrch,idto)
{
 noIfrHide=0;
 var elv=GetVl(idsrch)

 var fr=document.getElementById("ifr")

 var to="w4find.jsp?JB="+GetJB()+"&FIND="+ClWeb(U2L(elv))+"&ID="+idto+"&GL=LKH&PADDING=4"
 //alert("to="+to) 
 fr.src=to
 var wd=340
 fr.style.left=(InnerWidth(self)-wd)/2
 fr.style.width=wd+"px"
 fr.style.height="380px"
 fr.style.top="70px"
 fr.style.backgroundColor="white"
 fr.style.visibility="visible"
}

function Cnc()
{
  var prm="w4advpay.Cnc; "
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
     MsgIfrClose(parent,"ifrmsg")
     return 
   }
}

function OnLoad()
{
  //alert("parent.name="+parent.name)
 var rkv=GetId("rkvid")
 if (rkv == null || rkv == undefined ) return ;
 rkv.focus()
} 

function OnUnload()
{ 
} 
</script>

</head>

<body onLoad='OnLoad()' onUnload="OnUnload()" onMouseDown="MsgIfrClose(self,'ifr')" >
<m:exec expr='D ^W4SCASK' />

<iframe name="cwindow" id="ifrmsg" class="ifr"></iframe>
<iframe name="cwindow" id="ifr" class="ifr"></iframe>

</m:session>
</body>
</html>





