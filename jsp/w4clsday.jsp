<html>
<head>
<!-- ----------------------- w4clsday.jsp ----------------------- -->
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr="D ^%W1ARG,^W3CSS,^W4CSS" /> 

<m:if expr='$G(%ARG("FIRST"))' > 
 <m:exec expr='D TMPS^W4MENU K @TMPS D INITUR^W4MENU(1) S @TMPS@(1,"RSIZE")=7' /> 
</m:if>

<script>
<%@ include file="w1proc.jsp" %>

function ShowOrd(Nom,view)
{
 if (typeof view == 'undefined' ) view="1"
 var hrf = HrefWithoutFirst(parent)
 PutHrf("HRF",hrf)
 parent.location.replace("w4ordvw.jsp?JB="+GetJB()+"&ORD="+Nom+"&VIEW="+view+"&FIRST=1")
} 

function TableIsBusy(ord)
 {
   var prm="w4clsday.TableIsBusy;"+ord
   var nmb=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W +$$NMB^W4HZMST(PRM)' varName='PRM' varValue='prm' />
   //alert("TableIsBusy: nmb="+nmb)
   var prm="w4clsday.TableIsBusy;"+nmb
   var a=<m:serverExec expr='N NMB S NMB=$$^W4PRMSRV(PRM) W $$BUSY^W4KLFL(NMB)' varName='PRM' varValue='prm' />
   //alert("TableIsBusy: a="+a)
   if ( a !== '0' )
    {
      MsgI("TABLEISBUSY",a)
      return true;
    }
   prm="w4clsday.TableIsBusy1;"+nmb
   a=<m:serverExec expr='N NMB S NMB=$$^W4PRMSRV(PRM) D SET^W4KLFL(NMB) W $$^W4HZFR(NMB)' varName='PRM' varValue='prm' />
   //alert("a="+a)
   return false;
 }

function ShowPayments(ord)
{

  //alert("ord="+ord)
  if ( TableIsBusy(ord) ) return;

  //SaveStatus(ord,"HREF")

 <m:if expr='$G(%ARG("PAYOPT"))' >
  var a=<m:serverExec expr='W $$NMB^W4HZMST(ORD)_"<>"_$$TSHL^W4HZMST(ORD)' varName='ORD' varValue='ord' />
  a=Trim(a)
  //alert("a="+a)
  var yes=confirm(Txt4Msg("AREYOUSURE2PAY",a))
  if ( !yes) return
 </m:if>

 var hrf = HrefWithoutFirst(parent)

 PutHrf("HREF-S",hrf)
 PutHrf("HRF-S",hrf)

  parent.location.replace("w4pay.jsp?JB="+GetJB()+"&ORD="+ord+"&FIRST=1&CLS=1")
}

function PayCash(ord)
{
 var prm="w4dlvord.PayCash;"+ord
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$PAYCASH^W4DLVORD(PRM)' varName='PRM' varValue='prm' />
 a=Trim(a)
 var ok=ParseTxt(a,";",1,1)
 var msg=ParseTxt(a,";",2,200)
 //alert("PayCash.a="+a)
 if ( ok !== '1' ) 
  { GetId("paid"+ord).innerHTML=msg; return }

 var hrf=HrefWithoutFirst(self)
 self.location.replace(hrf)
}

function SaveStatus(ord,hrfprm)
{
  SaveScrollY(self,"CLSDAY")
  var hrf=HrefWithoutFirst(parent)
  PutHrf(hrfprm,hrf)
  var prm="w4clsday.SaveStatus;"+ord
  var a=<m:serverExec expr='N ORD S ORD=$$^W4PRMSRV(PRM) D SETCUR^W4CLSDAY(ORD) W 1' varName='PRM' varValue='prm' />
}

function ShowPage(open)
{
  var hrf=HrefWithoutPrm(self,"&OPEN")+"&OPEN="+open
  //alert("w4clsday.ShowPage : hrf="+hrf)
  self.location.replace(hrf)
}

function ChangeCursor(El)
{
  El.style.cursor="pointer"
} 

function ShowOrders(waiter,open)
{
  SaveScrollY(self,"CLSD")
  var prm="w4clsday.ShowOrders;"+waiter
  var a=<m:serverExec expr='N WAITER S WAITER=$$^W4PRMSRV(PRM) D SETCURW^W4CLSDAY(WAITER) W 1' varName='PRM' varValue='prm' />
  //alert("ShowOrders")
  parent.location.replace("w4clsd.jsp?JB="+GetJB()+"&WAITER="+waiter+"&OPEN="+open+"&PAYOPT=<m:out expr='$G(%ARG("PAYOPT"))' />")
}

function Misc()
{
 PutHrf("HRFBACK-S",HrefWithoutFirst(self))
 var to="w4opt.jsp?JB="+GetJB()+"&SOPT=POPSH&FIRST=1"
 self.location.replace(to)
}

function OnLoad()
{
 <m:if expr='$G(%ARG("WAITER"))' >
  SetScrollY("CLSDAY")
  return
 </m:if>
  SetScrollY("CLSD")
}

</script>
</head>

<body class="noselect" onLoad="OnLoad()">

<iframe name="cwindow" id="ifrmsg" class="ifr"></iframe>
<m:exec expr="D ^W4CLSDAY" />

</m:session>
</body>
</html>



























