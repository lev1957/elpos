<html>
<!-- ----------- w4kb.jsp ------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='S EEFROM="W4KB" D ^%W1ARG,^W4CSS' />

<m:if expr='$G(%ARG("SMALL"))=1'>
<style>
.digit { font-size:12pt }
</style> 
</m:if>

<m:if expr='$$^W4TABLET=2'>
<style>
 input[type=text] { height:80px }
</style> 

</m:if>
<script>
<%@ include file="w1procg.jsp" %>
<%@ include file="w4proc.jsp" %>
<%@ include file="w4procord.jsp" %>
<%@ include file="w4digit.jsp" %>
<%@ include file="w4showend.jsp" %>

<m:exec expr="D FORMAT^%W1JS" />

function OnKeyPress(ev)
{
 var vl=ev.keyCode
 if ( vl == null || vl == undefined || vl == 0 ) vl=ev.which
 if ( vl == null || vl == undefined ) return

 if ( EnterPressed(vl) ) 
 {
  Sbm()
  return
 }

 <m:if expr='$$^W4MHNKD'>
 if ( vl == 8 )
 {
  var rkvl=GetId("rkvid").value
  //rkvl=rkvl.substr(0,rkvl.length-1)
  rkvl=Format(rkvl*.1,2)
  GetId("rkvid").value=vl
  return
 }
 </m:if>
}

function OnInput(rkvid)
{
 var vl=GetVl(rkvid)
 var dg=vl.substr(vl.length-1,1)

 if ( dg == "." )
 {
  vl=vl.substr(0,vl.length-2)
  vl=Format(vl*.1,2)
  GetId(rkvid).value=vl
  return
 }

 GetId(rkvid).value=vl.substr(0,vl.length-1)
 ClickDigit(dg,0)
}

function RkvIdFocus()
{
  GetId("rkvid").style.background="lightblue"

  textSelect(rkvid,0,rkvid.value.length)
  GetId("rkvid").focus()
}

function HiddenMe()
{
  //alert("w4kb.HiddenMe")
  var ifr= parent.document.getElementById("ifr")
  if ( ifr == null || ifr == undefined ) return
  ifr.style.visibility='hidden'
  //ifr.src=""
}

function BotItemFocus()
{
  <m:if expr='$$GETP^%W1PRM("SCANER")'>
   var el=GetId("sccd",parent)
   if ( el !== null && el !== undefined ) el.focus()
   return
  </m:if>

  var pbot=parent.parent.bot
  //alert("pbot.href="+pbot.location.href)
  if ( GetId("itemcode",pbot) !== null && GetId("itemcode",pbot) !== undefined )
  {
   //alert("itemcode")
   GetId("itemcode",pbot).style.visibility ="visible"
   ItemCodeFocus(pbot)
  }

  <m:if expr='+$$GRITVW^W4PRM'>
  var ptfr=parent.parent.tfr.tfr
  var pprt=parent.parent.tfr.prt

  if ( ptfr !== null && ptfr !== undefined && pprt !== null && pprt !== undefined ) 
  {
   var tbl1=GetId("TblSheet",ptfr)
   //alert("tbl1="+tbl1) 
   if ( tbl1 !== null && tbl1 !== undefined ) tbl1.style.visibility="visible"
   var tbl2=GetId("TblSheet",pprt)
   //alert("tbl2="+tbl2) 
   if ( tbl2 !== null && tbl2 !== undefined ) tbl2.style.visibility="visible"
  }
  </m:if>
}

function MsgI(Txt,Prm,Style,wd,hg,left,top,kind)
{
  var win=parent
  var id="ifrmsg"
  MsgIfr(win,id,Txt,Prm,Style,wd,hg,left,top,kind)
}

