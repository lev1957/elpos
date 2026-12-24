
<html>
<!--  ----------- w4ordvwfn.jsp ------------- -->      
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<m:exec expr='D INIT^W4ORDVFN' /> 

<script>
<%@ include file="w1procg.jsp" %>
<%@ include file="w4proc.jsp" %>
<%@ include file="wbproc.jsp" %>

function MsgI(Txt,Prm,Style,wd,hg,left,top,kind)
{
  if ( parent.ord !== null && parent.ord !== undefined )
  {
   //alert("ord.msgi")
   parent.ord.MsgI(Txt,Prm,Style,wd,hg,left,top,kind)
  }
}

function GetOrd()
{
 return "<m:out expr='+$G(%ARG("ORD"))' />"
}

function GetNmbOrd()
{
  var nmb='<m:out expr='$$NMB^W4HZMST(+$G(%ARG("ORD")))' />'
  return nmb
}

function OrderClosed()
{
 return "<m:out expr='+$$^W4CLOSE(%ARG("ORD"))' />"
}

function TableIsBusy() // -- anybody working with table now
 {
   var nmb=GetNmbOrd()

   //alert("TableIsBusy: nmb="+nmb)
   var prm="w4orvwfn.TableIsBusy;"+nmb
   var a=<m:serverExec expr='N NMB S NMB=$$^W4PRMSRV(PRM) W $$BUSY^W4KLFL(NMB)' varName='PRM' varValue='prm' />
   //alert("TableIsBusy: a="+a)
   if ( a !== '0' )
    {
      MsgI("TABLEISBUSY",a)
      return true;
    }
   prm="w4orvwfn.TableIsBusy1;"+nmb
   a=<m:serverExec expr='N NMB S NMB=$$^W4PRMSRV(PRM) D SET^W4KLFL(NMB) W $$^W4HZFR(NMB)' varName='PRM' varValue='prm' />
   //alert("a="+a)
   return false;
 }

function TableIsOpen()
 {
   var nmb=GetNmbOrd()
   //alert("TableIsOpen: nmb="+nmb)
   var prm="w4orvwfn.TableIsOpen;"+nmb
   var a=<m:serverExec expr='N NMB S NMB=$$^W4PRMSRV(PRM) W $$^W4HZFR(NMB)' varName='PRM' varValue='prm' />
   //alert("TableIsOpen: a="+a)
   if ( a !== '0' && a !== GetOrd() )
    {
      return true;
    }
   return false;
 }

function EditOrderHeader()
{
 if ( TableIsBusy() ) return ;

 setCookie("DLVEDIT"+GetJB(),'1',1)
 var hrf=HrefWithoutFirst(parent)
 PutHrf("DLVEDIT",hrf)
 var to="w3orddet.jsp?JB="+GetJB()+"&ORD="+GetOrd()+"&LKH="+GetNmbOrd()+"&W4LKH=1&DLVEDIT=1"

 <m:if expr='$$CLOSE^W4HZMST($$GETP^%W1PRM("HZM"))' >
 to=to+"&SHOW=1"
 </m:if>
 parent.location.replace(to)
}

function EditOrderTime()
{
 if ( TableIsBusy() ) return ;
 setCookie("PSW"+GetJB(),"ORDTIME",1)
 ShowPsw()
}

function EditOrdTime()
{
 var hrf=HrefWithoutFirst(parent)
 PutHrf("HRFORD",hrf)

 var to="w4edtime.jsp?JB="+GetJB()+"&ORD="+GetOrd()
 parent.location.replace(to)
}

function EditOrder()
{
 if ( TableIsBusy() ) return ;
 
 setCookie("DLVEDIT"+GetJB(),'1',1)

 <m:if expr='$$MM^W4PRM' >
  var prm="w4ordvwfn.EditOrder"
  var a=<m:serverExec expr='W $$PUTMSD^W4ORDVFN' varName='PRM' varValue='prm' />
  //alert("PUTMSD")
 </m:if>

 var to="w4menu.jsp?JB="+GetJB()+"&ORD="+GetOrd()+"&FIRST=1"

 <m:if expr='$$^W4HZMH(+$$GETP^%W1PRM("HZM"))'>
  to=to+"&HZMH=1"
 </m:if>

 parent.location.replace(to)
}

function ClearAndUpdateOrder()
{
  var prm="w4ordvwfn.ClearAndUpdateOrder;<m:out expr='$G(%ARG("ORD"))' />"
  var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D PUT^%W1PRM("CLRORD",PRM) W 1' varName='PRM' varValue='prm' />
  EditOrder()
}

function Fire()
{
  <m:if expr='$$NOSHOWFIRE^W4OPT' >
   var prm="w4opt.Fire"
   var a=<m:serverExec expr='D SENDFIREVW^W4OPT(1) W 1' varName='PRM' varValue='prm' />
   setTimeout('MsgI("FIREPRINTED")',1000)
   parent.ord.location.reload()
   return 
  </m:if>

 noIfrHide=0;
 var fr=document.getElementById("ifr")
 var to="w4choiceprn.jsp?JB="+GetJB()+"&ORDVW=1&FIRE=1&FIRST=1"
 fr.src=to
 fr.style.left="2%"
 fr.style.width="96%"
 fr.style.height="90%"
 fr.style.top="5%"
 fr.style.backgroundColor="white"
 fr.style.visibility="visible"

}

