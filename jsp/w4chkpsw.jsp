<html>
<!-- ----------- w4chkpsw ------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='S EEFROM="W4CHKPSW" D ^%W1ARG,^W4CSS' />

<script>
<%@ include file="w1procg.jsp" %>
<%@ include file="w4proc.jsp" %>
<%@ include file="w4digit.jsp" %>

function BodyLoad()
{
 
}

function GetOrd()
{
 return "<m:out expr='+$G(%ARG("ORD"))' />"
}

function ShowMsg(a)
{
 if (+a==-1 ) { MsgP("NOTORDER"); return ; }
 MsgP("MVERROR",+a)
}

function OnKeyPress(ev)
{
 var cd=ev.keyCode
 if (!cd) cd=ev.which
 if ( EnterPressed(cd) ) { SbmPsw() ; return }
}

function MsgP(Txt,Prm,Style,wd,hg,left,top,kind)
 {
   MsgA(Txt) 
   return
 }

function MsgI(Txt,Prm,Style,wd,hg,left,top,kind)
 {
  var win=parent
  var id="ifrmsg"
  MsgIfr(win,id,Txt,Prm,Style,wd,hg,left,top,kind)
 }


function SbmPsw()
{
  var psw=GetId("pswid")
  var pswvl=GetVl("pswid")

  <m:if expr='$$USBIO^W4CHKPSW'>
   pswvl=GetVl("rkvid")
  </m:if>

  var lvl='<m:out expr='$G(%ARG("LVL"))' />'
  if ( lvl == '' ) { lvl='2'; }
  prm="w4chkpsw.SbmPsw;"+pswvl+";"+lvl+";SbmPsw"
  //alert("SbmPsw.prm="+prm)
  var a=<m:serverExec expr='S PRM=$P(PRM,";",2,20) W $$CHECKPSW^W4CHKPSW(PRM)' varName='PRM' varValue='prm' />
  a=Trim(a)
  //alert("SbmPsw.a="+a)

  if ( a !== "1")
  { 
   if ( +a == .5 )
   { 
    MsgI("PSWLEVELWRONG")
   }
   else
   {
    MsgI("PSWINVALID")
   } 

   if ( lvl == "CHNISCR" )
   {
     RestChBox("ISCR",parent)
     setTimeout('parent.HideIsCrIfr()',2000)
     return
   }

   if ( psw !== null && psw !== undefined ) psw.value=""

   <m:if expr='$$NO^W4TBLET1'>
   var pswid=document.getElementById('pswid')
   if ( pswid !== null && pswid !== undefined ) 
   {
   setTimeout("document.getElementById('pswid').focus()",2000)
   }
   </m:if> 
   return;
  }

   if ( lvl == "DELORDPSW" )
   {
     parent.DelItems()
     return
   }

  //alert("w4chkpsw.PSWOK")
  PswOK(lvl)
} 