function PutLkhn(vl,cont)
{
  //alert("PutLkhn")
  if ( typeof vl == 'undefined' ) vl=""
  if ( typeof cont == 'undefined' ) cont=""
  var phd=parent.parent.hd 
  if ( phd !== null && phd !== undefined )
  {
    //alert("PutLkhn.1")
    PutLkhnTmpord(vl)
    //alert("PutLkhn.2")
    var custid=phd.document.getElementById("custid")
    if ( custid !== null && custid !== undefined ) 
    {
     //alert("PutLkhn.cont="+cont)
     custid.innerHTML=cont
    }
  }
}

function SetSoad(rkvl)
{
 var prm="w4kb.Sbm.Soad;"+rkvl
 //alert("SetSoad.prm="+prm) 
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D PUT^W4HZMST($$GET^%W1PRM("HZM"),"SOAD",$$SOAD^W3HZMST(JB)) D SETSOAD^W4TMPHD(PRM) W 1' varName='PRM' varValue='prm' />
 //alert("SetSoad.a="+a) 

 var phd=parent.parent.hd 
 if ( phd !== null && phd !== undefined )
  {
   var sd=phd.document.getElementById("soadid")
   if ( sd !== null && sd !== undefined )
   {
     sd.innerHTML='<span class=\"hdordrkv\">'+rkvl+"</span>"
   }
  }

 <m:if expr='$$SDSAK^W4PRM'>
  var pro=getCookie("SAK"+GetJB())
  //alert("pro="+pro)
  setCookie("SAK"+GetJB(),"",0) 
  if ( pro !== null )
  {
   var pbt=parent.parent.bot
   if ( pro == "S" )
   {
     var type=typeof(pbt.SaveAndExit)
    //alert("type="+type+" hrf="+pbt.location.href)
 
    if ( type == "function" )
    {
      HiddenMe()
      pbt.SaveAndExit()
      return
     } 
   }

   var type=typeof(pbt.TermOrd)
  //alert("type="+type+" hrf="+pbt.location.href)
 
  var notitems=<m:serverExec expr='W $$^W4NOTITM' varName='PRM' varValue='prm' />

  if ( +notitems == 0 )
   {
    if ( type == "function" )
    {
      HiddenMe()
      pbt.TermOrd(pro)
      return
    } 
   } 
  }
  </m:if> // --- SDSAK

  <m:if expr='+$$ASKCUST^W4SUGS($$GETP^%W1PRM("NMB"))=0' >
   HiddenMe()
   BotItemFocus()
  </m:if>

  <m:if expr='+$$ASKCUST^W4SUGS($$GETP^%W1PRM("NMB"))' >
   parent.CustomerNumber('1')
  </m:if>

  BotReload("","",parent.parent)
}