function WillPay(ord,vp)
{
 var prm="w4ordvwfn.WillPay;"+ord+";"+vp
 //alert("prm="+prm)
 var hzmh=<m:serverExec expr='N HZM,VP S PRM=$$^W4PRMSRV(PRM) S HZM=$P(PRM,";"),VP=$P(PRM,";",2) D:VP PUT^W3HZMST(JB,"CODTS",VP),PUT^W4HZMST(HZM,"CODTS",VP) W +$$^W4HZMH(HZM)' varName='PRM' varValue='prm' />
 hzmh=Trim(hzmh)

 //alert("hzmh="+hzmh)

 if ( hzmh == '1' )
 {
   Send2Mail(ord)
   return
 }

 //var to="w4ordvw.jsp?JB="+GetJB()+"&ORD="+ord

 var pptdord=GetId("tdord"+ord,parent.parent)
 if ( pptdord !== null && pptdord !== undefined )
 {
   var hrf=parent.parent.location.href
   hrf=HrefWithoutPrmS(hrf,"&CUR")
   hrf=hrf+"&CUR="+ord
   parent.parent.location.replace(hrf)
   return
 }

 //alert(parent.parent.location.href)
 var to=OrdDetFirst()
 parent.location.replace(to)
}

function ShowPayments()
{
 Payments()
}

function Payments()
{
 if ( TableIsBusy() ) return ;
 
 if ( !ChkMinOrd() ) return ;

 if (!PartBill(GetOrd()) &&( +OrderClosed() == 1 || GetNmbOrd().length>3 ) )
 {
  var hrfback=HrefWithoutFirst(parent)
  PutHrf("HREF-S",hrfback)
 }

 if ( LastPartBill(GetOrd()) )
 {
   //alert("SetLastPartBill")
   SetLastPartBill()
 }

 BeforePaySending()

 <m:if expr='$$USRESTEMV^W4OPT&($D(@$$^W4ORD@(+$$GETP^%W1PRM("HZM"),"RESTEMV"))=0)'>
  var restemv=confirm(Txt4Msg("RESTEMV?"))
  if ( restemv )
  {
    var prm="w4opt.RestEMV"
    var a=<m:serverExec expr='W $$RESTEMV^W4OPT' varName='PRM' varValue='prm' />
    if ( a !=='0' ) { MsgA("ERROR "+a) }
    else { MsgA("DONE") }
  }
 </m:if>

 parent.location.replace("w4pay.jsp?JB="+GetJB()+"&ORD="+GetOrd()+"&ORDVW=1&FIRST=1")
}

function DiscountPercent()
{
 setCookie("PSW"+GetJB(),"DISC",1)
 ShowPsw("H")
}

function DiscNis()
{
 setCookie("PSW"+GetJB(),"DISCNIS",1)
 ShowPsw("H")
}

function Account(Eng)
{
 if ( !ChkMinOrd() ) return
 
 if ( typeof Eng == 'undefined' ) Eng=''

 <m:if expr='$$DMSHMSD^W4PRM' >
  var prm="w4ordvwfn.Account"
  var dmsah=<m:serverExec expr='W $$DMSAH^W3HZMST(JB)' varName='PRM' varValue='prm' />
  if ( dmsah == "" ) dmsah='<m:out expr='$$DMSHMSD^W4PRM' />'
  self.location.replace("w4kb.jsp?JB="+GetJB()+"&HEAD=DMSHMSD&VL="+dmsah+"&MAKOR=FN")
  return
 </m:if>

 var ord=GetOrd()
 //alert("w4ordvwfn.Account.ord="+ord)

 if ( OrderHasParts(ord) )
 {
   var prm="w4ordvwfn.Account-Parts;"+Eng
   a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D PUT^%W1PRM("HSBENG",PRM) W 1' varName='PRM' varValue='prm' />
   Payments()
   return
 }

 if ( LastPartBill(ord) )
 {
   //alert("SetLastPartBill")
   SetLastPartBill()
 }

 BeforePaySending()

 PrintAccount(Eng)
}

function PrintAccount(Eng)
{
  //alert("PrintAccount")
  if ( typeof Eng == 'undefined' ) Eng=""

  <m:if expr='$$ASKHBMDP^W4OPT'>
   var to="w4choiceprn.jsp?JB="+GetJB()+"&HSB=1&FIRST=1&FUNC=parent.PrintBill("+Eng+")"
   CallIfr(to,"ifr",self,100,"90%","90%","2%","5%")
   return
  </m:if>

  PrintBill(Eng)
}

function PrintBill(Eng)
{
  //alert("PrintBill")
  if ( typeof Eng == 'undefined' ) Eng=""

  var prm="w4ordvwfn.Account;"+Eng
  a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D PUT^%W1PRM("HSBENG",PRM) W $$PCHSB^W4MENUBT($$GETP^%W1PRM("HZM"))' varName='PRM' varValue='prm' />
  //alert("a="+a)
  if ( +a < 1 && +a >-20 )
   { MsgI("ACCOUNTNOTPRINTED") } 
  else
   { MsgI("ACCOUNTPRINTED") } 

  
  parent.bot.location.replace("w4ordvwbt.jsp?JB="+GetJB()+"&ORD="+GetOrd())

  setTimeout('Return()',1000)
}

function Return()
{
  if ( PartBill(GetOrd()) )
  { 
    //alert("ReturnToPay")
    ReturnToPay()
    return
  }

  <m:if expr='+$$FAST^W4MTAW($$GETP^%W1PRM("NMB"))=0'>
  Exit("")
  </m:if>
}

function PrintInvoiceCopy(ord,show)
{
 if ( typeof show == 'undefined' ) show='0'
 var prm="w4ordvwfn.PrintInvoiceCopy;"+ord
 
 if ( show == '1' )
 {
  CallIfr("w4pchbp.jsp?JB="+GetJB()+"&ORD="+ord+"&WIN=IFR","ifrmsg",parent.ord,200,"98%","98%")
  return
 }

 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D ^W4PCHB(PRM,0) W 1' varName='PRM' varValue='prm' />
 a=Trim(a)
 if ( a== '1')
  { MsgI("INVOICEPRINTED");
    return;
  }

}

