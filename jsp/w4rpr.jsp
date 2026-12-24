<html>
<!-- -------------------- w4rpr.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='D ^%W1ARG' />
<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("W4RPR")' />
</m:if>
<m:exec expr='S DTZ=$$^W4DZ D ^W3CSS' />
<m:exec expr='I $G(%ARG("MSD")) D PUT^%W1PRM("MSD",%ARG("MSD"))' /> 
<m:exec expr='S MSD=$$GET^%W1PRM("MSD")' /> 

<script>

<%@ include file="w1proc.jsp" %>

function Repair()
{
 setTimeout("Repair1()",500)
}

function Repair1()
{
   var cdvl=GetVl("oved")
   if ( !CheckData() ) { return;  }
   var who=GetVl("DONAME")

   if ( who.length<2 ) 
   {
    MsgA("FILLDONAME")
    GetId("DONAME").focus()
    return
   }

   var hrf=HrefWithoutFirst(self)
   PutHrf("HRFB-S",hrf)
   <m:if expr='+$G(%ARG("GROUP"))=0'>
   var medat=GetVl("MEDAT:D")
   var addat=GetVl("ADDAT:D")
   </m:if>

   <m:if expr='+$G(%ARG("GROUP"))'>
   var medat=GetVl("DAT:D")
   var addat=GetVl("DAT:D")
   </m:if>

   //alert("who="+who)
   who=ClrRkv(who)
   //alert("who1="+who)

   var to="w4repair.jsp?JB="+GetJB()+"&OVED="+cdvl+"&MEDAT="+medat+"&ADDAT="+addat+"&GROUP=<m:out expr='$G(%ARG("GROUP"))' />&WHO="+who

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

 var to="w4find.jsp?JB="+GetJB()+"&FIND="+ClWeb(U2L(elv))+"&ID="+idto+"&GL="+gl+"&SHOWPAGE=1&PAIL=1"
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
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$TEST^W4RPR(PRM)' varName='PRM' varValue='prm' />
 //alert("a="+a)
 a=Trim(a)
 if ( ParseTxt(a,";",1,1) == '0' )
 {
  var er=ParseTxt(a,";",2,2)
  MsgA(er);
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
   <m:if expr='$G(%ARG("GROUP"))'>
    return true
   </m:if>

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

function ShowMonth()
{
  var oved=GetVl("oved")
  var medat=GetVl("MEDAT:D")
  var addat=GetVl("ADDAT:D")
  var to="w4levtypreport.jsp?JB="+GetJB()+"&MESTRING="+oved+"&ADSTRING="+oved+"&DAT="+medat+"&FROMRPR=1&MONTH=1"
  CallIfr(to,"ifr",parent.bd,10,"90%","90%","5%","5%")
}

function Back()
{
   setCookie("CLICKLEV"+GetJB(),"",0)
   setCookie("ENDUPD"+GetJB(),"",0)

   <m:if expr='($G(%ARG("MYID"))="")=0'>
    parent.ifrHide("MUST")
    return
   </m:if>

   if ( BackHref("HRFC") ) { return ; }
   if ( BackHref("HRFB") ) { return ; }

   self.location.replace("w4service.jsp?JB="+GetJB())
} 

function PswOk()
{
 var hrf=self.location.href
 hrf=HrefWithoutPrmS(hrf,"PSW=")
 self.location.replace(hrf)
}

function OnLoad()
{
 <m:if expr='$G(%ARG("PSW"))'>
  to="w4chkpsw.jsp?JB="+GetJB()+"&LVL=4"
  CallIfr(to,"ifr",self,10,"400px","500px","40%","100px")
  return
 </m:if>

 <m:if expr='+$G(%ARG("GROUP"))=0'>
 if ( GetVl("oved") == "" )
 {
  FocSelID("oved")
 } 

 else { FocSelID("DONAME") }

 var a=getCookie("ENDUPD"+GetJB())
 //alert("w4rpr.a="+a) 
 setCookie("ENDUPD"+GetJB(),"",0)

 <m:if expr='$G(%ARG("FROMREP"))'>
  if ( a !== null && a !== undefined )
  {
   if ( a=='1' ) { Back() }
  }
  return
 </m:if>

 </m:if> 

}

</script>
</head>

<body onLoad='OnLoad()' onMouseDown="ifrHide()">

 <div align="center">
  <m:exec expr='D ^%W1HD($S($G(%ARG("GROUP")):"GROUPWORKTIMEREPAIR",1:"WORKTIMEREPAIR"))' />

  <m:exec expr='D ^W4RPR' />
  <br />
 </div>

 <iframe name="cwindow" id="ifr" class="ifr"></iframe>
</m:session>
</body>
</html>


















































































































































































