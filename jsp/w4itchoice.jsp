<!--  --------------------- w4itchoice.jsp ------------ -->
<%@ include file="w4addmenu.jsp" %>

function ShowReceipt(cd)
{
 var to="w4showrcpt.jsp?JB="+GetJB()+"&CD="+cd+"&OPNWND=1"
 OpenWindow(to)
}

function ClrTxt(txt)
{
  var nm=ParseTxt(txt,"~",3,3)
  nm=nm.replace(/\\/g,"\/")
  nm=ClWeb(nm) // --- 29/12/21
  nm=nm.replace(/%5C/g,"%2F")
  nm=nm.replace(/%5c/g,"%2F")
  txt=ParseTxt(txt,"~",1,2)+"~"+nm+"~"+ParseTxt(txt,"~",4,15)
  return txt
}

function Protect(prm)
{ 
 setCookie("PROTECT"+GetJB(),prm,1)
 var to="w4chkpsw.jsp?JB="+GetJB()
 var win=self

 <m:if expr='+$$GRITVW^W4PRM'> 
  win=POrd()
 </m:if>

 CallIfr(to,'ifr',win)

}

function NewOrdLine(jb,txt)
{
 var t=GetId("TblOrd",POrd())
 var last=t.rows.length
 //alert("NewOrdLine-1")

 <%@ include file="w4mvc3.jsp" %>

 var prm="w4itchoice.NewOrdLine0;"+txt
 //alert("prm="+prm)

 <m:if expr='$D(@$$^W4GL("W4MVC4"))>9' >
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) S A=$$SQN4^W4HZORD(PRM) S:A="" A="<PUSTO>" W A' varName='PRM' varValue='prm' /> 
 //alert("a="+a)

 if ( a.indexOf("MAX:") > -1 )
 {
   var max=ParseTxt(a,":",2,2)   
   var nm=ParseTxt(a,":",4)
   MsgA("MAXITEMSINORD",nm+"<>"+max)
   return
 }
 </m:if>

 <m:if expr='$D(@$$^W4GL("W4MVC5"))>9' >
  var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) S A=$$SQN5^W4HZORD(PRM) S:A="" A="<PUSTO>" W A' varName='PRM' varValue='prm' /> 
  a=Trim(a)
  //alert("a="+a)
  if ( a.indexOf("MH:") > -1 )
  {
   var mh=ParseTxt(a,":",2,2)
   txt=ParseTxt(txt,"~",1,3)+"~"+mh+"~"+ParseTxt(txt,"~",5,20)
  }
 </m:if>

 var prm="w4itchoice.NewOrdLine;"+txt
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) S PRM=$$LASTI0^W3HZMST(JB)_"^0^"_PRM S A=$$TDINS^W4HZORD(PRM) S:A="" A="<PUSTO>" W A' varName='PRM' varValue='prm' /> 
 a=Trim(a)
 if ( a == "<PUSTO>" ) a=""
 var sh=ParseTxt(a,"<>",1,1)
 var getsum=ParseTxt(a,"<>",2,2)
 a=ParseTxt(a,"<>",3,120)

 var tr=t.insertRow(last)
 tr.id="LV0"+sh

 //alert("a="+a)
 tr.innerHTML=a

 POrd().ScrollDown(true,getsum)
 //alert("scroll")
}