function PrintOrderCopy()
{
  var ord=GetOrd()
  var to="w4ordvwfn.jsp?JB="+GetJB()+"&ORD="+ord+"&VT=PRNORD"
  //alert("to="+to)
  self.location.replace(to)
}

function PrintOrderCp(ord,part)
{
 if ( typeof part == 'undefined' ) part ='0'
 //var ord=GetOrd()
 //alert("ord="+ord)
 var prm="w4ordvwfn.PrintOrderCopy;"+ord+";"+part
 //alert("prm="+prm)

 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$PRINTBON^W4MENUBT(PRM)' varName='PRM' varValue='prm' />
 //alert("a="+a)
  if ( a < 1 )
   { MsgI("ORDERNOTPRINTED") } 
  if ( a== 1 )
   { MsgI("ORDERPRINTED") } 

   Back()
}

function PrintDlvDocCopy(ord,noprice)
{
 if ( typeof noprice == 'undefined' ) noprice='0'
 var prm="w4ordvwfn.PrintDlvDocCopy;"+ord+";"+noprice
 var a=<m:serverExec expr='N HZM,NOPRICE S HZM=$$^W4PRMSRV(PRM) S NOPRICE=$P(HZM,";",2),HZM=+HZM D PUT^%W1PRM("NOMHTM",NOPRICE) D PRINTDLVDOC^W4DLVORD(HZM) D KILL^%W1PRM("NOMHTM") W 1' varName='PRM' varValue='prm' />
 if ( a < 1 )
  { MsgI("DLVDOCNOTPRINTED") } 
 if ( a== 1 )
  { MsgI("DLVDOCPRINTED") } 
} 

function Print(ord)
{
  var to="w4prndocs.jsp?JB="+GetJB()+"&ORD="+ord

  CallIfr(to,"ifr",self,10,"98%","98%","1%","1%")
}


function Dlv(nmb)
{
 if ( nmb.length >3 ) return true
 return false 
}

function ClosedOrd()
{
  var cls='<m:out expr='$$CLOSE^W4HZMST(+$G(%ARG("ORD")))' />'
  if ( +cls >1 ) return true
  return false
}

function DeleteOrder(prm)
{
 // prm = 0 - delete closed order,
 //      =1 - delete & restore cl.order
 //      =2 - delete full open order
 //      =3 - delete items
 //      =5 - zicuy helki
 //alert("w4ordvwfn.DeleteOrder.prm="+prm )
 //

 var b=TableIsBusy()
 if (b) return ;

 var b=TableIsOpen()
 //alert( "dlv="+ Dlv(GetNmbOrd()) + " close="+ClosedOrd() + " b="+b)

 var ord=GetOrd()
 
 if (b && !Dlv(GetNmbOrd()) && ClosedOrd() && !PartBill(ord) )
  {
    MsgI("TABLEOPENEDNODELETE",GetNmbOrd())
    return
  }

 var prm1="w4ordvwfn.DeleteOrder;"+ord
 //alert("prm1="+prm)
 var ifdel=<m:serverExec expr='N ORD S ORD=$$^W4PRMSRV(PRM1) W $$^W4IFDEL(ORD)&(+$$DELDEL^W4PRM=0)' varName='PRM1' varValue='prm1' />
 //alert("ifdel="+ifdel)
 if ( +ifdel >0 )
  {
    MsgI("ALREADYDELETED",ifdel)
    return
  }
 
 //alert("DeleteOrder. prm="+prm )

 if ( +prm < 2 || +prm == 4 || +prm==5 || PartBill(ord) || ClosedOrd() )
  {
   //alert("PswDelOrder")
   PswDelOrder(ord,prm)
   return
  }
 else 
  {
   var to="w4ordvwfn.jsp?JB="+GetJB()+"&ORD="+ord+"&VT=DEL&PART=<m:out expr='$G(%ARG("PART"))'/>"
   //alert("to="+to)
   self.location.replace(to)
  }

}

function PswDelOrder(ord,prm)
 {
  //  prm = 0 - delete full closed order
  //        1 - delete & restore full closed order
  //        2 - delete full open order
  //        3 - items
  //        5 - zicuy helki

  var lvl="B"
  <m:if expr='$G(@$$^W4PRM@("BITORD3"))'>
  if ( +prm < 2 ) lvl=3
  </m:if>

  var act="DEL" 

  var to="w4chkpsw.jsp?JB="+GetJB()+"&ORD="+ord+"&VT="+act+"&LVL="+lvl+"&PRMDEL="+prm
  //alert("w4ordvwfn.PswDelOrder.to="+to)
  self.location.replace(to)
 } 

function RestoreOrder(ord)
{
 var b=TableIsBusy()
 if (b) return ;

 var b=TableIsOpen()
 if (b && !Dlv(GetNmbOrd()) && ClosedOrd() )
  {
    MsgI("TABLEOPENEDNORESTORE",GetNmbOrd())
    return
  }

 setCookie("PSW"+GetJB(),"DELDEL;"+ord+";"+GetNmbOrd(),1)
 ShowPsw()

}

function MoveTable(ord,nmb)
 {
  var b=TableIsBusy()
   //alert ("b="+b+"  prm="+prm)
   if ( b ) return ;
   var prm1="w4ordvwfn.MoveTable;"+ord
   var ifdel=<m:serverExec expr='N ORD S ORD=$$^W4PRMSRV(PRM1) W $$^W4IFDEL(ORD)' varName='PRM1' varValue='prm1' />
   //alert("ifdel="+ifdel)
   if ( +ifdel > 0 )
    {
     MsgI("ALREADYDELETED",ifdel)
     return
    }

    <m:if expr='$G(@$$^W4PRM@("NOMVPSW"))!(+$G(@$$^W4PRM@("PSWHV"))=0)' >
     self.location.replace("w4ordvwfn.jsp?JB="+GetJB()+"&ORD=<m:out expr='$G(%ARG("ORD"))' />&VT=MOVE")
     return
    </m:if>

    self.location.replace("w4chkpsw.jsp?JB="+GetJB()+"&ORD="+ord+"&VT=MOVE&LVL=M")
 } 

