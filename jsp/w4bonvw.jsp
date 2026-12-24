<html>
<!-- -------------------- w4bonvw.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">

<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("W4BO")' />
</m:if>

<%@ include file="w1jbarg.jsp" %>
<%@ include file="w3dhtml.jsp" %>

<m:exec expr='S EEFROM="W4BONVW" D ^%W1ARG D:+$$BONNEW^W4PRM=0 ^W3CSS'  />

<m:if expr='$$BONNEW^W4PRM'>
<%@ include file="w4boncss.jsp" %>
</m:if>

<style>
body {
 user-select : none ;
}

.ordhd { 
  <m:out expr='$$RAD^W3CSM("20px")' />
}

.ordbody {
  <m:out expr='$$RAD^W3CSM("7px")' />
}
</style>

<script>
<%@ include file="w1proc.jsp" %>

var t,t1

var oldord=null 

function ShowRcpt(cd)
{
 var to="w4showrcpt.jsp?JB="+GetJB()+"&CD="+cd
 //OpenWindow(to)
 var hrf=HrefWithoutFirst(parent)
 PutHrf("HRFR-S",hrf)
 parent.location.replace(to)

}

function VwPeriod()
{
  <m:if expr='$$BONWND^W4PRM' >
   return 5000
  </m:if>

 return 10000
}

function VwPeriod1()
{
 return <m:out expr='+$G(@$$^W4PRM@("BONVWDLY"),20000)' />
}

function VwPeriod2()
{
 return 30000
}

function VwPeriod3()
{
 return 30000 //-- WAS 60000
}

function OnClickOrd(ord)
{
 if ( t !== null && t !== undefined ) clearTimeout(t)
 t=setTimeout("Reload()",VwPeriod3())
 SetNoRld()

 var to="w4ordvw.jsp?JB="+GetJB()+"&ORD="+ord+"&FIRST=1"
 CallIfr(to,"ifr",self,10,"94%","96%","3%","2%")
}

function ClickQn(el)
{
 if ( t !== null && t !== undefined ) clearTimeout(t)
 SetNoRld()
 //el.select() 
 el.style.backgroundColor="yellow"
 ShowKB(el.id)
}

function ShowKB(Id)
{
 var vl=GetVl(Id)
 var to="w4kb.jsp?JB="+GetJB()+"&HEAD=QUANTITY&ELID="+Id+"&BONVW=1&VL="+vl
 CallIfr(to,"ifr",self,10,"30%","80%","10%","10%")
}

function OnClick(ind,ev)
{
 if ( oldord !== null && oldord !== undefined )
 {
  oldord.style.border=""
 }
 var el=GetId("nomord"+ind)
 if ( el !== null && el !== undefined )
 {
  el.style.border="3px brown solid"
  oldord=el
 }
 var i
 var Id="ord"+ind
 var el=GetId(Id)
 //alert("el="+el)
 if ( el == null || el == undefined ) return
 var disp = el.style.display 
 //alert("disp="+disp)
 if ( disp == "none" )  
 {
   if ( t !== null && t !== undefined ) clearTimeout(t)
   t=setTimeout("Reload()",VwPeriod2())
   SetNoRld()

   var arrord=document.getElementsByName("ord")
   for ( i=0 ; i < arrord.length ; i++ )
   {
     arrord[i].style.display="none"
   }
   var crd=GetMouseXY(ev)
   var y=ParseTxt(crd,";",2,2)
   //alert("crd="+crd+"  y="+y)
   var sm=y-300
   if ( sm < 0 ) sm=0
   scrollBy(0,sm)
   el.style.display=""
   return
 }

 el.style.display="none"
}

var oldtdrd=null

