<HTML>
<meta charset="utf-8">

<!-- -------------------- w4bonhd.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<m:exec expr='D ^%W1ARG D:+$$BONNEW^W4PRM=0 ^W3CSS,^W4CSS' />

<style>
select { border-radius:5px } 
</style>

<%@ include file="w4boncss.jsp" %>

<script>

<%@ include file="w1procg.jsp" %>
<%@ include file="w4digit.jsp" %>

function CloseMenu()
{
  var prm="CloseMenu0"
  var a=<m:serverExec expr='W +$$GETP^%W1PRM("FULLFAST")' varName='PRM' varValue='prm' />
  if ( a == '1' )
  {
   var prm="CloseMenu"
   var a=<m:serverExec expr='D PUT^%W1PRM("FULLFAST",0) D PUT^%W1PRM("CDKV",0) W 1' varName='PRM' varValue='prm' />
   var hrf="w4bon.jsp?JB="+GetJB()+"&SHORT=1&MENU=1"
   //alert("hrf="+hrf)
   parent.location.replace(hrf)
   return
  }

  BackHref("HRFBON",parent)
}

function ToItem(cdkv)
{
 var prm=""
 var a=<m:serverExec expr='D PUT^%W1PRM("FULLFAST",1) D KILL^%W1PRM("SUBGR") D UR2^W4HZPRTN W 1' varName='PRM' varValue='prm' />
 var to="w4hzprtn.jsp?JB="+GetJB()+"&CDKV="+cdkv+"&FIRST=1"
 parent.vw.location.replace(to)
}

function Min()
{
 var hrf=parent.location.href
 hrf=HrefWithoutPrmS(hrf,"&SHORT")
 hrf=HrefWithoutPrmS(hrf,"&FIRST")
 hrf=hrf+"&SHORT=1"
 parent.location.replace(hrf)
}

function Max()
{
 var hrf=parent.location.href
 hrf=HrefWithoutPrmS(hrf,"&SHORT")
 hrf=HrefWithoutPrmS(hrf,"&FIRST")
 hrf=hrf
 parent.location.replace(hrf)
}

function ClickPrn(curprn)
{
 var dop=Dop()
 dop=HrefWithoutPrmS(dop,"&CURPRN")
 dop=HrefWithoutPrmS(dop,"&ORD")
 dop=HrefWithoutPrmS(dop,"&READY")
 dop=HrefWithoutPrmS(dop,"&NORDYIT")
 dop=HrefWithoutPrmS(dop,"&CONC")
 
 dop=dop+"&READY=0"
 dop=dop+"&CURPRN="+curprn
 //alert("ClickPrn=.dop"+dop)

 var hrfhd=self.location.href
 hrfhd=ParseTxt(hrfhd,"?",1,1)+"?JB="+GetJB()+dop
 self.location.replace(hrfhd)

 var hrfvw=parent.vw.location.href
 hrfvw=ParseTxt(hrfvw,"?",1,1)+"?JB="+GetJB()+dop
 parent.vw.location.replace(hrfvw)

 PbtReload()
}