function Sbm()
{
  var rkv=GetId("rkvid") ;
  var rkvl=rkv.value ;
  var hd=self.location.href;
  var prm="w4kb.Sbm" ;
  var a;
  var Nst=0
  var Ns='<m:out expr='$G(%ARG("NS"))' />'
  var Nst=NstOrd(Ns)

  //alert("hd="+hd)

  <m:if expr='$G(%ARG("CALC"))!$G(%ARG("PROC"))' >
   if ( rkvl.indexOf("/") > -1 ) prdiv=true

   var a=Calc(rkvl)
   //alert("a="+a)
   if ( a.substr(0,1) == '!' )
   {
     MsgI(a.substr(1) )
     return 
   }
   rkv.value=a
   rkvl = a

   <m:if expr='($G(%ARG("CALC"))["!"!($G(%ARG("PROC"))["!"))=0' >
    return
   </m:if>

  </m:if> // --- CALC OR PROC --
 
  if (hd.indexOf("MVSD")>-1) // --- KAMA LAKOHOT OVRIM
   {
     var prm="w4kb.Sbm;"+rkvl;
     a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D PUT^%W1PRM("MVSD",PRM) D SET^W4KLFL(+$$GETP^%W1PRM("NMB")) W 1' varName='PRM' varValue='prm' />
     parent.location.replace("w4itd.jsp?JB="+GetJB()+"&ORD=<m:out expr='$G(%ARG("ORD"))' />&NEW=1")
     return
   }


  if (hd.indexOf("ERSTBL")>-1 || hd.indexOf("ERSDLV")>-1 || hd.indexOf("CLSTBL")>-1 ||  hd.indexOf("CLSDLV")>-1  ) // -- ERASE/CLOSE SHULHAN
   {
     var dlv=""
     var cls="" 
     if (hd.indexOf("DLV")>-1 ) dlv='1'
     if (hd.indexOf("CLS")>-1 ) cls='1'

     var prm="w4kb.SbmErs;"+rkvl+";"+dlv+";"+cls
     //alert("prm="+prm)
     a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$ERSTBL^W4OPT(PRM)' varName='PRM' varValue='prm' />
     if ( a !== '1' )
      {
        MsgI(a)
        return
      }

     parent.MsgI("DONE")
     HiddenMe()
     return
   }

  if (hd.indexOf("ZEROPRICE")>-1) //-- MAHIR PARIT 0
   {
     var prm="w4kb.Sbm;"+rkvl;
     a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D PUT^%W1PRM("ZEROPRICE",PRM) W 1' varName='PRM' varValue='prm' />

     <m:if expr='$$KUPA^W4PLUK($$^W4MYDVN)!$$NOPCZERO^W4PRM'>
      prm="w4kb.Submit;0"
      var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D PUTZERO^W4HZPRTN(PRM) W 1' varName='PRM' varValue='prm' />
      var pord=POrd()
      if ( pord !== null && pord !== undefined )
      {
       pord.location.replace(OrdJsp())
      }
      parent.bot.Back2Menu("POP")
      return
     </m:if>

     PutHrf("HRFPRC0",HrefWithoutFirst(self))
     self.location.replace("w4choiceprn.jsp?JB="+GetJB())

     return
   }

 
  if (hd.indexOf("ASKPRICE")>-1) // --- MAHIR 
   {
     var prcr=ParseTxt(ParseTxt(hd,"ASKPRICE-",2,2),"&",1,1)
     var prm="w4kb.Sbm;"+rkvl+";"+prcr
     //alert("w4kb.Sbm.ASKPRICE.prm="+prm)

     a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$PUTPRICE^W4HZPRTN(PRM)' varName='PRM' varValue='prm' />
     //alert("w4kb.PutPrice.a="+a)
     if ( RemaindError(a,parent) )
     {
      setTimeout(function(){ parent.location.reload() },4000)
      return
     } 
     
     var pord=parent.parent.ord
     var pp=parent.parent
     if ( pord == null || pord == undefined )
     {
       pord=parent.parent.parent.ord
       pp=parent.parent.parent
     }
     //alert("pord.href="+pord.location.href)
     if ( pord !== null && pord !== undefined )
     {
      pord.location.replace(OrdJsp())
     }
     BotReload("","",pp)

     HiddenMe()
     BotItemFocus()

     if ( !isNaN(prcr) )
     {
       if ( prcr > 0 )
       {
        parent.location.reload()
       }
     }

     return
   }

  if (hd.indexOf("MYCHCODE")>-1) // --- MY CHECK CODE
   {
     var prm="w4kb.Sbm;"+rkvl
     var ptfr=parent.parent.tfr
     if ( ptfr !== null && ptfr !== undefined )
     {
       var to="w4mcvwlk.jsp?JB="+GetJB()+"&RKVL="+rkvl+"&FIRST=1"
       ptfr.location.replace(to)
       return
     }
   }


  if (hd.indexOf("SEARCHITEMBYCODE")>-1) // ---- HIPUS PARIT LEFI COD
   {
     var prm="w4kb.SbmSrc"
     a=<m:serverExec expr='D INITUR^W4MENU(2) W 1' varName='PRM' varValue='prm' />
     var to="w4hzprtn.jsp?JB="+GetJB()+"&SRCH="+rkvl+"&FIRST=1"
     //alert("to="+to)
     parent.location.replace(to)
     BotReload("","",parent.parent)
     return
   }


  if (hd.indexOf("SOAD")>-1)
   { prm=prm+";"+rkvl+";SOAD;3;N;;<m:out expr='$$DIAPSD^W4KB' />"}

  if (hd.indexOf("DMSHMSD")>-1)
   { prm=prm+";"+rkvl+";DMSHAH;2;N;;0-20"}

  if (hd.indexOf("QUANTITY")>-1 )
  {
     var pq="w4kb.Sbm;"+Nst+";"+rkvl
     rkvl=rkvl+""

     <m:if expr='+$$GETP^%W1PRM("STAGE")=1'>
      var prm="w4kb.Sbm;"+Nst
      var a=<m:serverExec expr='N ST S PRM=$$^W4PRMSRV(PRM) S ST=$G(@$$^W4TMPORD@(+PRM)) W $P(ST,"~",2)_";"_$P(ST,"~",5)' varName='PRM' varValue='prm' />
      var cdord=ParseTxt(a,";",1,1)
      var qnord=ParseTxt(a,";",2,2)
     </m:if>

     if ( rkvl.substr(0,2) == "&2" )
     {
       rkvl=rkvl.substr(2)
       var cd=rkvl.substr(0,6)
       var qnmsk=rkvl.substr(6,5)*.001
       //alert("w4kb.Sbm.cd="+cd+"  qnmsk="+qnmsk+"  Nst="+Nst)

       <m:if expr='+$G(%ARG("BONVW"))=0'>
        var prm="w4kb.Sbm;"+Nst
        var a=<m:serverExec expr='N ST S PRM=$$^W4PRMSRV(PRM) S ST=$G(@$$^W4TMPORD@(+PRM)) W $P(ST,"~",2)_";"_$P(ST,"~",5)' varName='PRM' varValue='prm' />
       </m:if>

       <m:if expr='+$G(%ARG("BONVW"))'>
        var prm="w4kb.Sbm;<m:out expr='$G(%ARG("ELID"))' />"
        //alert("w4kb.Sbm.prm="+prm)
        var a=<m:serverExec expr='N ST S PRM=$$^W4PRMSRV(PRM) W $$GETCDQN^W4BONVW(PRM)' varName='PRM' varValue='prm' />
        //alert("a="+a )
       </m:if>

       var cdord=ParseTxt(a,";",1,1)
       var qnord=ParseTxt(a,";",2,2)
       var cdint=parseInt(cd)+""

       //alert("cdord="+cdord+"  cd="+ cdint )

       if ( cdord !== cdint )
       {
         MsgA("CODEISWRONG")
         rkv.value=qnord
         rkvl=rkv.value
         return
       }

       <m:if expr='$$STAGE^W4PRM'>
        rkvl=QnStageRight(rkv,Ns,qnmsk)
        var res=ParseTxt(rkvl,";",2,2)
        rkvl=ParseTxt(rkvl,";",1,1)
        if ( +res == 0 ) return
        rkv.value=rkvl
       </m:if> 

     }  // -- &2

     var res=<m:serverExec expr='S PQ=$$^W4PRMSRV(PQ) W $$CHECKREMAIND^W4KB(PQ)' varName='PQ' varValue='pq' />

     //alert("res="+res)
     if ( RemaindError(res,parent.parent.tfr) ) return

     var Ns='<m:out expr='$G(%ARG("ELID"))' />'
     //alert("Ns="+Ns)
     var el=GetId(Ns,parent)

     <m:if expr='$G(%ARG("BONVW"))'>
     if ( el !== null && el !== undefined )
     {
      el.value=Format(rkvl,3)
      el.style.backgroundColor="lightyellow"
      el.style.border="2px green solid"
      HiddenMe()
      return
     } 
     </m:if>

     <m:if expr='$$GETP^%W1PRM("STAGE")=1'>
      rkvl=QnStageRight(rkv,Ns,rkvl)
      var res=ParseTxt(rkvl,";",2,2)
      rkvl=ParseTxt(rkvl,";",1,1)
      if ( +res == 0 ) return
      rkv.value=rkvl
     </m:if>
    
     prm=prm+";"+rkvl+";"+Ns+";2;N;"+Nst+";1-99;"
   }


  if ( hd.indexOf("QNDEL") < 0 && hd.indexOf("QNDA")<0 && hd.indexOf("QUANTITY")<0 ) 
   {
    //alert("prm="+prm)
    a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$SBM^W4KB(PRM)' varName='PRM' varValue='prm' />
    //alert("a="+a)
    if (a !== '0' )
     {
      MsgI("DATAINVALID");rkv.value="";return;
     }
   }

  if (hd.indexOf("QNAT")>-1) //--- KAMA ARUHOT LEHAZMIN
   {
     var pppbot=parent.parent.parent.bot
     var pppord=parent.parent.parent.ord
     var pphd=parent.parent.hd
     //alert("pphd="+pphd) 
     if ( pphd == null || pphd == undefined ) pphd=parent.parent.parent.hd 
     //alert("pphd2="+pphd) 
     var pptfr=parent.parent.tfr
     setCookie("QNATCNC"+GetJB(),'',0)
     HiddenMe()
     
     if (hd.indexOf("QNATDF")>-1)
     {
      parent.AIDflt(rkvl,'<m:out expr='$G(%ARG("CD"))' />')
      //parent.location.reload()
      return
     }
     if ( !w4procQnAt(rkvl, pppbot, pppord, pptfr ) ) return
     if (hd.indexOf("QNATED")>-1) { parent.location.reload() ; return }
     var oneset=OneSet()

     if ( oneset !== '0' )
     {
        parent.ClickTree(oneset)
     }
     parent.location.reload()
     return
   }

  if (hd.indexOf("QNDA")>-1) // --- KAMA ARUHOT LEVATEL ( LO NOMOD )
   {
     var prm="w4kb.Sbm;"+rkvl+";"+Nst
     //alert("QNDA: prm="+prm)
     a=<m:serverExec expr='N STPAR S PRM=$$^W4PRMSRV(PRM) W $$QNDA^W4HZTSF(PRM)' varName='PRM' varValue='prm' />
     //alert("a="+a)
     if ( a !=='OK' )
     {
       parent.MsgI(a)
       return
     }

     var pord=POrd()
     if ( pord !== null && pord !== undefined )
     {
      pord.ShowMenu()
     } 
     return
   }

 
  if (hd.indexOf("SOAD")>-1)
   {
     if ( +rkv.value == 0 )
     {
      var to="w4chkpsw.jsp?JB="+GetJB()+"&LVL=SOADZERO"
      //alert("soadto="+to)
      CallIfr(to,"ifr")
      return
     }

     SetSoad(rkv.value) 
     return
   }

  if (hd.indexOf("DMSHMSD")>-1)
   {
     prm="w4kb.Sbm.DMSH;"+rkvl
     a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D SETDMSH^W4KB(PRM) W 1' varName='PRM' varValue='prm' />

     <m:if expr='$G(%ARG("MAKOR"))="FN"' >
     a=<m:serverExec expr='D KORD^W4TMPORD(JB) W $$PCHSB^W4MENUBT($$GETP^%W1PRM("HZM"))' varName='PRM' varValue='prm' />
     if ( +a < 1 )
     { MsgIfr(POrd(),"ifrmsg","ACCOUNTNOTPRINTED") } 
     if ( +a > 0 )
     { MsgIfr(POrd(),"ifrmsg","ACCOUNTPRINTED") } 
    
     parent.bot.location.reload()
     self.location.replace("w4ordvwfn.jsp?JB="+GetJB()+"&ORD=<m:out expr='$$GETP^%W1PRM("HZM")' />")
     return
     </m:if>

     <m:if expr='$G(%ARG("MAKOR"))="BT"' > //-- FROM W4MENUBT.JSP
     parent.bot.ExitWindow(GetJB())
     return
     </m:if>
   }

  if (hd.indexOf("CHNDLV")>-1)
   {
     prm="w4kb.Sbm.CHNDLV;"+rkvl
     if (hd.indexOf("CHNDLVP")>-1) prm=prm+"%"
     //alert("prm="+prm)
     var hrf=parent.location.href

     a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D CHNDLV^W4KB(PRM) W 1' varName='PRM' varValue='prm' />
     alert("Done")
     if ( hrf.indexOf("&SOPT=POP&")>-1 )
     { 
       parent.parent.bot.Back2Menu('POP')
       //BotReload("","",parent.parent)
     }
     else if ( hrf.indexOf("SOPT=POPVW")>-1 )
     {
       //alert("POPVW")
       parent.parent.fn.Exit('POP')
     }
     else if ( hrf.indexOf("SOPT=POPSH")>-1 )
     {
      //alert("POPSH")
      parent.Back2Table()
     }
     else if ( hrf.indexOf("&SOPT=POP3&")>-1 )
     { 
       var hrf=parent.parent.location.href
       hrf=HrefWithoutPrmS(hrf,"&SOPT")
       parent.parent.location.replace(hrf)
       //BotReload("","",parent.parent)
     }
   }
 
  if (hd.indexOf("CUSTOMNUMBER")>-1 )
   {
     var rkvl=rkv.value
     rkvl=rkvl.replace(/\-/g,"")
     //alert("rkvl="+rkvl)

     <m:if expr='$G(%ARG("NOMUST"))' >
       if ( rkvl == "" ) 
       {
        HiddenMe()
        BotItemFocus()
        return 
       }
     </m:if>

     if ( isNaN(rkvl ) )
     {
      FindCust("rkvid","rkvid",1)
      return 
     }

     if ( rkvl == '0' )
     {
       PutLkhn("","")
       HiddenMe()
       BotItemFocus()
       return
     }

     if ( rkvl.length<4 )
     {
       MsgI("CUSTOMERNUMBERTOOSHORT")
       GetId("rkvid").value=""
       RkvIdFocus()
       return
     }

     prm="w4kb.Sbm.Custom;"+rkvl
     var lkhn1=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) S LKHN1=$$LKH^W4L(PRM) S:LKHN1="" LKHN1="<PUSTO>" S:$$CLOSED^W4L(PRM) LKHN1="<CLOSED>" W $$H2U^%L1FRM(LKHN1)' varName='PRM' varValue='prm' />
     //alert("lkhn1="+lkhn1)

     if ( lkhn1 == '<PUSTO>' ) lkhn1 = ""

     if ( lkhn1 == "" || lkhn1 == " ")
     {
       MsgI("CUSTOMERNOTEXIST",rkvl)
       GetId("rkvid").value=""
       RkvIdFocus()
       return
     }

     if ( lkhn1 == "<CLOSED>" )
     {
       MsgI("CUSTCLOSED",rkvl)
       GetId("rkvid").value=""
       RkvIdFocus()
       return
     }

     var prm="w4kb.customnumber"
     //alert("w4kb.prm="+prm)
     var a=<m:serverExec expr='W $$SVTMPORD^W4KB' varName='PRM' varValue='prm' />
     //alert("w4kb.a="+a)

     SetVl(rkvl,lkhn1)
     return 
   }

 
 <m:if expr='$D(%ARG("ELID"))' >

  if (hd.indexOf("QUANT")>-1)
   {
    var pord=POrd()
    //alert("w4kb.pord1="+pord)

    var trid='LV0'+Ns.substr(4)

    if ( pord !== null && pord !== undefined )
    {
     var qnel=pord.document.getElementById(Ns)
     if ( qnel !== null && qnel !== undefined )
     {
      pord.document.getElementById(Ns).value=rkv.value;
     }

     <m:if expr='$G(%ARG("DELMVC"))'>
      var prm="w4kb.QUANTITY-SBM;"+trid+";"+rkv.value
      //alert("prm="+prm)
      var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W +$$CHNQNMVC^W4HZORD(PRM)' varName='PRM' varValue='prm' />
      //MsgA("WASSALE2END") // ***
      //alert("a="+a)
      HiddenMe()
      pord.location.reload()
      return
     </m:if>


     pord.DelNoEd()
     pord.Change('TblOrd',trid,rkv.value)
     pord.document.getElementById(Ns).style.backgroundColor="white"
     //pord.ShowSum()

     BotReload("","",parent.parent)
    }
   }

  if (hd.indexOf("QNDEL")>-1)
   {
    var Ns='<m:out expr='$G(%ARG("NS"))' />'

    prm="w4kb.delitm"
    a=<m:serverExec expr='D KILL^%W1PRM("DELITM") W 1' varName='PRM' varValue='prm' />

    var cd=CD(TxtSt(Ns))
    AddMin(Ns,rkvl)
    return;
   }
 </m:if>

 <m:if expr='$G(%ARG("ASCITEM2LUNCH"))' >
   //alert("ASCITEM2LUNCH.rkvl="+rkvl)
  if ( !isNaN(rkvl) )
  {
   if ( +rkvl > 0 ) setCookie("TOAIQNM"+GetJB(),rkvl,1)
   parent.MsgOK()
  } 
  HiddenMe()
  return
 </m:if>

 HiddenMe()
}

