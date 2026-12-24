<html>
<!-- ----------- w4kb.jsp ------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='S EEFROM="W4KB" D ^%W1ARG,^W4CSS' />

<script>
<%@ include file="w1procg.jsp" %>
<%@ include file="w4proc.jsp" %>
<%@ include file="w4procord.jsp" %>
<%@ include file="w4digit.jsp" %>
<%@ include file="w4showend.jsp" %>

<m:exec expr="D FORMAT^%W1JS" />

function OnKeyPress(ev)
{
 var cd=ev.keyCode
 if (!cd) cd=ev.which
 if ( EnterPressed(cd) ) { Sbm() ; return }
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
  var pbot=parent.parent.bot
  //alert("pbot="+pbot)
  if ( GetId("itemcode",pbot) == null || GetId("itemcode",pbot) == undefined ) return
  //alert("itemcode")
  GetId("itemcode",pbot).style.visibility ="visible"
  ItemCodeFocus(pbot)
}

function MsgI(Txt,Prm,Style,wd,hg,left,top,kind)
{
  var win=parent
  var id="ifrmsg"
  MsgIfr(win,id,Txt,Prm,Style,wd,hg,left,top,kind)
}

function PutLkhn(vl,cont)
{
  if ( typeof vl == 'undefined' ) vl=""
  if ( typeof cont == 'undefined' ) cont=""
  var phd=parent.parent.hd 
  if ( phd !== null && phd !== undefined )
  {
    PutLkhnTmpord(vl)
    var custid=phd.document.getElementById("custid")
    if ( custid !== null && custid !== undefined ) 
    {
     phd.document.getElementById("custid").innerHTML=cont
    }
  }
}