function ClickReady(ind,el)
{
 //alert("ClickReady.ind="+ind)
  if ( oldtdrd !== null ) oldtdrd.style.border=""

  var prm="w4bonvw.ClickReady;"+ind+";<m:out expr='$$STATRD^W4BONVW'/>"
  //alert("prm="+prm)
  var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$CLICKREADY^W4BONVW(PRM)' varName='PRM' varValue='prm' />
  a=Trim(a)
  //alert("a="+a)

  if ( a == 'CONFIRMNRD' ) // --> TO NOT READY
  {
   var tdrd=GetId("tdrd"+ind)
   if ( tdrd !== null && tdrd !== undefined )
   {
    tdrd.style.border="2px brown solid"
    oldtdrd=tdrd
   } 
   var cnf=confirm(Txt4Msg("AREYOUSURESTATUSNOTREADY"))   
   if ( !cnf ) return
   prm="w4bonvw.ClickReady;"+ind+";1;1"
   a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$CLICKREADY^W4BONVW(PRM)' varName='PRM' varValue='prm' />
  }

  if ( a == 'CONFIRMRD' ) // --> TO READY 
  {
   var cnf=true
   var mqn=""

   <m:if expr='$$VVMSK^W4PRM'>
    //alert("ind="+ind)
    var t=GetId("tblord"+ind) 
    if ( t !== null && t !== undefined )
    {
      var i,Id,hzsh,qnid,mqn
  
      for ( i=0 ; i < t.rows.length ; i++ )
      {
        Id=t.rows[i].id
        hzsh=Id.substr(5)
        qn=GetVl("qn"+hzsh)
        mqn=mqn+hzsh+"^"+qn+"|"
        //alert("i="+i+"  mqn="+mqn)
      }
      mqn=mqn.substr(0,mqn.length-1)
    }
  
   </m:if>

   prm="w4bonvw.ClickReady;"+ind+";0;1;"+mqn
   //alert("prm="+prm)
   a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$CLICKREADY^W4BONVW(PRM)' varName='PRM' varValue='prm' />
  }

   var lbid="lbready"+ind
   var lb=GetId(lbid)
   if ( lb !== null && lb !== undefined )
   {
     lb.innerHTML='<img src="w4bonrndfull.png" class="roundsize" />'
   }
   var hrf=self.location.href
   hrf=HrefWithoutPrmS(hrf,"&ORD") 
   self.location.replace(hrf)

   parent.hd.PbtReload()
  
   return
}

function ClickItReady(ind,el)
{
  var tdrd=GetId("tditrd"+ind)

  var prm="w4bonvw.ClickItReady;"+ind+";"+el.checked
 
  //alert("ClickItReady.prm="+prm)
  var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$CLICKITREADY^W4BONVW(PRM)' varName='PRM' varValue='prm' />
  //alert("a="+a)
  a=Trim(a)

  var phd=parent.hd
  if ( phd !== null && phd !== undefined )
  {
    phd.Show()
  }
  else
  {
   Reload()
  } 

  return
}

function MrqMsg(a)
{
 var phd=parent.hd

 if ( phd !== null && phd !== undefined )
 {
  var el=GetId("mrq",phd)
  if ( el == null || el == undefined ) return

  if ( a.length > 0 )
  {
   var st='<m:out expr='$$MSGORD^W4BONVW' />'
    el.innerHTML=st
  }

  if ( a.length == 0 )
  {
    el.innerHTML=""
  }
 }// -- phd !== null
}

function CheckNewOrders(cur)
{
 if ( typeof cur == undefined ) cur=""

 var prm="w4bonvw.CheckNewOrders;"+cur
 //alert("CheckNewOrders.prm="+prm)
 var a=<m:serverExec expr='N A S PRM=$$^W4PRMSRV(PRM) S A=$$NEWORDS^W4BONVW(PRM) S:A="" A="<PUSTO>" W A' varName='PRM' varValue='prm' />
 a=Trim(a)
 if ( a == "<PUSTO>" ) a=""
 //alert("CheckNewOrders.a="+a+" JB="+GetJB())

 if ( +a > 0 )  // ------- NEW ORDERS
 {
    //MrqMsg(a)
    //setTimeout('MrqMsg("")',3000)
    //alert("Beep")

    setCookie("IFRDOP"+GetJB(),"",0) // -- 25.08.24
    setCookie("BEEP"+GetJB(),"1",1)
    Beep(1200,580,100) // -- 19/03/22
    var proc="CheckNewOrders('"+cur+"')"
    if (t1 !== null) clearTimeout(t1)
    t1=setTimeout(proc,3000)
    Reload()
    return
 }// ---- END NEW ORDERS

 var proc="CheckNewOrders('"+cur+"')"
 if (t1 !== null) clearTimeout(t1)
 t1=setTimeout(proc,3000)

}
 
