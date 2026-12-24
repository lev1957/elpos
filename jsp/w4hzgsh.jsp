
<html>
<!--  ----------- w4hzgsh.jsp ------------- -->      
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<m:exec expr='S EEFROM="W4HZGSH" D ^%W1ARG D ^W4CSS' /> 

<m:if expr='$G(%ARG("NEW"))' >
 <m:exec expr='S EEFROM="W4HZGSH" D KILL^%W1PRM("NMB") D SETMLZR^W4HZGSH'  />
</m:if>

<m:exec expr='S EEFROM="W4HZGSH" D ^W4KORD(JB)'  />

<style>
 #TblUlam td {
  <m:out expr='$$RAD^W3CSM(6)' />;
 }
</style>


<script>

<%@ include file="w1proc.jsp" %>
<%@ include file="w4proc.jsp" %>

var stat
var shstat=0 

function CycStatus()
{
 setCookie("RELOAD"+GetJB(),'',0) ;
 TestStatus() 
}

function TestStatus()
{
 var prm="w4hzgsh.TestStatus"
 var a=<m:serverExec expr='W $$CHANGE^W4HZGSH($$^W4MYDVN)' varName='PRM' varValue='prm' />
 a=Trim(a)
 //alert("TestStatus:"+a)

 var hrf=HrefWithoutFirst(self)
 var c=getCookie("RELOAD"+GetJB())
 if ( c == null || c == undefined ) c ='0'
 //alert("c="+c+"  a="+a)
 if ( +a == 1 && c !== '1' )
 {
  setCookie("RELOAD"+GetJB(),'1',1) ;
  self.location.replace(hrf) ;
 }

 stat=setTimeout(function(){CycStatus()},5000)
}

function CustColor(el)
{
 var clr=self.getComputedStyle(el).backgroundColor
 var clr=ParseTxt(clr,"(",2,2)
 var clr=parseInt(clr)
 if ( clr < 130 ) return "red"
 return "black"
}

function ClickUlam(ulam)
{
  var prm="w4hzgsh.ClickUlam;"+ulam
  var hrf=self.location.href
  hrf=HrefWithoutPrmS(hrf,"&ULAM")
  hrf=hrf+"&ULAM="+ulam
  //alert("prm="+prm)
  /*
  var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D PUT^%W1PRM("CRULAM",PRM) W 1' varName='PRM' varValue='prm' />
  self.location.reload()
  */
  self.location.replace(hrf) 
}

function ClickCell(i,j)
{
  var prm="w4hzgsh.ClickCell;"+i+";"+j
  var sh=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$SHULH^W4CRULAM(PRM)' varName='PRM' varValue='prm' /> 
  sh=Trim(sh)
  //alert("sh="+sh) 
  if ( isNaN(sh) ) return
  if ( sh<1 ) return
  
  ClickTable(sh)
}

function Misc()
 {
  PutHrf("HRFBACK-S",HrefWithoutFirst(self))
  Pop()
 }

function Pop()
 {
  self.location.replace("w4opt.jsp?JB="+GetJB()+"&SOPT=POPSH&FIRST=1")
 }

function OldShow()
{
  var prm="w4hzgsh.OldShow"
  var a=<m:serverExec expr='D SETRNG^W4HZGSH,PUT^%W1PRM("OLDSHOW",2) W 1' varName='PRM' varValue='prm' />
  var href=HrefWithoutFirst(self)
  href=href+"&NEW=1"
  self.location.replace(href)
}

function HoweverShow()
{
  var prm="w4hzgsh.HoweverShow"
  var a=<m:serverExec expr='D KILL^%W1PRM("OLDSHOW") D ALL^W4HZGSH W 1' varName='PRM' varValue='prm' />
  var href=HrefWithoutFirst(self)
  self.location.replace(href)
}

function OnLoad()
{
  <m:if expr='$$^W4MYDVN>289&($G(@$$^W4PRM@("ASH","MASOF"))=1702072)'>
   var psw=prompt('Password')
   if ( psw !== '1795' ) { Exit() ; return }
  </m:if>

  //alert("OnLoad")
  setCookie("PSW"+GetJB(),"",0)
  setCookie("TOAI"+GetJB(),"",0)
  setCookie("TOAIQNM"+GetJB(),"",0)
 
  UpdateTime()

  <m:if expr='+$$MGR^W4KOTMLZ($$GET^%W1PRM("MLZR"))=0'>
  var nmb='<m:out expr='$$GETNMB^W4POS' />'
  if ( +nmb > 0 ) { Jump2Nmb(nmb) ; return }
  </m:if>

  var tmex=<m:out expr='+$G(@$$^W4PRM@("TMEXITTB"))' />
 
  if ( tmex >0 )
  {
    setTimeout('Exit()',tmex*1000)
  }

}