function SetSoad(rkvl)
{
 var prm="w4kb.Sbm.Soad;"+rkvl
 //alert("SetSoad.prm="+prm) 
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D PUT^W4HZMST($$GET^%W1PRM("HZM"),"SOAD",$$SOAD^W3HZMST(JB)) D SETSOAD^W4TMPHD(PRM) W 1' varName='PRM' varValue='prm' />

 var phd=parent.parent.hd 
 if ( phd !== null && phd !== undefined )
  {
   phd.document.getElementById("soadid").innerHTML='<span class=\"hdordrkv\">'+rkvl+"</span>"
  }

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

     <m:if expr='$$KUPA^W4PLUK($$^W4MYDVN)'>
      prm="w4kb.Submit;0"
      var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D PUTZERO^W4HZPRTN(PRM) W 1' varName='PRM' varValue='prm' />
      var pord=POrd()
      if ( pord !== null && pord !== undefined )
      {
       pord.location.replace("w4hzord.jsp?JB="+GetJB()+"&TXT=")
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
    
     if ( RemaindError(a,parent) )
     {
      setTimeout(function(){ parent.location.reload() },2000)
      return
     } 
     
     BotReload("","",parent.parent)
     var pord=POrd()
     if ( pord !== null && pord !== undefined )
     {
      pord.location.replace("w4hzord.jsp?JB="+GetJB()+"&TXT=")
     }
     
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
   { prm=prm+";"+rkvl+";SOAD;2;N;;<m:out expr='$$DIAPSD^W4KB' />"}

  if (hd.indexOf("DMSHMSD")>-1)
   { prm=prm+";"+rkvl+";DMSHAH;2;N;;0-20"}

  if (hd.indexOf("QUANTITY")>-1 )
   {
     var pq="w4kb.Sbm;"+Nst+";"+rkvl
     //alert("pq="+pq)
     var res=<m:serverExec expr='S PQ=$$^W4PRMSRV(PQ) W $$CHECKREMAIND^W4KB(PQ)' varName='PQ' varValue='pq' />
     //alert("res="+res)
     if ( RemaindError(res,parent.parent.tfr) ) return

     var Ns='<m:out expr='$G(%ARG("ELID"))' />'
     prm=prm+";"+rkvl+";"+Ns+";2;N;"+Nst+";1-99;"
   }


  if ( hd.indexOf("QNDEL") < 0 && hd.indexOf("QNDA")<0 && hd.indexOf("QUANTITY")<0 ) 
   {
    //alert("prm="+prm)
    a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$SBM^W4KB(PRM)' varName='PRM' varValue='prm' />
    if (a !== '0' )
     {
      MsgI("DATAINVALID");rkv.value="";return;
     }
   }

  if (hd.indexOf("QNAT")>-1) //--- KAMA ARUHOT LEHAZMIN
   {
     var pppbot=parent.parent.parent.bot
     var pppord=parent.parent.parent.ord
     var pptfr=parent.parent.tfr

     HiddenMe()
     w4procQnAt(rkvl, pppbot, pppord, pptfr )

     if (hd.indexOf("QNATED")>-1) return

     var oneset=OneSet()

     if ( oneset !== '0' )
     {
        parent.ClickTree(oneset)
     }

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
       GetId("rkvid").focus()
       return
     }

     prm="w4kb.Sbm.Custom;"+rkvl
     var lkhn1=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) S LKHN1=$$LKH^W4L(PRM) S:LKHN1="" LKHN1="<PUSTO>" S:$$CLOSED^W4L(PRM) LKHN1="<CLOSED>" W $$H2U^%L1FRM(LKHN1)' varName='PRM' varValue='prm' />
     if ( lkhn1 == '<PUSTO>' ) lkhn1 = ""
     if ( lkhn1 == "" || lkhn1 == " ")
     {
       MsgI("CUSTOMERNOTEXIST",rkvl)
       GetId("rkvid").value=""
       GetId("rkvid").focus()
       return
     }

     if ( lkhn1 == "<CLOSED>" )
     {
       MsgI("CUSTCLOSED",rkvl)
       GetId("rkvid").value=""
       GetId("rkvid").focus()
       return
     }

     var vl=rkvl
     var vl=rkvl
     var cont='<span class=\"hdordrkv\">'+vl+' '+lkhn1+'</span>'
     PutLkhn(vl,cont)
     HiddenMe()
     BotItemFocus()
     return 
   }

 
 <m:if expr='$D(%ARG("ELID"))' >

  if (hd.indexOf("QUANT")>-1)
   {
    var pord=POrd()

    var trid='LV0'+Ns.substr(4)
    if ( pord !== null && pord !== undefined )
    {
     var qnel=pord.document.getElementById(Ns)
     if ( qnel !== null && qnel !== undefined )
     {
      pord.document.getElementById(Ns).value=rkv.value;
     }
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
    <m:if expr='+$$NEWAI^W4PRM=0' >
     if ( Ezat(cd) && Tsf(cd) && NoMod(Ns) && NoMulty(cd) )
     {
      var prm="w4kb.Sbm;"+Ns+";"+rkvl
      //alert("prm="+prm)
      var a=<m:serverExec expr='N NS,NST,VL S PRM=$$^W4PRMSRV(PRM) S NS=$P(PRM,";"),VL=$P(PRM,";",2)_"-" S NST=$$FINDSH^W4HZORD(NS) W $$QNCHKGR^W4HZTSF(NST,VL)' varName='PRM' varValue='prm' />
      //alert("a="+a)
      if ( a !== '1' ) 
      {   
       //alert("parent.href="+parent.location.href)
       MsgA("QNNOTMATCH2GROUPS")
       return
      }
     }
    </m:if>

    AddMin(Ns,rkvl)
    return;
   }
 </m:if>

  //alert("parent.name="+parent.name)
  HiddenMe()
  //parent.ifrHide("MUST")
}

function PswOk(lvl)
{
 if ( lvl == 'SOADZERO' ) { SetSoad('0'); return }
}

function Cnc()
{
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
    var pord= parent.parent.ord
    if ( pord !== null && pord !== undefined )
    {
     var prm="w4kb.CncQn"
     a=<m:serverExec expr='D KILL3^W4MENU W 1' varName='PRM' varValue='prm' />
     
     pord.ShowMenu()
    } 
    return
   }

 if (hd.indexOf("QNAT")>-1)
 {
  HiddenMe()
  var pbot=parent.parent.bot
  if ( pbot== null || pbot == undefined ) pbot=parent.parent.parent.bot
  //alert("pbot="+pbot)
  if ( pbot !== null && pbot !== undefined )
  {
   pbot.Exit()
  }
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
    parent.parent.location.replace("w4hzgmlz.jsp?JB="+GetJB())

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

function OnLoad()
{
 setCookie("RKVID"+GetJB(),"rkvid",1)
 var rkvid=GetId("rkvid")
 if ( rkvid == null || rkvid == undefined ) return

 textSelect(rkvid,0,rkvid.value.length)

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

 rkvid.focus()
} 
</script>

</head>
<body onLoad='OnLoad()' style="overflow:hidden" >
<m:exec expr='D ^W4KB' />

<iframe name="cwindow" id="ifr" class="ifr"></iframe>

</m:session>
</body>
</html>