function PswOk(lvl)
{
 if ( lvl == 'SOADZERO' ) { SetSoad('0'); return }
}

function SetVl(vl,lkhn1)
{
 var cont='<span class=\"hdordrkv\">'+vl+' '+lkhn1+'</span>'
 PutLkhn(vl,cont)
 HiddenMe()
 BotItemFocus()
}

function Cnc()
{
 BotReload("","",parent.parent)

 var hd=self.location.href
 //alert("Cnc.hd="+hd)

 if (hd.indexOf("ZEROPRICE")>-1)
 {
   var prm="w4kb.Cnc;HRFNM0"
   var hrf=<m:serverExec expr='S HRF=$$^W4PRMSRV(PRM) W $$GET^%W1PRM(HRF) D KILL^%W1PRM(HRF)' varName='PRM' varValue='prm' />
   hrf=unescape(hrf)

  if (hrf.indexOf("UNDEF") == -1 && hrf !== '')
   {
    var vl='<m:out expr='$$CLWEB^%L1FRM($$GET^%W1PRM("ZERONAME"))' />'
    self.location.href=HrefWithoutPrmS(hrf,"&VL")+"&VL="+vl
   } 

  return
 }

 if (hd.indexOf("QUANTITY")>-1 || hd.indexOf("QNDEL")>-1 || hd.indexOf("DMSHMSD") > -1 )
   {
    HiddenMe()

    <m:if expr='$G(%ARG("BONVW"))'>
     var elid='<m:out expr='$G(%ARG("ELID"))' />'
     if ( elid !=="" )
     {
       var el=GetId(elid,parent)
       if ( el !== null && el !== undefined )
       {
          el.style.backgroundColor="white"
       }
     }
    </m:if>

    var pord=parent.parent.ord
    if ( pord !== null && pord !== undefined )
    {
     var prm="w4kb.CncQn"
     a=<m:serverExec expr='D KILL3^W4MENU W 1' varName='PRM' varValue='prm' />
     
     pord.ShowMenu()
    } 
    return
   }

 if (hd.indexOf("QNAT")>-1 && hd.indexOf("QNATDF") < 0 )
 {
  HiddenMe()
    var pord=POrd()
    //alert("pord="+pord)
    if ( pord !== null && pord !== undefined )
    {
     var prm="w4kb.CncQn"
     a=<m:serverExec expr='D KILL3^W4MENU W 1' varName='PRM' varValue='prm' />
     
     pord.CancelMain()
    } 
    return
  /*
  var pbot=parent.parent.bot
  if ( pbot== null || pbot == undefined ) pbot=parent.parent.parent.bot
  //alert("pbot="+pbot)
  if ( pbot !== null && pbot !== undefined )
  {
   setCookie("QNATCNC"+GetJB(),'1',1)
   pbot.Exit()
  }
  */
  return
 }

 if (hd.indexOf("MVSD")>-1)
   {
    prm="w4kb.CncMvsd"
    a=<m:serverExec expr='D KILL^W4MVFROM W 1' varName='PRM' varValue='prm' />
    BackHref("HREF",parent)
    return
   }

 if (hd.indexOf("SOADIM")>-1)
   {
    prm="w4kb.CncSoad"
    a=<m:serverExec expr='D KORD^W4NEWHZ(JB) W 1' varName='PRM' varValue='prm' />
    var to
    to="w4hzgmlz.jsp?JB="+GetJB()
    <m:if expr='$$^W4MTAW&(+$$POS^W4MTAW=0)!$$TOTABLES^W4PAYFN!$$TOITEMS^W4PAYFN' >
    to="w4hzgsh.jsp?JB="+GetJB()+"&MLZR=<m:out expr='$$GETP^%W1PRM("MLZR")' />&NEW=1"
    </m:if>

    parent.parent.location.replace(to)

    return
   }

 if (hd.indexOf("CUSTOMNUMBER")>-1)
   {
    HiddenMe()
    BotItemFocus()
    return 
   }

 HiddenMe()
}