function OnScroll(k)
{
  var arrdiv=document.getElementsByName("divwnd")
  var top=arrdiv[k-1].scrollTop
  if ( top == null || top == undefined ) return
  //alert("top="+top)
  setCookie("SCROLL"+GetJB()+"-"+k,top,1)
} 

var bigwnd 
var openord 
function BigScr(Ind)
{
 CycReload()

 var wd=InnerWidth(self)*.3
 <m:if expr='$$1024^W4WDSCR'>
  wd=wd*1.25
 </m:if>

 var hg=InnerHeight(self)*.9
 var Left=(InnerWidth(self)-wd)*.5
 var Top="10px" //(InnerHeight(self)-hg)*.5
 var to="w4bonvw.jsp?JB="+GetJB()+"&IND="+Ind+"&BIG=1"

 dhtmlfr=dhtmlwindow.open('order', 'iframe', to,'Show Order','width='+wd+',height='+hg+',left='+Left+',top='+Top+',resize=0,scrolling=0','recal');
 //dhtmlfr.onclose=function () { CloseBigOrder() }
}

function CloseBigScr()
{
  var src=GetId("srcord",parent.parent.hd)
  if ( src !== null && src !== undefined ) src.value=""

  var p=parent
  var hrf=p.location.href
  hrf=HrefWithoutPrmS(hrf,"&ORD") 
  hrf=HrefWithoutPrmS(hrf,"&BIG") 
  p.location.replace(hrf)
 
  CycReload()
}

function Reload(wnd)
{
 if (typeof wnd == 'undefined' ) wnd=self
 //alert("Reload")
 SaveScrollY(self,"BONVW")

 var hrf=wnd.location.href
 wnd.location.replace(hrf)

 parent.hd.PbtReload() 

}

function CycReload()
{
 if ( t !== null && t !== undefined ) clearTimeout(t)

 <m:if expr='$$PAPJ^W4PRM&$G(%ARG("READY"))'>
  setTimeout(function(){
   var elnotready=GetId("chknotready",parent.hd);
   //console.log("elnotready="+elnotready)
   if (elnotready) parent.hd.ClickKindShow(elnotready);
  },30000)
  return
 </m:if>
 
 var ifrvis=getCookie("IFRDOP"+GetJB())
 var dly=VwPeriod1()

 if ( ifrvis == '1' ) dly=VwPeriod3() 
 if ( ifrvis == '2' ) dly=VwPeriod3()*2 

 t=setTimeout("Reload()",dly )
}

function SetNoRld()
{
  setCookie("NORLD"+GetJB(),"1",1)
}

function ClearNoRld()
{
  setCookie("NORLD"+GetJB(),"",0)
}

var dhtmlfr

function ItCnc()
{
 var wd=InnerWidth(self)*.3
 var hg=InnerHeight(self)*.9
 var Left=(InnerWidth(self)-wd)*.5
 var Top=(InnerHeight(self)-hg)*.5
 var to="w4itcnc.jsp?JB="+GetJB()
 dhtmlfr=dhtmlwindow.open('conc', 'iframe', to,'Concentration','width='+wd+',height='+hg+',left='+Left+',top='+Top+',resize=0,scrolling=1','recal');
}

function ItCncClose()
{
  if ( dhtmlfr == undefined || dhtmlfr == null ) return
  dhtmlwindow.close(dhtmlfr)
}

function MoveOrds(sh)
{
 var prm="w4bonvw.MoveOrds;"+sh
 //alert("MoveOrds.prm="+prm)
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$MVORDS^W4BONNEW(PRM)' varName='PRM' varValue='prm' />
 self.location.reload()

 parent.hd.PbtReload()
}

function CloseBigOrder()
{
  //parent.parent.hd.CloseDefOrder()
  parent.ifrHide('MUST','ifr')
}