function OrdShow(jb,nmb,txt,el,weight) // --- Click on item without addons
 {
  <m:if expr='+$$GETP^%W1PRM("SHOWRCPT")'>
   var cd=ParseTxt(txt,"~",2,2)
   txt=ClrTxt(txt)
   ShowReceipt(cd)
   return
  </m:if>

  //alert("OrdShow")
  if ( IfrOrdVis() ) { Beep(); return }
  if ( IfrQnVis() ) { Beep(); return }

  if ( typeof weight == 'undefined' ) weight=""
  //alert("weight="+weight) 
  var a,prm,i,to
  var rld=false

  KillScrY()

  var ur=Ur()
  if ( isNaN(ur) ) ur = RestUr()

  //alert("OrdShow: ur="+ur)
  if (UrComment(ur)) return ;

  setCookie("NOEDIT"+GetJB(),"",0)
  setCookie("BGUR"+GetJB(),"",0)

  var cd=ParseTxt(txt,"~",2,2)
  txt=ClrTxt(txt)
  var prc=ParseTxt(txt,"~",4,4)
  var qn=ParseTxt(txt,"~",5,5)
  if (cd.indexOf("-") < 0 && qn== "" )
  {
    txt=ParseTxt(txt,"~",1,4)+"~1~"+ParseTxt(txt,"~",6,20)
  }
  //alert("w4itchoice.OrdShow.cd="+cd+"  prc="+prc + " ur="+ur)

  prm="w4hzprtn.OrdShow;"+txt

  if ( parseInt(ur) == 2 || parseInt(ur) == 4 )
  {
   if ( weight == '1' )
   {
    <m:if expr='$$MSGWGT^W4PRM'>
     MsgIfr(POrd(),"ifrmsg","PUTITEM2WEIGHT")
    </m:if>
   }

   //alert("OrdShow.prm="+prm)
   a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$^W4STADD(PRM)' varName='PRM' varValue='prm' />
   a=Trim(a)

   //alert("w4itchoice.OrdShow.a="+a)

   if ( a == "DESERT" ) 
   {
     RestoranDesert()
     return
   }

   if ( RemaindError(a) )
   {
    setTimeout(function(){ self.location.reload() },4000)
    return
   } 

   var itra=ItemEnd(cd)
   var elend=GetId("itend"+cd)
   if ( itra !== "NO" && elend !== null && elend !== undefined )
   {
    elend.innerHTML="["+itra+"]"
   }
 
  }  //-- if ( parseInt(ur) == 2 || parseInt(ur) == 4 )

  if ( Small() )
  {
   prm="w4hzprtn.OrdShow;"+cd
   //alert("Small.prm="+prm)
   var qnq=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) N A S A=$$QNHIST^W4HZPRTN(PRM) S:A="" A="<PUSTO>" W A' varName='PRM' varValue='prm' />

   //alert("qnq="+qnq)
   if ( qnq == "<PUSTO>" ) qnq=""
   
   GetId("qnp"+cd).innerHTML=qnq

   var phd=parent.hd
   if ( parseInt(ur) == 4 ) phd = parent.parent.hd

   var hrf=phd.location.href
   //alert("hrf="+hrf)
   if ( hrf.indexOf("w4smallhd.jsp") < 0 && parseInt(ur) == 2 )  
   {
    var to='w4smallhd.jsp?JB='+jb
    phd.location.replace(to)
   }
   return
  } // ---------------------------------- Small()

  //alert("ur2="+ur)
  if ( !AIN() && +parseInt(ur) < 3 )
  {
   //alert("cd="+cd)
   if ( DelimGr(cd) ) // -- ?
   {
     //alert("DelimGr") 
     AskTime('NEW')
     return
   }

   <m:if expr='$$VLDTIME^W4MVC11' >
    prm="w4itchoice.OrdShow;"+txt 
    //alert("prm="+prm)
    var us11=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$US^W4SET11(PRM)' varName='PRM' varValue='prm' />
    if ( us11 == "NOIT4SALE11" )
    {
      MsgA(us11)
      return
    }

    //alert("OrdShow.us11="+us11)
    if ( ParseTxt(us11,";",1,1) > 0 )
    { 
     AskSale11(a,txt,us11)
     return
    } 
   </m:if>

   if ( VarPrice(cd) ) 
   {
     AskPrice()
     return
   }
   
  } // ---  if ( !AIN() && +parseInt(ur) < 3 )

  var t=GetId("TblOrd",POrd())
  var newln=getCookie("NEWLINES"+GetJB())
  if( newln == undefined || newln == null ) newln=""
  if ( newln == "" )
  {
   setCookie("NEWLINES"+GetJB(),"1",1)
  }

  var prm="w4itchoice.OrdShow"
  var first=<m:serverExec expr='W +$O(@$$^W4TMPORD@(9999),-1)' varName='PRM' varValue='prm' />

  <m:if expr='$D(@$$^W4GL("W4MVC5"))>9'>
   if ( first == 1 )
   {
    while (t.rows.length > 1)
    {
     t.deleteRow(1);
    }
   }

   NewOrdLine(jb,txt)
   if ( first < 3 ) FrameOrdReload()
  </m:if>

 <m:if expr='$D(@$$^W4GL("W4MVC5"))<10'>
  if ( +a !== 1 || AIN() || weight == '1' || parseInt(ur) > 2 || +first < 3 ) { FrameOrdReload()} // -- RELOAD ORDER
  else
  {
   NewOrdLine(jb,txt)
  }
 </m:if>

  <m:if expr='$$SUPER^W3PRM'>
   var scan=getCookie("SCANER"+GetJB())
   //alert("scan="+scan)
   setCookie("SCANER"+GetJB(),"",0) 
   if ( scan == '1' )
   {
    var to="w4hztfr.jsp?JB="+GetJB()+"&FIRST=1"
    var prm=""
    var aa=<m:serverExec expr='D PUT^%W1PRM("SCANER",1) W 1' varName='PRM' varValue='prm' /> 
    self.location.replace(to)
    PBot().location.reload()
   }
  </m:if>

  if ( +a == 2 ) { ShowCmnt(jb,txt); return  } // ---- P1EZH(CD)

  if ( el !== null && el !== undefined )
   {
     SetCurColor(el,cd)

     var prm="w4hzprtn.OrdShow;"+cd
     var oldcd=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) N A S A=$G(@$$^W4MAIN("TMPQN")@("CUR")) S @$$^W4MAIN("TMPQN")@("CUR")=PRM S:A="" A="PUSTO" W A' varName='PRM' varValue='prm' />
     //alert("OrdShow.oldcd="+oldcd)
     if ( oldcd !== "PUSTO" )
     {
       var oldel=GetId("nmit"+oldcd)
       if ( oldel !== null && oldel != undefined )
       { 
        oldel.style.textDecoration="none"
       }
     }
   }
 
   if ( Small() && AIN() ) 
   {
     parent.parent.bot.location.reload()
     return
   }
 }