function PswOK(lvl)
{ 
  var prm="w4chkpsw.PswOK" 
  var a=<m:serverExec expr='D:$$GETP^%W1PRM("WASPSW")=0 PUT^%W1PRM("WASPSW",2) W 1' varName='PRM' varValue='prm' />
  //alert("WASPSW")
  var vt='<m:out expr='$G(%ARG("VT"))' />'
  var ordnom='<m:out expr='$G(%ARG("ORD"))' />'
  //alert("vt="+vt+" lvl="+lvl)

  if (vt == 'MOVE')
   {
     self.location.replace("w4ordvwfn.jsp?JB="+GetJB()+"&ORD="+ordnom+"&VT=MOVE")
     return;
   }

  if ( vt == 'DEL' )
   {
     if ( PartBill(ordnom) )
     {
      var prm="w4chkpsw.PswOK;"+ordnom
      //alert("prm="+prm)
      var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$DELPARTBILL^W4ORDVFN(PRM)' varName='PRM' varValue='prm' />
      //alert("w4chkpsw.PswOK.Del.a="+a)
      ReturnToPay()
      return
     }

     var to="w4delask.jsp?JB="+GetJB()+"&VZ=ASK&FIRST=1&PRMDEL=<m:out expr='$G(%ARG("PRMDEL"))' />&ORD="+ordnom
     //alert("w4chkpsw.PswOK.to="+to)
     self.location.replace(to)
     return;
   }

  if ( vt == 'DISCOTH' )
   {
     self.location.replace("w4moth.jsp?JB="+GetJB()+"&VZ=ASK&FIRST=1&STEP=1")
     return;
   }

  if ( vt == 'COPY' )
   {
     /*
     <m:if expr='$$HZM^W4MSD($G(%ARG("ORD")))'>
      self.location.replace("w4copyask.jsp?JB="+GetJB()+"&VZ=ASK&FIRST=1&ORD="+ordnom )
     </m:if>
     */
     <m:if expr='$$HZM^W4MSL($G(%ARG("ORD")))'>
      PutHrf("HRF",OrdDetFirst())
      var prm="w4chkpsw.COPY;"+ordnom
      var lkh='<m:out expr='$$NMB^W4HZMST($G(%ARG("ORD")))' />'

      var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D COPYORD^W4MENU(PRM,"HIST") W 1' varName='PRM' varValue='prm' />
      setCookie("BIGORDTIME"+GetJB(),'1',1)
      var to="w4menu.jsp?JB="+GetJB()+"&FIRST=1"

      <m:if expr='$$GETP^%W1PRM("CUSTLASTORDS")' >
       var to="w3orddet.jsp?JB="+GetJB()+"&W4LKH=1&LKH="+lkh+"&CODE="+lkh+"&FIRST=1"
       var prm="w4chkpsw.Copy"  
       var a=<m:serverExec expr='D KILL^%W1PRM("CUSTLASTORDS") W 1' varName='PRM' varValue='prm' />
      </m:if>

      var pp=parent.parent
      if ( pp !==null && pp !== undefined )
      {
       pp.location.replace(to)
       return
      }

      parent.location.replace(to)
     </m:if>
     
     return;
   }

  if ( vt == 'CP' )
   {
    var prm="CpAll"
    var a=<m:serverExec expr='W $$CP^W4ORDVFN' varName='PRM' varValue='prm' />
    //alert("a="+a) 
    if ( +a<1 )
    { 
     ShowMsg(a)
     self.location.replace("w4ordvwfn.jsp?JB="+GetJB()+"&ORD="+GetOrd())
     return
    }

    parent.location.replace("w4hzgmlz.jsp?JB="+GetJB()+"&PR800=0")
   }


  //alert("vt="+vt)
  if ( !isNaN(vt) )
  {
   if ( +vt >0 )
    {
     var vz
     if (+vt==4) { vz="CUST" }
     else { vz="SUM" }

     var vl=0

     //alert("w4chkpsw. vt="+vt+"  vz="+vz)

     if ( +vt !== 6 ) // -- not discount ( vt  - ???????????????? )
     {
      var prm="w4chkpsw.SbmPsw;"+vt 
      vl=<m:serverExec expr='S VT=$P(PRM,";",2) D PUTDFLT^W4TMPPAY(VT,$S(VT=2:"CHS",VT=2.5:"BNK",VT=6:"HNH",1:"SUM"),$$ITRA^W4HZMST(+$$GET^%W1PRM("HZM"))) D:VT=2 PUTDFLT^W4TMPPAY(VT,"DATP","DDMMYY") W 1' varName='PRM' varValue='prm' />
     } 

     parent.location.replace("w4pay.jsp?JB="+GetJB()+"&VT="+vt+"&VZ="+vz)
     return;
    } 
  }

  // ---------------------- NO VT ---------------- //

  var phrf=parent.location.href
  //alert("lvl="+lvl+"  phrf="+phrf)

  if ( lvl == "ZERO" && phrf.indexOf("w3mnp.jsp") > -1 )
  {
   var to="w3hzprtn.jsp?JB=<m:out expr='$G(JB)' />&NMB=00000&MENU=1&CDKV=&SRCH=0"
   self.location.replace(to)
   return 
  }

  if ( lvl == "DELPAYMPSW" )
  { 
   var to="w4delpaym.jsp?JB="+GetJB()+"&VZ=ASK&FIRST=1"
   self.location.replace(to)
   return
  }

  if ( lvl == "POPITEND" )
  { 
   var hrf=parent.location.href
   PutHrf("HRFB-S",hrf)
   var to="w4prtend.jsp?JB="+GetJB()+"&FIRST=1"
   parent.location.replace(to)
   return
  }

  if ( lvl == "FNDO" )
  { 
   var hrf=parent.location.href
   parent.FindOrder1()
   return
  }

  //parent.PswOk(lvl)
  //alert("parent.PswOk")

  //alert("w4chkpsw.PswOK.lvl="+lvl)
  parent.ifrHide("MUST")
  parent.PswOk(lvl)
}

function ClrPsw()
{
 setCookie("PSW"+GetJB(),"",0)
 setCookie("PROTECT"+GetJB(),"",0)
}

function Back()
{
  CncPsw()
}