function TableHistory()
{
 var to="w4ordls.jsp?JB="+GetJB()+"&TABLEHIST=<m:out expr='$$GET^%W1PRM("NMB")' />&FIRST=1"
 parent.parent.location.replace(to)
}

function QnStageRight(rkv,Ns,qnmsk)
{
  //alert("qnStageRight")
  if ( typeof qnmsk == 'undefined' ) return "0;0"
  if ( !qnmsk ) return "0;0"  
  if ( isNaN(qnmsk) ) return "0;0" 
  qnmsk=Fmt(qnmsk,3)
  var prm="w4kb.QnSatgeRight;"+Ns
  //alert("QnStageRight.prm="+prm)
  var qnstg=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$QNSTG^W4HZORD(PRM)' varName='PRM' varValue='prm' />
  //alert("qnstg="+qnstg)
  if ( qnstg > 0 )
  {
   /*
   if ( qnmsk > (1.25*qnstg) || qnmsk < (0.75*qnstg) || qnmsk > 99 )
   {
     MsgA("QNTISWRONG")
     rkv.value=qnstg
     rkvl=rkv.value
     //console.log("rkvidfocus")
     RkvIdFocus()
     return rkvl+";0"
    }
  */
 }


  return qnmsk+";1" 
}

function OnLoad()
{
 setCookie("RKVID"+GetJB(),"rkvid",1)
 var rkvid=GetId("rkvid")
 if ( rkvid == null || rkvid == undefined ) return

 var pbot=parent.bot
 if ( pbot == null || pbot == undefined ) pbot=parent.parent.bot
 if ( pbot == null || pbot == undefined ) pbot=parent.parent.parent.bot
 if ( pbot !== null && pbot !== undefined )
 {
  var itcd=GetId("itemcode",pbot)
  if ( itcd !== null && itcd !== undefined )
  {
   itcd.style.visibility = "hidden"
  }
 }

} 

function MsgClose()
{
 //alert("w4kb.MsgClose")
 FocSelTO('rkvid')
}

</script>

</head>
<body onLoad='OnLoad()' style="overflow:hidden" >
<m:exec expr='D ^W4KB' />

<iframe name="cwindow" id="ifr" class="ifr"></iframe>

</m:session>
</body>
</html>