function ShowFullOrd(ord)
{
 //var to="w4ordvw.jsp?JB="+GetJB()+"&ORD="+ord+"&VIEW=2&FIRST=1&OPNWND=1"
 //OpenWindow(to)
 var hrf=HrefWithoutFirst(parent)
 PutHrf("HRF-S",hrf)
 var to="w4ordvw.jsp?JB="+GetJB()+"&ORD="+ord+"&VIEW=2&FIRST=1&OPNWND=2"
 parent.location.replace(to)
  
}

function BtnReload()
{
  var hrf=HrefWithoutFirst(self)
  self.location.replace(hrf)
}

function OnLoad()
{
 CycReload()
 ClearNoRld()
 setCookie("IFRDOP"+GetJB(),"",0)

 var bp=getCookie("BEEP"+GetJB())
 if ( bp !== null && bp !== undefined ) 
 {
   if ( bp == "1" ) Beep(1200,580,100)
   setCookie("BEEP"+GetJB(),"",0)
 } 

 var prm="w4bonvw.OnLoad"
 var curprn=<m:serverExec expr='N A S A=$$CURPRN^W4BONVW S:A="" A=0 W A' varName='PRM' varValue='prm' />

 CheckNewOrders(curprn)

 //alert("SetScroll")
 SetScrollY("BONVW")

 var arrdiv=document.getElementsByName("divwnd")
 var topdiv
 var arrl=arrdiv.length
 for ( var i=0 ; i<arrl ; i++ )
 {
   topdiv=getCookie("SCROLL"+GetJB()+"-"+(i+1))
   //alert("topdiv-"+i+" = "+topdiv)
   if ( topdiv !== null && topdiv !== undefined ) 
   { arrdiv[i].scrollTop=topdiv }
 }

 <m:if expr='$G(%ARG("ORD"))&(+$$BONNEW^W4PRM=0)'>
  var prm="w4bonvw.OnLoad;<m:out expr='$G(%ARG("ORD"))' />;<m:out expr='$G(%ARG("CURPRN"))' />;"
  var Ind=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) S PRM=$$ORDYOM^W4BONWND(PRM) N A S A=$$GETIND^W4BONVW(PRM) S:A="" A="<PUSTO>" W A' varName='PRM' varValue='prm' />
  Ind=Trim(Ind)
  //alert("Ind="+Ind)
  BigScr(Ind)
 </m:if>

  var wd=screen.availWidth
  var hg=InnerHeight()
  var prm="w4bonhd.OnLoad;"+wd+";"+hg
  var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D PUT^%W1PRM("WDSCR",PRM) W JB' varName='PRM' varValue='prm' />

  var pbt=parent.bt
  if ( pbt !== null && pbt !== undefined )
  { pbt.location.reload() }
}

</script>

</head>

<body onLoad="OnLoad()" 
 <m:if expr='$G(@$$^W4PRM@("BONBG"))=""'>
 <m:if expr='+$$BONNEW^W4PRM=0'>
  <m:if expr='$L($$CLRBONHD^W4PRM)&$L($$CLRBONBD^W4PRM)' >
   style="<m:out expr='$$GRAD^W3CSM($$CLRBONHD^W4PRM,$$CLRBONBD^W4PRM)'/>"
  </m:if>
 </m:if>

 <m:if expr='+$$BONNEW^W4PRM&(+$$PAPJ^W4PRM=0)'>
   style="<m:out expr='$$GRAD^W3CSM("#0000000","#504F51")'/>"
 </m:if>

 <m:if expr='+$$BONNEW^W4PRM&(+$G(%ARG("BIG"))=0)&(+$$PAPJ^W4PRM)'>
  style="height:100%;width:101%;background:url('w4bonbd<m:out expr='$S($$1024^W4WDSCR:"24",1:"")' />.png');overflow:hidden"
 </m:if>
 </m:if>

 <m:if expr='$L($G(@$$^W4PRM@("BONBG")))'>
  style="background-color:<m:out expr='@$$^W4PRM@("BONBG")' />"
 </m:if>
>

 <m:exec expr='D ^W4BONVW' />

<iframe name="cwindow" id="ifr" class="ifr"></iframe>

<m:if expr='+$$BONNEW^W4PRM' >
 <iframe id="ifrdop" style="visibility:hidden"></iframe>
</m:if>
</body>
</m:session>
</html>