function CncPsw()
{
  var vt='<m:out expr='$G(%ARG("VT"))' />'
  var ordnom='<m:out expr='$G(%ARG("ORD"))' />'
  //alert("CncPsw: vt="+vt )

  if ( vt !== '' ) ClrPsw()

  if ( vt == 'DEL' )
   {
     var prm="CncPsw-DEL"
     var a=<m:serverExec expr='D KILL^%W1PRM("SHID") W 1' varName='PRM' varValue='prm' />
     var pord=parent.ord
     //alert("pord1="+pord)  
     if ( pord == null || pord == undefined ) pord=parent.parent.ord
     //alert("pord2="+pord)  
     if ( pord !== null && pord !== undefined )
     {
      var hrford=pord.location.href
      hrford=HrefWithoutPrmS(hrford,"&NOIMG")
      pord.location.replace(hrford)
     }

     if (BackHref("HRFN")) return

     hrf="w4ordvwfn.jsp?JB="+GetJB()+"&ORD="+ordnom
     self.location.replace(hrf)
     return
   }

  if ( vt == 'MOVE')
   {
     
     var to= "w4ordvwfn.jsp?JB="+GetJB()+"&ORD="+ordnom
     self.location.replace(to)
     return
   }

  if ( vt == 'COPY' || vt == 'CP' )
   {
     BackHref("HRFN")
     return
   }

  if ( vt == 'DISCOTH' )
   {
     parent.bot.Back2Menu()
     return
   }

  if ( +vt >0 )
   {
    self.location.replace("w4payfn.jsp?JB="+GetJB())
    return;
   } 

  //alert("cnc0")
  var pswcook= getCookie("PSW"+GetJB())
  //alert("pswcook="+pswcook)
  var idifr='<m:out expr='$G(%ARG("MYID"))'/>'

  if ( pswcook !== '' )
  {
   //alert("cnc")
   ClrPsw()
   if ( typeof parent.PswCnc == 'function' ) { parent.PswCnc() ; return }
   parent.ifrHide("MUST",idifr)
   return
  }

  var ord=getCookie("DLVORD"+GetJB())

  if ( ord !== null && ord !== undefined )
  {
   if ( !isNaN(ord) )
   {
    if ( ord>0 ) 
     {
      if ( typeof parent.PswCnc == 'function' ) parent.PswCnc()
      parent.ifrHide("MUST",idifr)
      return
     }
   } 
  }

  ClrPsw()

  //alert("cnc1")
  var phrf=parent.location.href

  if ( phrf.indexOf("w3mnp.jsp") > -1 )
  {
    BackHref("HRFP3")
    return
  }  

  if ( phrf.indexOf("w4rpr.jsp") > -1 )
  {
    parent.Back()
    return
  }  

  var lv='<m:out expr='$G(%ARG("LVL"))' />'
  if ( lv == "CHNISCR" )
  {
    RestChBox("ISCR",parent)
  }

  var fnc=parent.ifrHide
  if ( typeof fnc == 'function' ) 
  {
   <m:if expr='$G(%ARG("INPCMNT"))'>
    GetId("inputcomments",parent.parent.hd).checked=false
   </m:if>

   parent.ifrHide("MUST",idifr)
  }
}

function RestBgColor()
 {
   var prm="w4chkpsw:CncPsw"
   var delitm=<m:serverExec expr='W $$GET^%W1PRM("DELITM") D KILL^%W1PRM("DELITM")' varName='PRM' varValue='prm' />
   if ( delitm.indexOf("UNDEF")>-1 || delitm.length == 0 ) return
   var Nst=ParseTxt(delitm,";",2,2) 
   var bgcolor=ParseTxt(delitm,";",6,6) 
   //alert("Nst="+Nst+"  bgcolor="+bgcolor)
   var pord=parent.ord
   if ( pord !== null && pord !== undefined )
   {
    pord.document.getElementById("TblOrd").rows[Nst].style.backgroundColor=bgcolor
    pord.DelNoEd()
   }
   return ;
 }

function ClickDigit(dg)
{
 GetId("pswid").value=GetVl("pswid")+dg
 //alert("dg="+dg+"  psw="+GetVl("pswid"))
}

function DelDigit(dg)
{
 var vl=GetVl("pswid")
 var len=vl.length
 if (len<1) return;
 GetId("pswid").value=vl.substr(0,len-1)
}

function Ready()
{
  GetId("resmsg").innerHTML="WAITING ..."
  var prm="w4bio.Ready"
  //alert("Ready")
  var a=<m:serverExec expr='N A S A=$$BIO^W4CHKPSW S:A="" A="<PUSTO>" W A' varName='PRM' varValue='prm' />
  a=Trim(a)
  if ( a== "<PUSTO>" ) a=""
  //alert("a="+a) 
  if ( isNaN(a.substr(0,1)) )
  {
    MsgI(a)
    return
  }

  GetId("rkvid").value=a
  SbmPsw(a)
}

function OnLoad()
{
 <m:if expr='$$USBIO^W4CHKPSW' >
  setTimeout("Ready()",300)
  return
 </m:if>

 <m:if expr='$$NO^W4TBLET1'>
 var pswid=GetId("pswid")
 if ( pswid !== null && pswid !== undefined ) pswid.focus() 
 </m:if>
}

</script>

</head>
<body onLoad='OnLoad()' style='overflow:hidden'>
<m:if expr='$$NOCHKPSW^W4CHKPSW($G(%ARG("LVL")))' >
 <script>
  //alert('LVL=<m:out expr='$G(%ARG("LVL"))' />')
  PswOK('<m:out expr='$G(%ARG("LVL"))' />')
 </script>
</m:if>

<m:if expr='$$NOCHKPSW^W4CHKPSW($G(%ARG("LVL")))=0' >
 <m:exec expr='D ^W4CHKPSW' />
</m:if>

<iframe name="cwindow" id="ifrmsg" class="ifr"></iframe>

</m:session>
</body>
</html>