function CopyOrder()
{
  var nmb=GetNmbOrd()
  if ( TableIsOpen() && !Dlv(nmb) )
  {
    MsgI("TABLEOPENEDNOCOPY",nmb)
    return
  }

  var hrf=HrefWithoutFirst(self)
  PutHrf("HRFN-S",hrf)

  self.location.replace("w4chkpsw.jsp?JB="+GetJB()+"&ORD="+GetOrd()+"&LVL=2&VT=COPY")
  return

} 

function CpOrd()
{
  var nmb=GetNmbOrd()
  var hrf=HrefWithoutFirst(self)
  PutHrf("HRFN-S",hrf)

  self.location.replace("w4chkpsw.jsp?JB="+GetJB()+"&ORD="+GetOrd()+"&LVL=2&VT=CP")
  return
} 

function ShowPsw(lvl)
{
 if ( typeof lvl == 'undefined' ) lvl='2'

 noIfrHide=0;
 var fr=document.getElementById("ifr")
 var to="w4chkpsw.jsp?JB="+GetJB()+"&LVL="+lvl
 fr.src=to
 //alert("w4chkpsw.to="+to)
 fr.style.left="2%"
 fr.style.width="96%"
 fr.style.height="90%"
 fr.style.top="5%"
 if ( TabletValue() == '2' ) 
 {
  fr.style.height="50%"
  fr.style.top="10%"
 }
 fr.style.backgroundColor="white"
 fr.style.visibility="visible"
 fr.style.overflow="hidden"
 //alert(1)
}


function ShowDiscount()
{
 PutHrf("HRFOPT",self.location.href)

 noIfrHide=0;
 var fr=GetId("ifr",parent.ord)
 setCookie("ORDVW"+GetJB(),1,1)
 var to="w4discount.jsp?JB="+GetJB()+"&VZ=ASK&FIRST=1"
 fr.src=to
 //alert("src="+fr.src)
 fr.style.left="52%"
 fr.style.width="<m:out expr='$$^W4KF(350)' />px"

 fr.style.height="90%"
 fr.style.top="5%"

 if ( +TabletValue() == 2 )
 {
   fr.style.height="60%";
   fr.style.top="10%"
   fr.style.left="10%"
 }

 fr.style.backgroundColor="white"
 fr.style.visibility="visible"
 //alert("ShowDisc")
}

function PswOk()
{
  var a=getCookie("PSW"+GetJB())
  //alert("PswOk.a="+a)

  if ( a == "ORDTIME")
  {
    EditOrdTime()
    return
  }

  if ( a== "DISC" )
   {
    ShowDiscount('')
    return
   }

  if ( a== "DISCNIS" )
   {
    if ( LastPartBill(GetOrd()) )
    {
      SetLastPartBill()
    }

    var to="w4pay.jsp?JB="+GetJB()+"&VT=6&VZ=SUM&FIRST=1&DISCNIS=1"
    parent.location.replace(to)
    return
   }

   
  if ( ParseTxt(a,";",1,1) == "DELDEL" )
   {
    var ord,nmb
    ord=ParseTxt(a,";",2,2)
    nmb=ParseTxt(a,";",3,3)
    var prm='w4ordvwfn.PswOk;'+ord
    var res=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$^W4DELDEL(PRM)' varName='PRM' varValue='prm' />
    res=Trim(res)
    if ( res !== '1' )
    {
      MsgI(res)
      return
    }

    to="w4menu.jsp?JB="+GetJB()+"NMB="+nmb+"&FIRST=1"
    parent.location.replace(to)
    return
   }

  if ( ParseTxt(a,";",1,1) == "COURIER" )
  {
   var hrf=parent.location.href
   PutHrf("HRFVW-S",hrf)
   var ord='<m:out expr='$G(%ARG("ORD"))' />'
   self.location.replace("w4chncour.jsp?JB="+GetJB()+"&ORD="+ord)
  }

  if ( ParseTxt(a,";",1,1) == "MKBL" )
  {
   var hrf=parent.location.href
   PutHrf("HRFVW-S",hrf)
   var ord='<m:out expr='$G(%ARG("ORD"))' />'
   self.location.replace("w4chnmkbl.jsp?JB="+GetJB()+"&ORD="+ord)
  }

  if ( ParseTxt(a,";",1,1) == "ACKCREDIT" )
  {
   var hrf=self.location.href
   PutHrf("HRFVW-S",hrf)
   var ord='<m:out expr='$G(%ARG("ORD"))' />'
   var tempcred=getCookie("TEMPCRED"+GetJB())
   setCookie("TEMPCRED"+GetJB(),"",0)

   if ( tempcred == null || tempcred == undefined ) tempcred = '0'

   CreditAck(ord,tempcred)
  }
}

function ChangeWaiter(ord)
{
  var prm="w4ordvwfn.ChangeWaiter;"+ord
  var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D PUT^%W1PRM("CHNWTR",PRM) W 1' varName='PRM' varValue='prm' />
  parent.location.replace("w4hzgmlz.jsp?JB="+GetJB()+"&PR800=0")
}

function AckCredit(ord,tempcred)
{
  if ( typeof tempcred == 'undefined' ) tempcred=0
  if ( tempcred == '1' ) setCookie("TEMPCRED"+GetJB(),'1',1)

  setCookie("PSW"+GetJB(),"ACKCREDIT",1)
  ShowPsw()
}

function ChangeCourier(ord)
{
  setCookie("PSW"+GetJB(),"COURIER",1)
  ShowPsw()
}

