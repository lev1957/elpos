<html>
<!-- ----------- w4abc.jsp ------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<m:exec expr='S EEFROM="W4ABC" D ^%W1ARG' />
<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("W3ORD")' />
</m:if>
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='S EEFROM="W4ABC" D INIT^W4ABC' />

<script>
<%@ include file="w1procg.jsp" %>
<%@ include file="w4proc.jsp" %>
<%@ include file="w4digit.jsp" %>
<%@ include file="w4itchoice.jsp" %>

function PTfr()
{ 
  //alert("parent.hrf="+parent.location.href)
  var wnd=parent.tfr
  //alert("wnd="+wnd)
  if ( wnd==null || wnd== undefined ) wnd=parent.parent.tfr
  if ( wnd==null || wnd== undefined ) wnd=parent.parent.parent.tfr
  return wnd
}

function OnKeyPress(ev)
{
 var cd=ev.keyCode
 if (!cd) cd=ev.which
 if ( EnterPressed(cd) ) { Sbm() ; return }
}

function HiddenMe()
{
  var pbot=PBot()
  if ( pbot !== null && pbot !== undefined )
  { 
   pbot.Exit()
  }
}

function TakeAway(stid,flag)
{
 var prm="w4abc.TakeAway;"+stid+";"+flag 
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D TAWSET^W4ABC(PRM) W 1' varName='PRM' varValue='prm' />
 Sbm()
 //Rest(GetJB())
}

function ToPrt(rkvl)
{
 <m:if expr='$$^W4DLVNPR(JB)'>
  return "w3mnp.jsp?JB="+GetJB()+"&SRCH="+U2L(rkvl)+"&FIRST=1"
 </m:if>

 <m:if expr='+$$GRITVW^W4PRM'>
  return "w4grit.jsp?JB="+GetJB()+"&SRCH="+U2L(rkvl)+"&FIRST=1"
 </m:if>

 return "w4hzprtn.jsp?JB="+GetJB()+"&SRCH="+U2L(rkvl)+"&FIRST=1"
}