function ClickKindShow(el)
{
 var hrfhd=self.location.href
 hrfhd=ParseTxt(hrfhd,"?",1,1)+"?JB="+GetJB()
 var hrfvw=parent.vw.location.href
 
 if ( GetVl("chkmenu") == '1' && el.id == "chkmenu" ) 
 {
  var hrf=parent.location.href
  PutHrf("HRFBON",hrf)
  hrf=ParseTxt(hrf,"?",1,1)+"?JB="+GetJB()+"&SHORT=1&MENU=1"
  parent.location.replace(hrf)
  return
 }
 
 var READY
 if ( GetVl("chkready") == '1' && el.id == "chkready" ) 
 {
   READY=1
 }
 else READY=0
 
 var NORDYIT=0
 //alert("nordyit="+GetVl("chknordyit")) 
 if ( GetVl("chknordyit") == '1' ) 
 {
   NORDYIT=1
 }

 var prm="w4bonhd.ClickKindShow"
 var a=<m:serverExec expr='D KILL^%W1PRM("ARRBCK"),KILL^%W1PRM("STARTORD") W 1' varName='PRM' varValue='prm' />

 var dop="&READY="+READY+"&ORD="+Ord()+"&CURPRN=<m:out expr='$G(%ARG("CURPRN"))' />"
 dop=dop+"&FIRE="+GetVl("chkfire")+"&OPENALL="+GetVl("chkopenall")+"&NORDYIT="+NORDYIT
 dop=dop+"&BIGSHOW=<m:out expr='$G(%ARG("BIGSHOW"))' />"
 dop=dop+"&SHORT=<m:out expr='$G(%ARG("SHORT"))' />"

 var waiter=ParseTxt(hrfvw,"&WAITER=",2,2)
 waiter=ParseTxt(waiter,"&",1,1)

 var group=ParseTxt(hrfvw,"&GROUP=",2,2)
 group=ParseTxt(group,"&",1,1)

 var conc=ParseTxt(hrfvw,"&CONC=",2,2)
 conc=ParseTxt(conc,"&",1,1)

 dop=dop+"&WAITER="+waiter
 dop=dop+"&GROUP="+group
 dop=dop+"&CONC="+conc
 //alert("dop="+dop)

 hrfhd=hrfhd+dop
 self.location.replace(hrfhd)

 var hrfvw=parent.vw.location.href
 hrfvw=ParseTxt(hrfvw,"?",1,1)+"?JB="+GetJB()+dop
 //alert("hrfvw="+hrfvw)
 parent.vw.location.replace(hrfvw)

 PbtReload() 
}

function ClickObj(el)
{
 //alert("ClickObj")
 var tb=GetId("tblselobj")
 tb.style.left='<m:out expr='$$LEFTOBJLIST^W4BONHD' />px'
 tb.style.top='<m:out expr='$S($$1024^W4WDSCR:12,1:12)' />px'
 tb.style.width='<m:out expr='$S($$1024^W4WDSCR:94,1:110)' />px'
 tb.style.zIndex=100
 tb.style.display="block"
}

function Ord()
{
  var ord=GetVl("srcord")
  <m:if expr='$$BONNEW^W4PRM'>
   ord=GetNumHTML('tdobjnum')
  </m:if>

 return ord
}

function ClickObjStr(obj)
{
 if ( typeof obj == 'undefined' ) obj=0

 var tb=GetId("tblselobj")
 var tdobj=GetId("tdobjname")
 var st01=tb.rows[0].cells[1]
 var st11=tb.rows[1].cells[1]

 var prm="w4bonhd .ClickObjStr;"+obj

 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D PUT^%W1PRM("OBJ",PRM) W $$OBJNAME^W4BONHD' varName='PRM' varValue='prm' /> 
 tdobj.innerHTML=a
 
 a=<m:serverExec expr='W $$SHOWOBJLIST^W4BONHD' varName='PRM' varValue='prm' /> 
 GetId("divobjlist").innerHTML=a

 tb.style.display="none"
}

function Dop(showtable)
{
  var ord=Ord()
  if ( showtable == '1' && ord.length > 0 && ord.substr(0,1) !=="T" ) ord="T"+ord

  var dop="&ORD="+ord

  var READY='<m:out expr='$G(%ARG("READY"))' />'
  var NORDYIT='<m:out expr='$G(%ARG("NORDYIT"))' />'
  
  if ( !isNaN(ord) )
  { 
   if ( +ord > 0 )
   {
    READY=2
   }
  }

  dop=dop+"&READY="+READY+"&CURPRN=<m:out expr='$G(%ARG("CURPRN"))' />"
  dop=dop+"&NORDYIT="+NORDYIT
  dop=dop+"&BIGSHOW=<m:out expr='$G(%ARG("BIGSHOW"))' />"

  <m:if expr='+$$BONWND^W4PRM=0'>
   dop=dop+"&OPENALL=<m:out expr='$G(%ARG("OPENALL"))' />&FIRE=<m:out expr='$G(%ARG("FIRE"))' />"
  </m:if>

  <m:if expr='+$$BONWND^W4PRM'>
   dop=dop+"&WAITER=<m:out expr='$G(%ARG("WAITER"))' />"
   dop=dop+"&GROUP=<m:out expr='$G(%ARG("GROUP"))' />"
   dop=dop+"&SHORT=<m:out expr='$G(%ARG("SHORT"))' />"
   dop=dop+"&CONC=<m:out expr='$G(%ARG("CONC"))' />"
  </m:if>
  return dop
}