function ChangeMkbl(ord)
{
  setCookie("PSW"+GetJB(),"MKBL",1)
  ShowPsw()
}


function ChangeGuestsQn()
{
   if ( parent.ord !== null && parent.ord !== undefined )
   {
    parent.ord.Soadim("MV")
   }
   var prm="w4ordvwfn.ChangeGuestsQn"
}

function MyCheckOrder(ord)
{
  var prm='w4opt.MyCheckOrder;'+ord
  var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) N A S A=$$MYCHCLIENT^W4HZMST(PRM) S:A="" A="<PUSTO>" W A' varName='PRM' varValue='prm' />
  a=Trim(a)
  if ( a !=="<PUSTO>" )
  {
    MsgI("FIRSTDELETEMYCHECK")
    return true
  } 
  
  return false
}

function MvTblAllFree()
{
  var prm="w4ordvwfn.MvTblAllFree"
  var a=<m:serverExec expr='N A S A=$$GETP^%W1PRM("MOVEFROM") S $P(A,";",4)=1 D PUT^%W1PRM("MOVEFROM",A) D SET^W4KLFL(+A) W 1' varName='PRM' varValue='prm' />
  parent.location.replace("w4hzgmlz.jsp?JB="+GetJB()+"&PR800=0")
}

function MvTblAllBusy()
{
 <m:if expr='$$^W4MVPC' > 
  var to="w4yesno.jsp?JB="+GetJB()+"&YES=parent.MoveTblAllBusy('1')&NO=parent.MoveTblAllBusy('0')&ASK=PRINTMOVINGITEMS?"
  CallIfr(to,"ifr",self,10,"96%","96%","2%","2%")
  return
 </m:if> 

 MoveTblAllBusy()
}

function MoveTblAllBusy(pc)
{
  if ( typeof pc == 'undefined' ) pc=""
  if ( MyCheckOrder(GetOrd()) ) return

  var prm="w4ordvwfn.MvTblAllBusy;"+pc
  var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D PUT^%W1PRM("PCMV",PRM) N A S A=$$MVALLBUSY^W4ORDVFN D:A<1 KILL^W4MVFROM W +A' varName='PRM' varValue='prm' />
  //alert("a="+a) 
  if ( +a<1 )
   { 
    ShowMsg(a)
    self.location.replace("w4ordvwfn.jsp?JB="+GetJB()+"&ORD="+GetOrd())
    return
   }

  parent.location.replace("w4hzgmlz.jsp?JB="+GetJB()+"&PR800=0")
}

function CloseOrder()
 {
   var prm="w4ordvwfn.CloseOrder"
   var winifr=<m:serverExec expr='D SETCLOSE^W4ORDVFN W $$WINIFR^W4ORDVFN' varName='PRM' varValue='prm' />
   parent.bot.location.reload()
   MsgI("DONE")
   if ( winifr == '0' )
   {
    Sleep(2)
    var to=GoHome4()
    parent.location.replace(to)
   }
 } 

function ShowMsg(a)
{
 if (+a==-1 || +a== -2) { MsgI("LINENO2DELETE"); return ; }
 if (+a==-3) { MsgI("QNDELTOOBIG"); return ; }
 if (+a==-4) { MsgI("NOQN2DEL"); return ; }
 if (+a==-4.1) { MsgI("NOQN2MOVE"); return ; }
 if (+a==-4.2) { MsgI("NOQN2MOVE"); return ; }
 if (+a==-5) { MsgI("ITEMSWASPAID"); return ; }
 MsgI("MVERROR",+a)
}

function MoveItemsFromTable()
{
 MvItemsFromTable()
}

function MvItemsFromTable()
{
  //alert(" MvItemsFromTable")
  var prm="w4ordvwfn.MoveItemsFromTable;"
  var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) N A S A=$$MVFROM^W4ORDVFN(3) D:A<1 KILL^W4MVFROM W +A' varName='PRM' varValue='prm' />
  //alert("a="+a)
  a=Trim(a)
  if ( +a<1 )
  {
   //ShowMsg(a)
   MsgI("MOVING ERROR "+a)
   return
  }
  //alert("w4ordvwfn.MoveItemsFromTable: a="+a)
  if ( +a > .9 )
  {
   parent.location.replace("w4ordvw.jsp?JB="+GetJB()+"&ORD=<m:out expr='$$GET^%W1PRM("HZM")' />&FIRST=1")
  }
}

function MvTblItems(ord)
{
 <m:if expr='$$^W4MVPC' > 
  var to="w4yesno.jsp?JB="+GetJB()+"&YES=parent.MoveTblItems('"+ord+"','1')&NO=parent.MoveTblItems('"+ord+"','0')&ASK=PRINTMOVINGITEMS?"
  CallIfr(to,"ifr",self,10,"96%","96%","2%","2%")
  return
 </m:if> 

 MoveTblItems(ord)
}

function MoveTblItems(ord,pc)
 {
  if ( MyCheckOrder(GetOrd()) ) return
  if ( typeof pc == 'undefined' ) pc=""

  var hrfback=HrefWithoutFirst(parent)
  PutHrf("HREF",hrfback)
  var prm="MoveTblItems;"+ord+";"+pc
  var soad=<m:serverExec expr='N ORD,PC S PRM=$$^W4PRMSRV(PRM) S ORD=$P(PRM,";"),PC=$P(PRM,";",2) D PUT^%W1PRM("PCMV",PC) W +$$SOAD^W4HZMST(ORD)' varName='PRM' varValue='prm' />
  soad=Trim(soad)
  soad=+soad

  if ( soad < 1 )
  { 
   var prm="w4kb.Sbm;0"
   a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D PUT^%W1PRM("MVSD",PRM) D SET^W4KLFL(+$$GETP^%W1PRM("NMB")) W 1' varName='PRM' varValue='prm' />
   parent.location.replace("w4itd.jsp?JB="+GetJB()+"&ORD=<m:out expr='$G(%ARG("ORD"))' />&NEW=1")
   return
  } 

  soad=+soad-1
  self.location.replace("w4kb.jsp?JB="+GetJB()+"&ORD="+ord+"&HEAD=MVSD&VL="+soad+"&PLUSMIN=0:"+soad)
 }