function Sbm(Prm)
{
  ClearABC()

  if ( typeof Prm == 'undefined' ) Prm=""

  var txt="<m:out expr='$$CLWEBKV^%L1FRM($G(%ARG("TXT")))' />"
  
  var ur=ParseTxt(txt,"~",1,1) 
  var prt=ParseTxt(txt,"~",2,2) 

  var shid="<m:out expr='$G(%ARG("SHID"))' />"

  var rkv=GetId("rkvid")
  var rkvl=rkv.value
  rkvl=rkvl.replace(/'/g,"\'")
  rkvl=rkvl.replace(/"/g,"\"")

  //alert("rkvl="+rkvl+" Prm="+Prm+" txt="+txt+"  shid="+shid )

  if (Prm=="NO") rkvl=""

  if ( shid == "SRCH" )
   {
    if ( rkvl == "" )
     { Cnc(); return }

     Restore()
     rkvl=rkvl.replace(/\\/g,"/")

     ShowBottom(GetJB())
     var to=ToPrt(rkvl)
     var win=self
     win.location.replace(to)
     return
   }

  if ( shid == "ZERO" )
   {
    if ( rkvl == "" ) { return }

     PutHrf("HRFNM0",HrefWithoutFirst(self))
     var prm="w4abc.Sbm.Zero;"+ClrRkv(rkvl)
     //alert("prm="+prm)
     var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D KILL^%W1PRM("W4ABC") D PUT^%W1PRM("ZERONAME",$$INVH^%L1FRM($$CNWEB^%L1FRM(PRM))) D INITUR^W4MENU(2) W 1' varName='PRM' varValue='prm' />
     AskPrice() 
     return
   }

  if ( shid == "TOCUSNAME" )
   {
     if ( rkvl == "" ) { Cnc(); return }

     var prm="w4abc.Sbm;<m:out expr='$G(%ARG("TOCUSNAME"))' />;"+ClrRkv(rkvl)
     var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D KILL^%W1PRM("W4ABC") D PUTCUSNAME^W4PAYVW(PRM) W 1' varName='PRM' varValue='prm' />
     BackHref("HRFVW")
     return
   }

  if ( shid == "CMHDVW" )
   {
     var prm="w4abc.Sbm;"+ClrRkv(rkvl)
     var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D KILL^%W1PRM("W4ABC") D PUT^W4HZMST($$GETP^%W1PRM("HZM"),"HRAED",$$INVH^%L1FRM($$CNWEB^%L1FRM(PRM))) W 1' varName='PRM' varValue='prm' />
     BackHref("HRFVW",parent)
     return
   }

  if ( shid == "CHEKER" )
   {
     var prm="w4abc.Sbm;"+ClrRkv(rkvl)
     var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D KILL^%W1PRM("W4ABC") D CHECKER^W4ABC($$INVH^%L1FRM($$CNWEB^%L1FRM(PRM))) W 1' varName='PRM' varValue='prm' />
     BackHref("HRFVW",parent)
     return
   }

  if ( shid.indexOf("DISC") > -1 )
   {
     var prm="w4abc.Sbm;"+ClrRkv(rkvl)
     var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$PUTDSCFREE^W4SCASK(PRM)' varName='PRM' varValue='prm' />
    
     var hrf=parent.location.href

     if ( hrf.indexOf("w4ordvw.jsp?") > -1 )
     {
      var hrf=HrefWithoutFirst(parent)
      //alert("hrf="+hrf)
      parent.location.replace(hrf)
      return
     }

     if ( shid == "DISCOTH" )
     {
      var pord=POrd()
      if ( pord !== null && pord !== undefined )
      {
       pord.location.reload()
      }
      var to="w4moth.jsp?JB="+GetJB()+"&STEP=2"
      self.location.replace(to)
      return 
     }

     var pbot=PBot()
     //alert("pbot="+pbot+"  shid="+shid ) 
     if ( pbot !== null && pbot !== undefined )
     {
      pbot.ShowMenu()
     }
     return
   }

  if ( shid.indexOf("DEL") > -1 )
   {
     var prm="w4abc.Sbm;"+ClrRkv(rkvl)
     var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D PUTDELFREE^W4SCASK(PRM) W $$GETP^%W1PRM("HZM")_";"_$$GETP^%W1PRM("VZ")' varName='PRM' varValue='prm' />
     a=Trim(a)

     var ord=ParseTxt(a,";",1,1)
     var vz=ParseTxt(a,";",2,2)

     var to='w4delask.jsp?JB='+GetJB()
     to=to+'&PRMDEL=<m:out expr='$G(%ARG("PRMDEL"))' />'
     to=to+'&VZ='+vz
     to=to+'&ORD='+ord
     to=to+'&NP=3'

     var win=self
     var hrf=parent.location.href
     if ( hrf.indexOf("w4ordvw.jsp")>-1 )
     {
      win=parent.fn
      var showord="w4ordvwbda.jsp?JB="+GetJB()+"&ORD="+ord
      self.location.replace(showord)
     } 
     if ( win !== null && win !== undefined )
     {
      win.location.replace(to)
     } 
     return
   }

  var prm="w4abc.Sbm1;"+ClrRkv(rkvl)+"^"+shid+"^"+ur+"^"+prt
  var jb=JB()

  //alert("w4abc: Sbm : prm="+prm)

  var a=<m:serverExec expr='S PRM=$P(PRM,";",2,20) W $$SBM^W4ABC(PRM) D KILL^%W1PRM("W4ABC")' varName='PRM' varValue='prm' />
  a=Trim(a)

  var Opener=self.opener
  //alert("Opener="+Opener+" phrf="+Opener.location.href)
  if ( Opener !== null && Opener !== undefined )
  {
    var parenthrf=Opener.location.href
    //alert("parenthrf="+parenthrf)
    if ( parenthrf.indexOf("w6hzprt.jsp")>-1 )
    {
      CloseWindow(self,1)
      return
    }
  }

  //alert("w4abc: Sbm : a="+a)

  if ( a== "SMALLHD")
  {
   Restore()
   var phd=PHd()
   if ( phd !== null && phd !== undefined ) 
   {
    phd.location.replace("w4menuhd.jsp?JB="+GetJB())
   }
   BackHref("HRFO")
   BotReload()
   return
  }

  if ( a== "CMHD" )
  {
   var prm="w4abc.Sbm-CMHD;"+ClrRkv(rkvl)
   //alert("w4abc.Sbm-CMHD.prm="+prm)
   var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D KILL^%W1PRM("W4ABC") N VL S VL=$$INVH^%L1FRM($$CNWEB^%L1FRM(PRM)) D PUT^W3HZMST(JB,"CMHD",VL) S @$$^W4TMPORD@("MZMNM")=VL W 1' varName='PRM' varValue='prm' />
   //alert("a="+a)
   var phd=PHd()
   if ( phd !== null && phd !== undefined ) 
   {
    phd.location.reload()
   } 
   
   var pbot=PBot()
   if ( pbot !== null && pbot !== undefined ) 
   {
    pbot.location.reload()
   } 

   var ptfr=PTfr()
   if ( ptfr !== null && ptfr !== undefined )
   {
    BackHref("HRFO",ptfr)
   } 
   return
  } // -- END CMHD

  var ain=AIN()
  //alert("w4abc.ain="+ain+"  a="+a)

  if ( !ain )
  {
   if ( parseInt(a) < 2 ) { Restore(); Rest(jb); return }

   if ( parseInt(a)==2 )
   {
     if ( Ezat(prt) && NewAI() )
     { 
      ToAddMenu(txt)
      return 
     }

     txt="<m:out expr='$$CLWEBKV^%L1FRM($G(%ARG("TXT")))' />"
     var nmb=Nmb()
     ShowAdd(jb,nmb,txt)
     return
   }
  }

  if (parseInt(a) == 2 && ain )
  { 
   ToAddMenu(txt,'S')
   return 
  }

  //alert("a="+a + " -> Exit" )  
  if (parseInt(a) > 2 || ain ) { Exit() } // Back to addons level

}

function RestOrdBot(jb)
{
  //alert("RestOrdBot") 
  var pord=POrd()
  if ( pord !== null && pord !== undefined )
  {
   pord.location.reload()
  } 

  ShowBottom(jb)
}

function Rest(jb)
{
   //alert("w4abc.Rest -> VOZVR3")
   var prm="w4abc.Rest"
   var a=<m:serverExec expr='D VOZVR3^W4MENUBT W 1' varName='PRM' varValue='prm' />

   if ( Small() ) 
   {
    var ptfr=PTfr()
    if ( ptfr !== null && ptfr !== undefined )
    {
     ptfr.location.replace("w4hzord.jsp?JB="+GetJB())
    }
    BotReload()
    return
   }

   if ( WindowWasOpened() )
   { 
    var res=BackHref("TOOLD",self)
    //alert("w4abc.Rest.TOOLD.res="+res) 
    if ( !res )
    {
     var parentwnd=WindowOpener()
     if ( parentwnd !== null )
     {
      //alert("parentwnd.hrf="+parentwnd.location.href)
      parentwnd.OrdReload()
      parentwnd.BotReload()
      CloseIfrWindow()
      return
     }
     ReviewW4Menu()
    }
    return
   }
   
   <m:if expr='$$GRITVW^W4PRM'>
    ReviewW4Menu()
    return
   </m:if>

   POrd().ShowMenu()
}


function ShowAdd(jb,nmb,txt)
 {
  KillScrY()
  var txt1=unescape(txt) 
  var prm="w4abc.ShowAdd;"+txt1
  var a=<m:serverExec expr='N TXT1 S TXT1=$$^W4PRMSRV(PRM) D INITUR^W4MENU(3) D PUT^%W1PRM("STPAR",TXT1) W 1' varName='PRM' varValue='prm' />
  var ptfr=PTfr()

  if ( WindowWasOpened() ) ptfr=self

  if ( ptfr !== null && ptfr !== undefined )
  {
   ptfr.location.replace('w4hztsf.jsp?JB='+jb+'&TXT='+escape(txt)) 
  }

  ShowBottom(jb)
 }

function Cnc()
{
  ClearABC()
  
  var Opener=window.opener
  if ( Opener !== null && Opener !== undefined )
  {
   var hrf=Opener.location.href
   if ( hrf.indexOf("w6hzprt.jsp")> -1 )
   {
     CloseWindow(self,1)
     return
   }
  }

  <m:if expr='$G(%ARG("SHID"))["DISC"' >
   Restore()
   var pbot=PBot()
   if ( pbot !== null && pbot !== undefined ) pbot.Back2Menu('POP')
   return
  </m:if>

  <m:if expr='$G(%ARG("SHID"))["DEL"' >
   Restore()
   var hrf=parent.location.href

   if ( hrf.indexOf("w4ordvw.jsp") > -1 )
   {
    parent.location.replace(hrf)
    return
   }

   var to='w4delask.jsp?JB='+GetJB()+'&PRMDEL=<m:out expr='$$GETP^%W1PRM("PRMDEL")' />&VZ=<m:out expr='$$GETP^%W1PRM("VZ")' />&ORD=<m:out expr='$$GETP^%W1PRM("HZM")' />'
   self.location.replace(to)
   return
  </m:if>

  //alert("shid=<m:out expr='$G(%ARG("SHID"))' />")

  <m:if expr='$G(%ARG("SHID"))="SRCH"!($G(%ARG("SHID"))="ZERO")!$$GETP^%W1PRM("SMALLHD")' >
   Restore()
   <m:if expr='$G(%ARG("MENUBT"))'>
   BotReload()
   </m:if>
   <m:if expr='+$G(%ARG("MENUBT"))=0'>
   BotReload("","&SOPT=POP")
   </m:if>

   BackHref("HRFO")
   return
  </m:if>

  <m:if expr='$G(%ARG("SHID"))="CMHD" ' >
   Rest(GetJB())
   return
  </m:if>

  <m:if expr='$G(%ARG("SHID"))="TOCUSNAME"' >
   Restore()
   BotReload()
   BackHref("HRFVW")
   return 
  </m:if>

  <m:if expr='$G(%ARG("SHID"))="CMHDVW"' >
   BackHref("HRFVW",parent)
   return 
  </m:if>

  <m:if expr='$G(%ARG("SHID"))="CHEKER"' >
   var prm="w4abc.Cnc;"
   var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D KILL^%W1PRM("W4ABC") W 1' varName='PRM' varValue='prm' />
   BackHref("HRFVW",parent)
   return
  </m:if>

  Exit('1')
}

function Exit(cnc)
{
    if ( typeof cnc == 'undefined' ) cnc=""

    var jb=JB()
    var to

    Restore()
    var ain=AIN()

    //alert("w4abc.Exit ain="+ain+"  ur="+Ur())
    var ur= parseInt(Ur())

    if (ain && ur < 5 ) 
    {
      <m:if expr='$$^W4SMSHOW="ORD"' >
       to="w4hzord.jsp?JB="+GetJB()
       var ptfr=PTfr()
       if ( ptfr !== null && ptfr !== undefined )
       {
        ptfr.location.replace(to)
       }
       BotReload()
       return
      </m:if>

       to="w4hzai.jsp?JB="+GetJB()+"&TXT1=STPAR0&TXT2="+CurGrAI()
       self.location.replace(to)
    }
    else
    {
       to=GetHrf("TOOLD")
      //alert("w4abc.TOOLD="+to +" ur="+ur )

      if ( to == "" || to.indexOf("<UNDEF")> -1 || to == "PUSTO" )
       {
        Restore() 
        Rest(jb)
        return
       }

       if ( to.indexOf("?")>-1 )
       {
        //alert("ur="+Ur() )
        if ( WindowWasOpened() )
        {
         <m:if expr='($G(%ARG("SHID"))["LV")=0&(+$G(%ARG("NEWTXT"))=0)' >
          self.location.replace(to) 
          return 
         </m:if>

          var ur= parseInt(Ur()) 
          var stpar=StPar()
          var stparlen=stpar.length 
          var cd=CD(stpar)
          
          //alert("ur="+ur+"  stpar="+stpar+" stparlen="+stparlen ) 
          if ( ur == 3 && to.indexOf("w4grit.jsp") < 0 && to.indexOf("w4hztfr.jsp") < 0 && to.indexOf("w4hzprtn.jsp") < 0  )
          {  
            self.location.replace(to)
            return 
          }
          
          var parentwnd=WindowOpener()
          if ( parentwnd !== null )
          {
           parentwnd.OrdReload()
           parentwnd.BotReload()
           CloseIfrWindow()
           return
          }
        } // -- window was opened

        //alert("RestOrdBot")
Rest(jb)
        return

        RestOrdBot(jb)
        if ( to.indexOf("BACK=1")<0 ) to=to+"&BACK=1"
        var ptfr=PTfr()

        if ( ptfr !== null && ptfr !== undefined )
        {
         ptfr.location.replace(to) 
        }
       }
    } 
    
    RestOrdBot(jb)
}

function AskPrice()
{
  var vl="",prm="w4abc.AskPrice"
  vl=<m:serverExec expr='W $$GET^%W1PRM("ZEROPRICE")' varName='PRM' varValue='prm' />
  if ( vl.indexOf("UNDEF") > -1 ) vl=""
  var dl=15
  <m:if expr='$$SUPER^W3PRM'>
  dl=8
  </m:if>
  var to="w4kb.jsp?JB="+GetJB()+"&HEAD=ZEROPRICE&MINUS=1&MAXL="+dl+"&VL="+vl+"&WIDTH=50"
  <m:if expr='+$$1024^W4WDSCR=0'>
  to=to+"&CALC=2!"
  </m:if>
  self.location.replace(to)
}

function Restore()
{ 
  var prm="w4abc.Restore"
  var a=<m:serverExec expr='D KILL^%W1PRM("W4ABC") D INITUR^W4MENU(+$$UR^W4MENU) W 1' varName='PRM' varValue='prm' />
}

function ClearABC()
{ 
  var prm="w4abc.Restore"
  var a=<m:serverExec expr='D KILL^W4ABC W 1' varName='PRM' varValue='prm' />
}

function OnLoad()
{
 var prm='w4abc.OnLoad'
 var a=<m:serverExec expr='D PUT^%W1PRM("W4ABC",1) W 1' varName='PRM' varValue='prm' />
 ShowBottom(GetJB())
 var el=GetId("rkvid")
 if ( el == undefined || el == null ) return
 el.focus()
 el.setSelectionRange(el.value.length,el.value.length);
}

function OnUnload()
{
 var prm='w4abc.OnUnload'
}

function ShowBottom(jb)
{
 if ( typeof jb == 'undefined' ) jb=GetJB()
 BotReload(jb)
}

</script>

</head>

<body onUnload='OnUnload()' onLoad='OnLoad()' style="height:99%;overflow:hidden" >
<m:exec expr='D ^W4ABC($G(%ARG("TXT")))' />

</m:session>
</body>
</html>