function ShowDop(hist)
{
 var to="w4bondop.jsp?JB="+GetJB() 
 if ( typeof hist == 'undefined' ) hist=""
 to=to+"&HIST="+hist

 var ihg=InnerHeight(parent.vw)
 var iwd=InnerWidth(parent.vw)
 var hg=ihg
 var kf=0.23
 <m:if expr='+$$1024^W4WDSCR=0' > 
  kf=0.18
 </m:if>
 var wd=(kf*iwd)+"px"
 var left=0
 var top=0

 fr=GetId("ifrdop",parent.vw)
 fr.src=to
 fr.style.position="absolute"
 fr.style.zIndex=100
 fr.style.top=top
 fr.style.left=left
 fr.style.width=wd
 fr.style.height=hg
 fr.style.backgroundColor="rgba( 255 , 255 , 255 , 1)"

 fr.style.visibility="visible"
 setCookie("IFRDOP"+GetJB(),"1",1)

 GetId("divhd").readOnly=true
 GetId("divhd").disabled=true
} 

function Show4Waiter()
{
 var hrfbd=parent.vw.location.href
 hrfbd=HrefWithoutPrmS(hrfbd,"&WAITER")
 hrfbd=hrfbd+"&WAITER="+GetVl("waiter")

 parent.vw.location.replace(hrfbd)

 PbtReload()
}

function Show4Group()
{
 var hrfbd=parent.vw.location.href
 hrfbd=HrefWithoutPrmS(hrfbd,"&GROUP")
 hrfbd=hrfbd+"&GROUP="+GetVl("group")
 parent.vw.location.replace(hrfbd)

 PbtReload()
}

function ClickNum(i,to)
{
 //alert("to="+to)
 var a=GetNumHTML(to)
 //alert("a="+a)
 a=a+i
 GetId(to).innerHTML=a
}

function ClickDel(to)
{
 //alert("to="+to)
 var a=GetNumHTML(to)+""
 //alert("a="+a)
 if (a.length == 0 ) return
 a=a.substr(0,a.length-1)
 //alert("a1="+a)
 GetId(to).innerHTML=a
}

function ClickC(to)
{
 a=""
 GetId(to).innerHTML=a
 Show()
}

function ShowDefOrder()
{
 var prm="ShowDefOrder"
 var Obj=<m:serverExec expr='W +$$GETP^%W1PRM("OBJ")' varName='PRM' varValue='prm' /> 
 Show(Obj)
}

function CloseDefOrder()
{ 
  ClickC("tdobjnum")
  ShowDefOrder()
}

function PbtReload()
{
  var pbt=parent.bt
  if ( pbt !==null && pbt !== undefined )
  {
    setTimeout("parent.bt.location.reload()",300)
  }
}

function Show(showtable)
{
  SaveScrollY(parent.vw,"BONVW")
  if ( typeof showtable == 'undefined' ) showtable=""

  var hrfvw=parent.vw.location.href
  hrfvw=ParseTxt(hrfvw,"?",1,1)+"?JB="+GetJB()+Dop(showtable)
  //alert("hrfvw="+hrfvw)
  parent.vw.location.replace(hrfvw)

  PbtReload()
}

function BigShow(big)
{
 var pvw=parent.vw
 if ( pvw == null || pvw == undefined ) return
 var hrf=pvw.location.href
 hrf=HrefWithoutPrmS(hrf,"&BIG")
 hrf=HrefWithoutPrmS(hrf,"&ORD")
 hrf=HrefWithoutPrmS(hrf,"&BIGSHOW")
 hrf=hrf+"&BIGSHOW="+big
 pvw.location.replace(hrf)
 
 hrf=self.location.href
 hrf=HrefWithoutPrmS(hrf,"&ORD")
 hrf=HrefWithoutPrmS(hrf,"&BIGSHOW")
 hrf=hrf+"&BIGSHOW="+big
 self.location.replace(hrf)

PbtReload()
}