function BillPart(last)
{
  if ( typeof last == 'undefined' ) last=''

  var prm="w4ordvwfn.BillPart;"+last
  var nts=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D:PRM&$$GETP^%W1PRM("HZMMAIN") INITORD^W4ORDVW(+$$GETP^%W1PRM("HZMMAIN")) W $$COLPARTS^W4ORDVFN' varName='PRM' varValue='prm' />
  nts=Trim(nts)
  //alert("nts="+nts)
  if ( nts == '<PUSTO>' || nts == '') nts = 0
  if ( +nts > 15 )
  { 
   MsgI("THISMAXIMUMOFPARTS")
   return
  }

  //var hrf="w4pay.jsp?JB="+GetJB()+"&ORD=<m:out expr='+$$GETP^%W1PRM("HZMMAIN")' />&ORDVW=1&FIRST=1"
  //PutHrf("HRFITD",hrf)

  parent.location.replace("w4itd.jsp?JB="+GetJB()+"&ORD="+GetPrmOrd()+"&TS=1&NEW=1")
}

function Misc()
 { 
  if ( parent.ord == null || parent.ord == undefined ) return
  
  var hrfback=HrefWithoutFirst(parent)
  PutHrf("HRFBACK-S",hrfback)

  Pop()
 }

function Pop()
 {
  parent.ord.location.replace("w4opt.jsp?JB="+GetJB()+"&SOPT=POPVW&FIRST=1")
  self.location.replace("w4ordvwfn.jsp?JB="+GetJB()+"&ORD="+GetOrd()+"&VT=POP")
 }

function SearchOrder()
 {
  PutHrf("HREFLS",HrefWithoutFirst(parent))
  var Table=GetNmbOrd()
  parent.location.replace("w4fnd.jsp?JB="+GetJB()+"&VP=FNDORD&VZ=ORDNMB&FIRST=1&TABLE="+Table)
 }

function ShowOrder(ord)
 {
  if ( ord == 'LAST' )
  {
   var prm='w4ordvwfn.ShowOrder'
   var cmd='W $O(@$$^W4ORD@(99999999),-1)'
   //ServerExec(prm,cmd)
   ord=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $O(@$$^W4ORD@(99999999),-1)' varName='PRM' varValue='prm' />
  }

  if ( isNaN(ord) ) return

  var prm="w4ordvwfn.ShowOrder;"+ord
  var ex='W $D(@$$^W4ORD@(PRM))'
  //ServerExec(prm,ex)
  var ex=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $D(@$$^W4ORD@(PRM))' varName='PRM' varValue='prm' />
  ex=Trim(ex)
  //alert("ex="+ex)
  if ( ex =='0' ) 
  { 
   MsgI('ORDERNOTEXIST',parent.ord)
   return
  }

  var hrf=parent.location.href
  hrf=HrefWithoutPrmS(hrf,"&ORD=")
  hrf=hrf+"&ORD="+ord
  parent.location.replace(hrf)
 }

function HrfBack2Main()
{
 var to=GoHome4()

 var mgr="<m:out expr='$$MGR^W4KOTMLZ' />"
 var toTable="<m:out expr='$S($$POS^W4MTAW!$$TOITEMS^W4PAYFN:2,$$MGR^W4KOTMLZ!$$TOTABLES^W4PAYFN:1,1:0)' />"
 //alert("toTable="+toTable)
 if ( toTable == "1" )
  {
   to="w4hzgsh.jsp?JB="+GetJB()+"&PR800=0&NEW=1"
  }

 if ( toTable == "2" )
  {
    var ord=0
    var nmb='<m:out expr='+$$GETP^%W1PRM("NMB")' />'
    if ( +nmb > 0 )
    {
     ord=<m:serverExec expr='N A S A=$$^W4HZFR(NMB) S:A="" A="<PUSTO>" W A' varName='NMB' varValue='nmb' />
     ord=Trim(ord)
     if ( ord == "<PUSTO>" ) ord=0
    }

    to="w4menu.jsp?JB="+GetJB()+"&NMB="+nmb+"&FIRST=1"

    if ( +ord < 1 ) to=to+"&NEW=1"
    else to=to+"&ORD="+ord
  }

 <m:if expr='$$DLV^W4DLVCSR' >
  if ( mgr !=="1" ) 
  {
   to=OrdDetFirst()
  }
 </m:if>
 return to
}

function GetComment()
{
  var prm="w4ordvwfn.GetComment"
  var a=<m:serverExec expr='N A S A=$$CMHD^W3HZMST(JB) S:A="" A="<PUSTO>" W A' varName='PRM' varValue='prm' />
  if ( a=="<PUSTO>") a=" "
  return a
}

function Comment(hd)
{
 if ( typeof hd == "" ) hd=""
 var hrf=parent.location.href
 PutHrf("HRFVW",hrf)
 parent.ord.location.replace("w4abc.jsp?JB="+GetJB()+"&SHID=CMHDVW&VL="+GetComment()+"&TXT=~~"+hd+"&MAXL=66&FIRST=1")
}

function Comment2Checker(hd)
{
 if ( typeof hd == "" ) hd=""
 var hrf=parent.location.href
 PutHrf("HRFVW",hrf)
 parent.ord.location.replace("w4abc.jsp?JB="+GetJB()+"&SHID=CHEKER&VL=&TXT=~~"+hd+"&MAXL=66&FIRST=1")
}