function TableHistory(shulh)
{
 PutHrf("HREFLS-S",HrefWithoutFirst(self)+"&NEW=1")
 var to="w4ordls.jsp?JB="+GetJB()+"&TABLEHIST="+shulh+"&FIRST=1"
 self.location.replace(to)
}

function ClickTable(sh)
{
 var prm="w4hzgsh.ClickTable;"+sh

 var a=<m:serverExec expr='S NMB=$$^W4PRMSRV(NMB) W $$D^W4L(NMB)' varName='NMB' varValue='prm' />
 a=Trim(a)
 if ( a == '0' )
  {
    MsgI("TABLENOTEXIST",sh)
    setTimeout(function(){ self.location.reload() },2000)
    return;
  }

 
 a=<m:serverExec expr='S NMB=$$^W4PRMSRV(NMB) W $$BUSY^W4KLFL(NMB)' varName='NMB' varValue='prm' />
 a=Trim(a)
 if ( a !== '0' )
  {
    MsgI("TABLEISBUSY",a)
    return;
  }

  var hnhsh=HnhSh(sh)
  var sugsh=SugSh(sh)
  //alert("sugsh="+sugsh)
  /*
  if ( !isNaN(hnhsh) )
  {
  }
  */

  if ( sugsh.indexOf("!")>-1 )
  {
    setCookie("shulh"+GetJB(),sh,1)
    var ur
    if ( sugsh.indexOf("!!!")>-1 ) ur=4
    else if ( sugsh.indexOf("!!")>-1 ) ur=3
    else ur=2
    ur=ur+""
    AskPsw(ur)
    return
  } 

  ToTables(sh)
}

function MsgError(er)
{
  MsgI("MVERROR",er)
}

function MvAllFree(sh)
{
  var prm="w4hzgsh.ClickTable1;"+sh
  a=<m:serverExec expr='S NMB=$$^W4PRMSRV(NMB) W $$MVALLFREE^W4HZGSH(NMB)' varName='NMB' varValue='prm' />
  a=Trim(a)
  //alert("a="+a)
  if ( +a < 0 )
  { 
   MsgError(a)
   return
  }

  var ord="<m:out expr='$$ORD^W4MVFROM'/>"
  //alert("ord="+ord)
  if ( a.substr(0,1) == '9' )
  {
    ord = ParseTxt(a,";",2,2)
    if ( +ord <0 )
    {
      MsgError(ord)
      return
    }
  }
  var to="w4ordvw.jsp?JB="+GetJB()+"&ORD="+ord+"&FIRST=1"
  //alert("to="+to)
  self.location.replace(to)
}

function PswOk()
{
 var sh=getCookie("shulh"+GetJB())
 setCookie("shulh"+GetJB(),"",0)
 if ( sh<1 ) return

 ToTables(sh)
}

