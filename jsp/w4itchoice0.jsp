<!--  --------------------- w4itchoice.jsp ------------ -->
<%@ include file="w4addmenu.jsp" %>

function ClrTxt(txt)
{
  var nm=ParseTxt(txt,"~",3,3)
  nm=nm.replace(/\\/g,"\/")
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

function VarPrice(cd)
{
 if ( AIN() ) return false

 <m:if expr='$$^W4ASKPRC' >
  return true
 </m:if>

 var prm="w4itchoice.VarPrice;"+cd 
 var prcvar=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$PRCVAR^W4P(PRM)' varName='PRM' varValue='prm' /> 
 prcvar=Trim(prcvar)
 if ( prcvar == '1' ) return true

 return false
}

function TdInsOrd(jb,sh,txt,LinePrm)
{
 var vl
 var cdsrv=ParseTxt(LinePrm,"^",2,2)
 var cda=ParseTxt(LinePrm,"^",3,3)
 var vwcd=ParseTxt(LinePrm,"^",4,4)
 var qntdi=ParseTxt(LinePrm,"^",5,5)
 var st=""
 <m:if expr='+$G(%ARG("ZAG"))=0'>
 st='<td style="text-align:center"'
 var vl=wvcd

 if ( !cdsrv  )
 {
  if ( cda ) vl = &nbsp;"
  else 
  {
   vl='span style="color:red;'+FontFm()+';font-size:'+FontSz(16)
   vl=vl+';font-weight:bold;cursor:pointer">-</span><br>'+vl

   st=st+' onMouseUp="Plus(\''+qntdi+'\',-1)" '
  } 
 } 

 st=st+'>'+vl+'</td>'
 </m:if> / ZAG

 st=st+TdNameSt
}

function NewOrdLine(jb,txt)
{
 var t=GetId("TblOrd",POrd())
 var last=t.rows.length

 var prm="w4itchoice.NewOrdLine;"
 var sh=ParseTxt(LinePrm,"^",1,1)
 sh=Trim(sh)

 var tr=t.insertRow(last)
 tr.id="LV0"+sh

 var a=TdInsOrd(jb,sh,txt,LinePrm)

 tr.innerHTML=a

 POrd().ScrollDown(true) 
}

function OrdShow(jb,nmb,txt,el,weight) // --- Click on item without addons
 {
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
    <m:if expr='+$G(@$$^W4PRM@("NOMSGWGT"))=0'>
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

   <m:if expr='$D(@$$^W4GL("W4MVC11"))>9' >
    prm="w4itchoice.OrdShow;"+txt 
    //alert("prm="+prm)
    var us11=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$US^W4SET11(PRM)' varName='PRM' varValue='prm' />
    //alert("us11="+us11)
    if ( +us11 > 0 )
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

  if ( +a !== 1 || AIN() || parseInt(ur) > 2 || weight == '1' || t.rows.length<3 || newln=="") FrameOrdReload() // -- RELOAD ORDER
  else
  {
   NewOrdLine(jb,txt)
  }

  //alert("OrdShow: a2="+a)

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

  //alert("dflt="+dflt)

  if ( dflt == "1" ) // --- YESH BREROT MIHDAL
  {
    var to="w4kb.jsp?JB="+GetJB()+"&HEAD=QNATDF&CD="+cd
    var wnd=self 
    var wd="40%"
    var lf="30%"

    <m:if expr='+$$GRITVW^W4PRM'>
    wnd=parent.parent.ord 
    wd="60%"
    lf="20%"
    </m:if>

    CallIfr(to,"ifr",wnd,10,wd,"90%",lf,"5%")
    return
  }

  //alert("cd="+cd+" ezhmust="+EzhMust(cd) )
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