function KillFlag()
{ 
  prm='w4ordvwfn.KillFlag;'+GetOrd()
  var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D CLEARPOS^W4KLFL W 1' varName='PRM' varValue='prm' />
}

function Pizuim(ord)
{
  var hrf=parent.location.href
  PutHrf("HREF-S",hrf)

  var to="w4pizuim.jsp?JB="+GetJB()+"&ORD="+ord 
  parent.location.replace(to)
}

function DetNotes(ord)
{
  var hrf=parent.location.href
  PutHrf("HREF-S",hrf)

  var to="w4detnotes.jsp?JB="+GetJB()+"&ORD="+ord 
  parent.location.replace(to)
}

function Correspondence(ord)
{
  var hrf=parent.location.href
  PutHrf("HREF-S",hrf)

  var to="w4detnotes.jsp?JB="+GetJB()+"&ORD=M"+ord
  parent.location.replace(to)
}

function FileMailList(ord)
{
  var hrf=self.location.href
  PutHrf("HREF-S",hrf)
  hrf=HrefWithoutPrmS(hrf,"&FILEMAIL")
  hrf=hrf+"&FILEMAIL=1"
  self.location.replace(hrf)
}

function Send2Snif()
{
 var to="w4snifim.jsp?JB="+GetJB()
 CallIfr(to,"ifr",self,10,"90%","96%","1%","2%")
}

function Exit(prmex)
{
 var que=getCookie("QUE"+GetJB())
 setCookie("QUE"+GetJB(),"",0)

 if ( que !== null )
 {
  if ( que.length > 5 )
  {
   parent.location.replace(que)
   return
  }
}

 //alert("Exit") 
 if (typeof prmex == 'undefined' ) { prmex=""; }

 var dv='<m:out expr='$$^W4MYDVN' />'
 //alert("w4ordvwfn.Exit.dv="+dv)

 var prm='w4ordvwfn.Exit0'
 var a=<m:serverExec expr='D REST^W4TMPORD W 1' varName='PRM' varValue='prm' />

 var dlvweb='<m:out expr='$$GETP^%W1PRM("DLVWEB")' />'
 //alert("dlvweb="+dlvweb)
 var opnwnd='<m:out expr='$G(%ARG("OPNWND"))' />'

 if ( dlvweb !== '' || opnwnd == '1' || opnwnd == '2' )
 {
  var prm='w4ordvwfn.Exit0'
  var a=<m:serverExec expr='D KORD^W4TMPORD(JB) K ^[$$^W3MAIN]TMPORDB(JB) W 1' varName='PRM' varValue='prm' />
  setCookie("OPNWND"+GetJB(),"",0)
  //alert("Exit-1")
  <m:if expr='$G(%ARG("WIN"))="IFR"'>
  var b=GetHrf("HRF")
  window.parent.parent.postMessage("CLOSEIFR",dlvweb)
  return
  </m:if>

  if ( opnwnd == '2' )
  {
   BackHref("HRF",parent)
   return
  }

  parent.close()
  return
 }

 if ( ParentParent() )
 { 
   //alert("ParentParent")
   KillFlag()
   var prm="w4ordvwfn.Exit"
   var a=<m:serverExec expr='D KILL^%W1PRM("WIN") W +$$GETP^%W1PRM("SAVEORD")' varName='PRM' varValue='prm' /> 
   a=Trim(a)
   //alert("Exit.saveord.a="+a)

   if ( a == '0' &&  typeof parent.parent.ifrHide == 'function' )
   {
    //alert("Exit-1")
    var b=GetHrf("HRF")
    parent.parent.ifrHide("MUST",'ifr')
    return
   }

   else if ( prmex == 'POP' )
   {
     var prm="w4ordvwfn.Exit"
     //alert("POP1-Exit")  
     a=BackHref("HRFBACK",parent)
     return
   }
   else
   {
    var res=BackHref("HRF",parent.parent)
    //alert("res="+res)
    if ( !res ) parent.parent.location.replace(HrfBack2Main())
   }
   return
 }


 if ( prmex == 'POP' )
 {
   var prm="w4ordvwfn.Exit"
   //alert("POP2-Exit")  
   a=BackHref("HRFBACK",parent)
   return
 }

 var prm='w4ordvwfn.Exit'
 KillFlag()

 if ( PartBill(GetOrd()) )
 { 
   ReturnToPay()
   return
 }
 
 //alert("Clear")

 <m:if expr='$$GETP^%W1PRM("PWRLNK")' >
  var pp=parent.parent
  if ( pp == null || pp == undefined ) pp=parent
  pp.location.replace("w3stam.jsp")
  pp.close()
  return
 </m:if>

 <m:if expr='$$GETP^%W1PRM("ORDDET")&$$MM^W4PRM' >
  var pp=parent.parent
  if ( pp == null || pp == undefined ) pp=parent
  pp.location.replace(OrdDetFirst())
  return
 </m:if>

 if ( Back2HrfFirst("HRF",parent) )
 {
   //alert("Exit-3")
   return
 }

 <m:if expr='$$GETP^%W1PRM("ORDDET")' >
  var pp=parent.parent
  if ( pp == null || pp == undefined ) pp=parent
  pp.location.replace(OrdDetFirst())
  return
 </m:if>

 hrf=HrfBack2Main()

 prm='w4ordvwfn.Exit1'
 var a=<m:serverExec expr='D TMPS^W4MENU S @TMPS@(1,"LAST")=$G(@TMPS@(1,"LAST",$G(@TMPS@(1,"PG"))-1)) W 1' varName='PRM' varValue='prm' />

 //alert("Exit-4;hrf="+hrf)
 parent.location.href=hrf

}

function OpenAllOptions()
{
  var hrf=self.location.href
  hrf=HrefWithoutPrmS(hrf,"&HIST")
  self.location.replace(hrf)
}