function ToTables(sh)
{
 var prm="w4hzgsh.ClickTable1;"+sh
 a=<m:serverExec expr='S NMB=$$^W4PRMSRV(NMB) D:NMB PUT^%W1PRM("NMB",NMB),PUT^%W1PRM("LASTNMB",NMB) D SET^W4KLFL(NMB) W $$^W4HZFR(NMB)' varName='NMB' varValue='prm' />
 a=Trim(a)
 //alert("ClickTable")
 if (+a>0)
  {
   <m:if expr='$$ALL^W4MVFROM=1!($$^W4MVFROM="COPY")'>
    MsgI("MUSTBETABLEFREE")
    return;
   </m:if>

   <m:if expr='$$^W4MVFROM="COPY"'>
    {
     a1=<m:serverExec expr='S NMB=$$^W4PRMSRV(NMB) W $$COPY^W4HZGSH(NMB)' varName='NMB' varValue='prm' />
     self.location.replace("w4menu.jsp?JB="+GetJB()+"&FIRST=1")
     return
    }
   </m:if>

   <m:if expr='$G(%ARG("MZVHSB"))' > 
    var prm="w4hzgsh.ToTable-PrintBill;"+sh
    //alert("mzvhsb")
    a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$PCHSB^W4HZGSH(PRM)' varName='PRM' varValue='prm' />
    a=Trim(a)
    {
      if ( isNaN(a) ) MsgI(a)
      else if ( a > 0 )
      {
          MsgI("BILLPRINTED")
      }
      Sleep(2)
    }
    //self.location.reload()
    GoBill()
    return 
   </m:if>

   <m:if expr='$G(%ARG("MZVFIRE"))' > 
    Fire()
    return
   </m:if>


   <m:if expr='$$^W4SMALL'>
    var ord=a
    var a1=<m:serverExec expr='D PUT^%W1PRM("HZM",ORD) W $$^W4GETHZ(ORD)' varName='ORD' varValue='ord' />
    a1=Trim(a1)
    self.location.replace(ToMnSmall('1','ORD'))
    return;
   </m:if>


   if ( sh.length < 4 )
   { 
    <m:if expr='$G(@$$^W4PRM@("NOORDVW"))&($$MGR^W4KOTMLZ($$GET^%W1PRM("MLZR"))=0)&(+$$^W4MVFROM=0)' >
     if (TotOrder(a) >0 )
     {
      self.location.replace("w4menu.jsp?JB="+GetJB()+"&ORD="+a+"&FIRST=1")
      return
     }
    </m:if>
   }

   self.location.replace("w4ordvw.jsp?JB="+GetJB()+"&ORD="+a+"&FIRST=1")
   return
  }

  <m:if expr='$$ALL^W4MVFROM=2'>
    MsgI("MUSTBETABLEBUSY")
    return;
  </m:if>

  <m:if expr='$$ALL^W4MVFROM=1'> // all items --> free table
   MvAllFree(sh)
   return
  </m:if>

  <m:if expr='$$MGR^W4KOTMLZ($$GET^%W1PRM("MLZR"))'>
    TableHistory(sh)
    return;
  </m:if>

  <m:if expr='$$^W4SMALL'>
    self.location.replace(ToMnSmall('1','TFR'))
    return;
  </m:if>

  self.location.replace("w4menu.jsp?JB="+GetJB()+"&NMB="+sh+"&FIRST=1")
}

function ToMenu(sh,pc)
{
 if ( typeof pc == 'undefined' ) pc="1"
 var to="w4menu.jsp?JB="+GetJB()+"&NMB="+sh+"&FIRST=1&MVPC="+pc
 self.location.replace(to)
}

function ClickGroup(gr)
{
 //alert(gr)
 var prm="w4hzgsh.ClickGroup;"+gr
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D SETSUG^W4HZGSH(PRM) W 1' varName='PRM' varValue='prm'/>
 ShowPage()
}

function FindOrder()
{
 PutHrf("HREFLS-S",HrefWithoutFirst(self)+"&NEW=1")
 self.location.replace("w4fnd.jsp?JB="+GetJB()+"&VP=FNDORD&VZ=ORDNMB&FIRST=1")
}

function PageDown()
{
 var prm="w4hzgsh.PageDown"
 var a=<m:serverExec expr='W $$PGDN^W4HZGSH' varName='PRM' varValue='prm'/>
 //alert("a="+a)
 if (a =="END") 
  {MsgI("LASTPAGE");return }

 ShowPage()
}

function PageUp()
{
 var prm="w4hzgsh.PageUp"
 var a=<m:serverExec expr='W $$PGUP^W4HZGSH' varName='PRM' varValue='prm'/>
 a=Trim(a)
 //alert("a="+a)

 if (a =="START") 
  {MsgI("FIRSTPAGE");return }

 ShowPage()
}

function ShowPage()
{
 self.location.replace("w4hzgsh.jsp?JB="+GetJB()+"&MLZR=<m:out expr='$G(%ARG("MLZR"))' />")
}

function FreeTables()
{
 var prm="w4hzgsh.FreeTables"
 var a=<m:serverExec expr='D FREE^W4HZGSH W 1' varName='PRM' varValue='prm'/>
 //alert("a="+a)
 ShowPage()
}

function BusyTables()
{
 var prm="w4hzgsh.BusyTables"
 var a=<m:serverExec expr='D BUSY^W4HZGSH W 1' varName='PRM' varValue='prm'/>
 //alert("a="+a)
 ShowPage()
}

function AllTables()
{
 var prm="w4hzgsh.AllTables"
 var a=<m:serverExec expr='D ALL^W4HZGSH W 1' varName='PRM' varValue='prm'/>
 //alert("a="+a)
 ShowPage()
}

function TakeAwayOrders()
{
 var back=HrefWithoutFirst()
 PutHrf("HREFDLV-S",back)
 var to=DlvOrdSite()+"&DISPATH=1&TAW=1"
 self.location.replace(to)
}

function ToDlv(code)
{
  MsgI("MV2DLV")
  setTimeout('ToDlv1()',1000)
} 

function ToDlv1()
{
 var prm="w4hzgsh.ToDlv1"
 var a=<m:serverExec expr='W $$^W4TO("DLV")' varName='PRM' varValue='prm' />
 var to=OrdDetFirst()
 self.location.replace(to)
}

