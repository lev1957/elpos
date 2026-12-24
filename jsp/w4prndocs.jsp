<html>
<!-- ----------- w4prndocs.jsp ------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='D ^%W1ARG,^W4CSS' />

<script>
<%@ include file="w1procg.jsp" %>

function PrintBill(ord,conc)
{
  if ( typeof conc == 'undefined') conc="?"
  var prm="w4dlvord.PrintBill;"+ord+";"+conc
  a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$PCHSB^W4MENUBT(PRM)' varName='PRM' varValue='prm' />
  //alert("a="+a)
  if ( +a < 1 && +a >-20 )
   { MsgI("ACCOUNTNOTPRINTED") } 
  else
   { MsgI("ACCOUNTPRINTED")
     var el=GetId("ready"+ord)
     if ( el !== null && el !== undefined ) el.style.border="2px red solid"
   }
}

function PrintOrderCopy(ord,local,mdb)
{
 ifrHide('MUST')

 if ( typeof local == 'undefined' ) local='0'
 if ( typeof mdb == 'undefined' ) mdb='1'
 
 var prm="w4dlvord.PrintOrderCopy;"+ord+";;"+local+";"+mdb
 //alert("prm="+prm)

 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$PRINTBON^W4MENUBT(PRM)' varName='PRM' varValue='prm' />
 //alert("a="+a)
 if ( a.indexOf("}")>-1 ) { a=ParseTxt(a,"}",2,2) }
 if ( +a < 1 )
  { MsgI("ORDERNOTPRINTED") } 
 if ( +a== 1 )
  { MsgI("ORDERPRINTED") } 
 
}

function Print2Dispatcher(ord)
{
 var prm="w4dlvord.Print2Dispatcher;"+ord
 var a=<m:serverExec expr='N HZM S HZM=$$^W4PRMSRV(PRM) D HZMMSL^W4HZMIT W 1' varName='PRM' varValue='prm' />
 //alert("a="+a)
 if ( a < 1 )
  { MsgI("NOTPRINTED") } 
 if ( a== 1 )
  { MsgI("PRINTED") } 
}

function PrintDlvDoc(ord,noprice)
{
 if ( typeof noprice == 'undefined' ) noprice='0'
 var prm="w4ordvwfn.PrintDlvDocCopy;"+ord+";"+noprice
 var a=<m:serverExec expr='N HZM,NOPRICE S HZM=$$^W4PRMSRV(PRM) S NOPRICE=$P(HZM,";",2),HZM=+HZM D PUT^%W1PRM("NOMHTM",NOPRICE) D PRINTDLVDOC^W4DLVORD(HZM) D KILL^%W1PRM("NOMHTM") W 1' varName='PRM' varValue='prm' />
 
 if ( a < 1 )
  { MsgI("DLVDOCNOTPRINTED") } 
 else
  { MsgI("DLVDOCPRINTED") } 
} 

function PrintInvoiceCopy(ord)
{
 var prm="w4prndocs.PrintInvoiceCopy;"+ord
 
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) S %ARG("PCHB")=1 D ^W4PCHB(PRM,0) W 1' varName='PRM' varValue='prm' />
 a=Trim(a)
 if ( a== '1')
 { MsgI("INVOICEPRINTED");
   return;
 }
}

function PrintMdbKot(ord,prn)
{
 var prm="w4prndocs.PrintMdbKot;"+ord+";"+prn
 
 var a=<m:serverExec expr='N ORD,PRN S PRM=$$^W4PRMSRV(PRM) S ORD=$P(PRM,";"),PRN=$P(PRM,";",2) D MDBKOT^W4MDBPC(ORD,PRN) W 1' varName='PRM' varValue='prm' />
 a=Trim(a)
 if ( a== '1')
 {
  MsgI("MDBKOTPRINTED");
  return;
 }
  
}

function Close()
{
 parent.ifrHide('MUST') 
}

function OnLoad()
{
  //alert("w4prndocs.OnLoad")
}
</script>

</head>

<body onLoad='OnLoad()'>
<m:exec expr='D ^W4PRNDOC($G(%ARG("ORD")),$G(%ARG("PRMDB")))' />

<iframe name="cwindow" id="ifrmsg" class="ifr"></iframe>
<iframe name="cwindow" id="ifr" class="ifr"></iframe>

</m:session>
</body>
</html>