function ItCnc()
{
 var ifrbd=GetId("ifr",parent.vw)
 var to="w4itcnc.jsp?JB="+GetJB()+"&FIRST=1"
 
 CallIfr(to,"ifr",parent.vw,10,"30%","90%","35%","5%")

 //parent.vw.ItCnc()
}

function HdShow(full)
{
  var hrf=parent.location.href
  hrf=HrefWithoutPrmS(hrf,"&SHORT")
  hrf=hrf+"&SHORT="+full
  parent.location.replace(hrf)
}

function Close()
{
  parent.close()
}

function Shaon()
{
  var Clock=new Date()
  var hr=Clock.getHours()+""
  if ( hr.length < 2) hr="0"+hr
  var mn=Clock.getMinutes()+""
  if ( mn.length < 2) mn="0"+mn
  var sc=Clock.getSeconds()+""
  //alert("sc="+sc+"  sc.length="+sc.length)
  if ( sc.length < 2) sc="0"+sc

  var clock=hr+":"+mn+":"+sc
  //alert("clock="+clock) 
  GetId("shaon").innerHTML=clock

  <m:if expr='$G(@$$^W4PRM@("BONHDRLD"))' >
  var hrf=parent.vw.location.href
  if ( hrf.indexOf("?") < 0 )
  {
    hrf=hrf+"?JB="+GetJB()
  }
  parent.vw.location.replace(hrf)
  </m:if>


  setTimeout("Shaon()",10000)
}

function OnLoad()
{
 var wd=screen.availWidth
 var prm="w4bonhd.OnLoad;"+wd
 var a=<m:serverExec expr='N A S A=+$$GETP^%W1PRM("WDSCR") S PRM=$$^W4PRMSRV(PRM) D PUT^%W1PRM("WDSCR",PRM) W A' varName='PRM' varValue='prm' />
 a=Trim(a)
 //alert("a="+a)
 if ( a == '0' )
 {
   var hrf=self.location.href
   //alert("hrfhd="+hrf)
   if ( hrf.indexOf("?") < 0 )
   {
     hrf=hrf+"?JB="+GetJB()
   }
   self.location.replace(hrf)

   hrf=parent.vw.location.href
   //alert("hrfvw="+hrf)
   if ( hrf.indexOf("?") < 0 )
   {
     hrf=hrf+"?JB="+GetJB()
   }

   var hrf0=ParseTxt(hrf,"?",1,1)
   if ( hrf0.indexOf("blank")> -1 || hrf0 =="" )
   {
    hrf="w4bonvw.jsp?JB=<m:out expr='+$G(JB)' />"
   }

   hrf=HrefWithoutPrmS(hrf,"&SHOW")
   hrf=HrefWithoutPrmS(hrf,"&FIRST")
   hrf=hrf+"&SHOW=1&FIRST=<m:out expr='+$G(%ARG("FIRST"))' />"

   parent.vw.location.replace(hrf)

   PbtReload()
 }

}
</script>
</head>

<body onLoad="OnLoad()"
 <m:if expr='$L($$CLRBONHD^W4PRM)' >
   style="<m:out expr='$$GRAD^W3CSM($$CLRBONHD^W4PRM,$$CLRBONHD^W4PRM)'/>"
 </m:if>
>
<m:if expr='+$G(%ARG("MENU"))=0'>
 <div id="divhd" align="center" dir="<m:out expr='$$^%W1DIR' />" >
  <m:exec expr='D INIT^W4BONVW,PRNLST^W4BONVW($$CURPRN^W4BONVW,+$G(%ARG("READY"))),KOT^W4BONVW' />
 </div>
 <script>
  Shaon()
 </script>
</m:if>

<m:if expr='+$G(%ARG("MENU"))'>
 <div id="divhd" align="center" dir="<m:out expr='$$^%W1DIR' />" style="position:absolute;top:1px;width:100%" >
  <m:exec expr='D HDMENU^W4BONHD' />
 </div>
</m:if>

 <iframe name="cwindow" id="ifr" style="visibility:hidden" ></iframe>
</m:session>
</body>
</html>


















































































































































