function GoBill()
{
 var hrf=self.location.href
 hrf=HrefWithoutPrmS(hrf,"&MZVHSB")
 hrf=HrefWithoutPrmS(hrf,"&MZVFIRE")

 <m:if expr='+$G(%ARG("MZVHSB"))=0'>
 hrf=hrf+"&MZVHSB=1"
 </m:if> 

 self.location.replace(hrf)
}

function GoFire()
{
 var hrf=self.location.href
 hrf=HrefWithoutPrmS(hrf,"&MZVHSB")
 hrf=HrefWithoutPrmS(hrf,"&MZVFIRE")

 <m:if expr='+$G(%ARG("MZVFIRE"))=1&$G(@$$^W4PRM@("ONEFIRE"))'>
  self.location.replace(hrf)
  return
 </m:if> 

 <m:if expr='+$G(%ARG("MZVFIRE"))=0'>
 hrf=hrf+"&MZVFIRE=1"
 </m:if> 

 self.location.replace(hrf)
}


function OnKeyPress(ev)
{
 var cd=ev.keyCode
 if ( cd == 0 ) cd=ev.which

 //alert("cd="+cd)
 if ( cd > 48 && cd < 58 )
 {
  var to="w4vvsh.jsp?JB="+GetJB()+"&NMB="+(cd-48)
  fr=GetId("ifrmsg") 
  fr.style.backgroundColor="white"
  fr.style.left="40%"
  fr.style.width="30%"
  fr.style.height="40%"
  fr.style.top="20%"
  fr.src=to
  fr.style.zIndex=10
  fr.style.visibility="visible"
  ProcDelay() 
 }
}

function ShowPrinters(dop)
{
 if ( typeof dop == 'undefined' ) dop=""
 noIfrHide=0;
 var fr=document.getElementById("ifr")

 var to="w4choiceprn.jsp?JB="+GetJB()+dop+"&FIRST=1"+dop
 fr.src=to

 var wd=50
 fr.style.left=((100-wd)/2)+"%"
 fr.style.width=wd+"%"
 if ( Small() ) fr.style.width="550px"
 fr.style.height="90%"
 if ( Small() ) fr.style.height="700px"
 fr.style.top="5%"
 fr.style.backgroundColor="white"
 fr.style.visibility="visible"
}

function Shaon()
{
 PutHrf("HRFCLK",HrefWithoutFirst(self))
 var to="w4clk.jsp?JB="+GetJB()+"&VP=CLK&VZ=WORKERNUMBER&FIRST=1"
 self.location.replace(to)
}


function Fire()
{
  //alert("Fire")
  <m:if expr='$$NOSHOWFIRE^W4OPT' >
   var prm="w4hzgsh.Fire"
   var a=<m:serverExec expr='D SEND2FIRE^W4OPT(1) W 1' varName='PRM' varValue='prm' />
   MsgI("FIREPRINTED")
   setTimeout('GoFire()',1000)
   return 
  </m:if>

  ShowPrinters('&FIRE=1&HZGSH=1')
}

<%@ include file="w4cred.jsp" %>

function CloseDay()
{
 var hrfm=self.location.href 
 //PutHrf('HRFM',hrfm)
 setCookie("CLSDY"+GetJB(),escape(hrfm),2)
 self.location.replace("w4clsd.jsp?JB="+GetJB()+"&FIRST=1")
}

function Exit()
{
 if ( BackHref("HREFSH") ) return;

 var a=getCookie("JUNC"+GetJB())
 setCookie("JUNC"+GetJB(),"",0)
 if ( a !== null && a !== undefined )
 {
   if ( a=='1' )
   {
     var prm="w4hzgsh.Exit" ;
     var a=<m:serverExec expr='D KILL^W4MVFROM W 1' varName='PRM' varValue='prm' />
     if ( BackHref("HRFMENU") ) return
   }
 }

 self.location.replace("w4hzgmlz.jsp?JB="+GetJB())
}

</script>

</head>

<body class= "noselect"

 <m:if expr='+$$ULAM^W4PRM=0!($$GETP^%W1PRM("OLDSHOW"))' >
 style="overflow:hidden"
 </m:if> 
 onLoad="OnLoad()" 
 onKeyPress="OnKeyPress(event)"
>

<iframe name="cwindow" id="ifrmsg" class="ifr"></iframe>
 <m:exec expr='D ^W4HZGSH' />

<iframe name="cwindow" id="ifr" class="ifr"></iframe>

</m:session>

</body> 
</html>


















































