function Back()
{
 <m:if expr='$G(%ARG("EMAIL"))'>
  var to=parent.location.href
  to=HrefWithoutPrmS(to,"&EMAIL")
  //alert("to="+to)
  parent.location.replace(to)
  return
 </m:if>

 <m:if expr='$G(%ARG("FILEMAIL"))'>
  var to=parent.location.href
  to=HrefWithoutPrmS(to,"&FILEMAIL")
  //alert("to="+to)
  parent.location.replace(to)
  return
 </m:if>

 <m:if expr='$G(%ARG("VT"))="MOVE"' >
  var prm="w4ordvwfn.Back"
  var a=<m:serverExec expr='D KILL^W4MVFROM W 1' varName='PRM' varValue='prm' />
 </m:if>
 self.location.replace("w4ordvwfn.jsp?JB="+GetJB()+"&ORD="+GetOrd())
}

function Send2Mail(ord)
{
  var hrf=HrefWithoutFirst(parent)
  hrf=hrf=HrefWithoutPrmS(hrf,"&VT")

  PutHrf("HRFHB-S",hrf)

  var email='<m:out expr='$$EMAIL^W4L($$LKHN^W4HZMST($G(%ARG("ORD"))))' />'
  var to="w4pchbp.jsp?JB="+GetJB()+"&ORD="+ord+"&HZMH=1&EMAIL="+email

  <m:if expr='$$DELIS^W4PRM'>
  to=to+"&DESCR=1"
  </m:if>

  //alert("to="+to)
  parent.location.replace(to)
}

function Change2Order(ord)
{
  CustCmntIn(ord)

  var who='<m:out expr='$G(%ARG("WHO"))' />'
  <m:if expr='+$$NOPERMIT^W4PRM=0'>
  if ( who == "" )
  {
   who=prompt(Txt4Msg("WHOPERMIT"))
   if ( who == "" ) return
  }
</m:if>

  var prm="w4ordvwfn.Change2Order;"+ord+";"+ClrRkv(who)
  a=<m:serverExec expr='N WHO S PRM=$$^W4PRMSRV(PRM) S WHO=$P(PRM,";",2),PRM=$P(PRM,";") D PUT^%W1PRM("SAVEORD",PRM) W $$DO^W4HMH2HZ(PRM,WHO)' varName='PRM' varValue='prm' />
  a=Trim(a)

  if ( a == '1' ) 
  { 
   var to="w4ordvwfn.jsp?JB="+GetJB()+"&ORD="+ord+"&VT=PAYORD"
   self.location.replace(to)
   return
  }

  MsgI(a)
}
 
function Change2OrderAndPay(ord)
{
  var prm="w4ordvwfn.Change2OrderAndPay;"+ord
  a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D KILL^%W1PRM("ORDVW") D PUT^%W1PRM("SAVEORD",PRM) W $$^W4HMH2HZ(PRM)' varName='PRM' varValue='prm' />
  a=Trim(a)

  if ( a !== '1' ) 
  { 
   MsgI(a)
   return
  }

  Payments()
}

var tt=""

function ShowFileMail(ord,mail)
{
 var prm="w4ordvwfn.ShowFileName;"+ord+";"+mail
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$CHILDMAIL^W4ORDVFN(PRM)' varName='PRM' varValue='prm' />
 if ( a=='1')
 {
  var hrf=self.location.href
  hrf=HrefWithoutPrmS(hrf,"&EMAIL")
  hrf=hrf+"&EMAIL="+mail
  self.location.replace(hrf)
  return
 }

 if ( a=="" || a== "<PUSTO>" ) 
 {
   MsgA("NOTFILE2SHOW")
   return
 }

 var to="./<m:out expr='$$GETP^%W1PRM("MSD")' />/"+a
 //alert("to="+to)
 parent.ord.location.replace(to)
}

function ShowFileMailTime(ord,mail,Time)
{
 var prm="w4ordvwfn.ShowFileMail;"+ord+";"+mail+";"+Time
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) S A=$$FILEMAILNM1^W4ORDVFN(PRM) S:A="" A="<PUSTO>" W A' varName='PRM' varValue='prm' />
 a=Trim(a)
 if ( a=="" || a== "<PUSTO>" ) 
 {
   MsgA("NOTFILE2SHOW")
   return
 }
 var to="./<m:out expr='$$GETP^%W1PRM("MSD")' />/"+a
 //alert("to="+to)
 parent.ord.location.replace(to)
} 

function Snd2Tv(ord)
{
  var yes=confirm(Txt4Msg("AREYOUSURE"))
  if ( !yes ) return
  var prm="w4ordvwfn.Snd2Tv;"+ord
  var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$SND2TV^W4CHNTIM(PRM)' varName='PRM' varValue='prm' />
  if ( a !== '0' )
  {
   alert("Error "+a)
   return
  }
  MsgA("DONE")
}

function OnLoad()
{
 <m:if expr='$G(%ARG("ORD"))=""'>
 Exit()
 return
 </m:if>

 //alert("dev=<m:out expr='$$^W4MYDVN' />")
 var hrf=HrefWithoutFirst(self)
 PutHrf("HRFN",hrf)
 setCookie("PSW"+GetJB(),"",0)

 <m:if expr='$G(%ARG("VT"))="PAYORD"&$$SF^W4PRM&$G(%ARG("ORD"))&$$ISCR^W4L($$NMB^W4HZMST(+$G(%ARG("ORD"))))'>
  WillPay('<m:out expr='+$G(%ARG("ORD"))' />','4')
 </m:if>
}

</script>
</head>

<body onLoad="OnLoad()" style="overflow-x:hidden" >
<m:exec expr='D ^W4ORDVFN' />
<iframe name="cwindow" id="ifr" class="ifr"></iframe>
</m:session>

</body> 
</html>


















































