function IfrOrdVis()
{
  var IfrOrd=GetId("ifr",POrd())
  //alert("IfrOrd="+IfrOrd)
  if ( IfrOrd !== null && IfrOrd !== undefined )
  {
    if ( IfrOrd.style.visibility == "visible" ) return true
  }
 return false
}

//----------------------------------------------------------------
function ShowAdd(jb,nmb,txt) // -- Click on item with addons
{
  <m:if expr='+$$GETP^%W1PRM("SHOWRCPT")'>
   var cd=ParseTxt(txt,"~",2,2)
   txt=ClrTxt(txt)
   ShowReceipt(cd)
   return
  </m:if>
  
  if ( IfrOrdVis() ) { Beep() ;return }
  if ( IfrQnVis() ) { Beep() ;return }

  KillScrY()
  setCookie("NOEDIT"+GetJB(),"",0)

  txt=ClrTxt(txt)
  //alert("txt="+txt)
  var cd=ParseTxt(txt,"~",2,2)
  var prm="w4hzprtn.ShowAdd;"+cd
  //alert("prm="+prm) 

  var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) S A=$$MSG^W4ITEND("CD="_PRM,1) W $S(A="":1,1:"0:"_A)' varName='PRM' varValue='prm' />
  //alert("ShowAdd.a="+a) 
  if ( RemaindError(a) )
  {
   setTimeout(function(){ self.location.reload() },3000)
   return
  }

  var dflt=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$AIDFLT^W4HZAIN(PRM)' varName='PRM' varValue="prm" />
  dflt=Trim(dflt)

  //alert("ShowAdd.dflt="+dflt)
  //var qnat1='<m:out expr='+$G(@$$^W4PRM@("QNAT1"))' />'

  var qnat1='<m:out expr='+$G(@$$^W4PRM@("QAI1"))' />'

  
  if ( dflt == "1" ) // --- YESH BREROT MIHDAL    } 
  {
    if ( qnat1 == "1" )
    {
     AIDflt("1",cd) 
     return
    } 

    var to="w4kb.jsp?JB="+GetJB()+"&HEAD=QNATDF&CD="+cd
    var wnd=self 
    var wd="40%"
    var lf="30%"

    <m:if expr='+$$GRITVW^W4PRM'>
    wnd=parent.parent.ord 
    if (wnd == null || wnd==undefined) wnd=parent.parent.parent.ord
    wd="60%"
    lf="20%"
    </m:if>

    CallIfr(to,"ifr",wnd,10,wd,"90%",lf,"5%")
    return
  }

  //alert("ShowAdd.cd="+cd+" ezhmust="+EzhMust(cd) )
  if ( EzhMust(cd) )
  {
   ShowCmnt(jb,txt)
   return
  }

  ToAddMenu(txt)
}

function SetCurColor(el,cd)
{
  if ( el == undefined || el == null ) return
  if ( el.style == undefined || el.style == null ) return

  el.style.border="3px ridge"
  GetId("nmit"+cd).style.textDecoration="underline"
  var bgc=W4ItemColor(cd,"BG")
  el.style.backgroundColor=bgc
  var fgc=W4ItemColor(cd,"FG")
  GetId("nmit"+cd).style.color=fgc
}







