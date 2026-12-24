<html>
<!-- -------------------- w4rprabs.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='D ^%W1ARG' />
<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("W4RPRABS")' />
</m:if>
<m:exec expr='D ^W3CSS' />
<m:exec expr='S EEFROM="W4RPRABS" I $G(%ARG("MSD")) D PUT^%W1PRM("MSD",%ARG("MSD"))' /> 
<m:exec expr='S EEFROM="W4RPRABS" S MSD=$$GET^%W1PRM("MSD")' /> 

<script>

<%@ include file="w1proc.jsp" %>

function Repair()
{
   var choice
   var cdvl=GetVl("oved")
   if ( !CheckData() ) { GetId("oved").focus();return;  }

   if ( DatVld("MEDAT")===false )
    {
     MsgA("INVALIDDATE")
     document.getElementById("MEDATIDdd").focus()
     return
    }

   if ( DatVld("ADDAT")===false )
    {
     MsgA("INVALIDDATE")
     document.getElementById("ADDATIDdd").focus()
     return
    }

   if ( Dt("MEDAT")>Dt("ADDAT") )
    {
     MsgA("INVALIDRANGE")
     document.getElementById("ADDATIDdd").focus()
     return
    }

   var doname=GetVl("doname")
   if ( doname == "" ) {
     MsgA("FILLDONAME")
     GetId("doname").focus()
     return
    }

   cause=""
   /* 
   <m:if expr='+$$MKDM^W4RPRABS=0' >
   cause=GetVl("cause")
   if ( cause == '0' )
   {
     <m:if expr='$$MKDM^W4RPRABS'>
      choice="CHOICEPAYMENT"  
     </m:if>
     <m:if expr='+$$MKDM^W4RPRABS=0'>
      choice="CHOICECAUSE"  
     </m:if>
     MsgA(choice)
     return
   }
   </m:if>
   */

   var prm='w4rprabs.doname;'+ClrRkv(doname)
   var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D PUT^%W1PRM("DONAME",$$INVH^%L1FRM($$CNWEB^%L1FRM(PRM))) W 1' varName='PRM' varValue='prm' />

   PutHrf("HRFABS",HrefWithoutFirst(self))

   var to="w4rprabs1.jsp?JB="+GetJB()+"&OVED="+cdvl+"&MEDAT="+Dat("MEDAT")+"&ADDAT="+Dat("ADDAT")+"&CAUSE="+cause+"&MKDM=<m:out expr='$G(%ARG("MKDM"))'/>&FIRST=1"

   self.location.replace(to)
} 

function ShowPage(elv,prm)
 {
  setCookie("CHANGECD"+GetJB(),'0',1)
  if (typeof prm == 'undefined' ) { prm='' }
  if (prm.indexOf('&ER=') > -1 ) { elv = '' }
  elv=elv.replace(/-/,"")

  var hrf=self.location.href
  hrf=HrefWithoutPrmS(hrf,"&OVED")
  hrf=HrefWithoutPrmS(hrf,"&ER")
  self.location.replace(hrf+"&OVED="+elv+prm)
  return
 }

function ChangeCd()
{
  setCookie("CHANGECD"+GetJB(),'1',1)
} 

var tc=0
function Find(idsrch,idto,gl)
{
 if ( tc == 1) return ;
 //alert("el="+el)

 noIfrHide=0;
 var elv=GetVl(idsrch)

 //alert("Find")
 var a=TestCode(elv,"FND")
 //alert("a="+a)
 if (!a) return;

 if ( a !== 'FIND' ) { ShowPage(elv); return; }

 var fr=document.getElementById("ifr")

 var to="w4find.jsp?JB="+GetJB()+"&FIND="+ClWeb(U2L(elv))+"&ID="+idto+"&GL="+gl+"&SHOWPAGE=1"
 //alert("to="+to) 
 fr.src=to

 fr.style.left="210px"
 fr.style.width="300px"
 fr.style.height="380px"
 fr.style.top="150px"
 fr.style.backgroundColor="white"
 fr.style.visibility="visible"
}


function TestCode(elv,func)
{
 tc=1
 if ( typeof func=='undefined' ) func='FND'

 var prm="w4rpr.Find;"+elv
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$TEST^W4RPRABS(PRM)' varName='PRM' varValue='prm' />

 if ( a == '0' )
 {
  MsgA("CODENOTEXIST");
  tc=0
  ShowPage("");
  return false;
 }

 if ( a == 'FIND' && func == 'FND' ) {tc=0; return "FIND" ; }

 if ( a == 'FIND' && func !== 'FND' )
 { 
  MsgA("CODEISWRONG");
  tc=0
  ShowPage("");
  return false;
 }

 tc=0
 return true;
  
} 

function CheckData()
 {
    var changecd=getCookie("CHANGECD"+GetJB())
    setCookie("CHANGECD"+GetJB(),'',0)
    //alert("changecd="+changecd)
    if ( changecd == '1') {Find("oved","oved","NAME") ; return false;}

   var cdvl=GetVl("oved")
   //alert("cdvl="+cdvl)

  if (!TestCode(cdvl,"TST"))  { ShowPage("");return false; }

  if (GetVl("ovednm") =="") { MsgA("NONAME"); return false; }

   return true;
 }




function Back()
{
   if ( BackHref("HRFBACK") ) { return ; }

   self.location.replace("w4shaon.jsp?JB="+GetJB())
} 

function OnLoad()
{
 if ( GetVl("oved") == "" )
 {
  FocSelID("oved")
 } 
 else { FocSelID("DATIDdd") }
}

</script>
</head>

<body onLoad='OnLoad()' onMouseDown="ifrHide()">

 <div align="center">
  <m:exec expr='D ^%W1HD($S($$MKDM^W4RPRABS:"ADDPAYMENTS",1:"ABSENCECAUSES"))' /> 

  <m:exec expr='D ^W4RPRABS' />
  <br />
 </div>

 <iframe name="cwindow" id="ifr" class="ifr"></iframe>
</m:session>
</body>
</html>


















































































































































































