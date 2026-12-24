
function ClrJSON(a)
{
 a=Trim(a)
 if ( a == "<PUSTO>" ) a=""
 if ( a.indexOf("}") > -1 )
 {
  var l=LenDelim(a,"}")
  a=ParseTxt(a,"}",l,l)
 }
 //alert("ClrJSON.a="+a)
 return a
}

function DelOrderOrItems(prm)
{
 //alert("DelOrderOrItems:prm="+prm)
 if ( typeof prm=='undefined' ) { prm ='0' }

 var OpenOrd=false
 var prm1="w4delask.DelOrderOrItems;"+prm

 var cust=Nmb()

 if ( prm == '0' || prm == '1' ) // 0 - BITUL HAZMANA SGURA, 1 - BIT+ SHIHZUR
  {
   <m:if expr='+$G(@$$^W4PRM@("NOPCSHZ"))=0'>
   if ( cust.length > 3 && prm == '1' ) 
   {
    OpenOrd=confirm(Txt4Msg("OPENPRINTEDITEMS"))
   }
   </m:if>

   prm1=prm1+";"+(OpenOrd ? "1":"0")
   //alert("prm1="+prm1)
   var a=<m:serverExec expr='N A S PRM1=$P(PRM1,";",2,20) S A=$$TV^W4HZBIT(PRM1) S:A="" A="<PUSTO>" S:A["}" A=$P(A,"}",$L(A,"}")) W A' varName='PRM1' varValue='prm1' />
   //alert("a="+a)
   a=ClrJSON(a)
   a=Trim(a)
   if ( a.substr(0,3) == 'ER:' && a.indexOf("DELCAER") > -1 )
   {
     var hzm=ParseTxt(a,":",2)
     var err=ParseTxt(a,":",4)
     if ( err=="DIRECT" ) { MsgA("NODELDIRECT") }
     else { MsgA("DELCAER") }
     //if ( err=="ERROR" ) MsgI("DELCAER")
     //if ( err=="ISHUR" ) MsgI("ISHURCA")
     var to="w4ordvw.jsp?JB="+GetJB()+"&ORD="+hzm
     parent.location.replace(to)
     return false
   }

   if ( a.substr(0,3) == 'ER:' )
   {
     var hzm=ParseTxt(a,":",2)
     var err=ParseTxt(a,":",3)
     MsgA(err)
     var to="w4ordvw.jsp?JB="+GetJB()+"&ORD="+hzm
     parent.location.replace(to)
     return false
   }
  }

 if ( prm == '2') //  BITUL HAZMANA PTUHA
  {
   var a=<m:serverExec expr='N A S A=$$TV^W4HZDEL S:A="" A="<PUSTO>" S:A["}" A=$P(A,"}",$L(A,"}")) W A' varName='PRM' varValue='prm1' />
   a=ClrJSON(a)
   a=Trim(a)
  }

 if ( prm == '3' ) // BITUL KVUZAT PRITIM
  {
    parent.location.replace("w4itd.jsp?JB="+GetJB()+"&ORD=<m:out expr='$G(%ARG("ORD"))' />&NEW=1")
    return;
  }

 if ( prm == '4' ) // BITUL PARIT
  {
   var prm4="w4delask.delorder4"
   var delitm=<m:serverExec expr='N A S A=$$GET^%W1PRM("DELITM") W A' varName='PRM4' varValue='prm4' />

   //alert("DelOrderOrItems.DELITM="+delitm)

   if (delitm.indexOf("UNDEF") > -1 ) return;

   var Ns=ParseTxt(delitm,";",1,1)
   var Nst=ParseTxt(delitm,";",2,2)
   var qnid=ParseTxt(delitm,";",3,3)
   var qnvl=ParseTxt(delitm,";",4,4)
   var Dop=ParseTxt(delitm,";",5,5)

   if (+qnvl == 1 || ( qnvl.indexOf(".") > -1 &&  +qnvl > 0 ) )
    {
     AddMin(Ns,qnvl)
     return
    }

   if ( +qnvl > 1 )
    {
     var qnvlb=qnvl
     if ( Ezat(CD(TxtSt(Ns))) )
     {
      qnvlb=1
      Dop=Dop+"&PLUSMIN=1:"+qnvl
     }

     var to="w4kb.jsp?JB="+GetJB()+"&HEAD=QNDEL&ELID="+qnid+"&NST="+Nst+"&NS="+Ns+"&MAXL=3&PRMDEL=4&VL="+qnvlb+"&"+Dop
     self.location.replace(to)
    }

    return;
  }

 a=Trim(a)

 //alert("DelOrderOrItems: a="+a+" substr="+a.substr(0,3))

 if (a.indexOf("OK") >-1 )
  { 
    if ( prm == '1' )
    {
     MsgI("ORDERDELETEDANDRESTORED");
    }
    else
    {
     MsgI("ORDERDELETED");
    }

    Sleep(2)
  
    MsgZicEr()

    var ord=ParseTxt(a,":",2,2)
    if ( ord == "" ) ord='<m:out expr='$G(%ARG("ORD"))' />'
    var prm='w4delask.DelOrderOrItemsOK'
    a=<m:serverExec expr='D PUT^%W1PRM("OLDHZM",$$GET^%W1PRM("HZM")) W 1' varName='PRM' varValue='prm' />
 
    var to 
    if ( !OpenOrd && !isNaN(ord) )
    {
     to="w4ordvw.jsp?JB="+GetJB()+"&ORD="+ord
    }
    else
    {
      to="w4menu.jsp?JB="+GetJB()
    }

    //alert("to="+to)
    parent.location.replace(to)
    return true;
  }

 if ( a.substr(0,3) == 'ER:' )
 {
  //alert("msger: a="+a)
  var ord=ParseTxt(a,":",2,2)
  var msg=ParseTxt(a,":",3,3)
  MsgI(msg,ord)
  Sleep(3)

  if ( a.indexOf("PAYMENTDELETINGERROR" ) > -1 || a.indexOf("NOBITCAJ") > -1 )
   {
    if ( +ord > 0 )
    {
     var to="w4ordvw.jsp?JB="+GetJB()+"&ORD="+ord
     a=<m:serverExec expr='D PUT^%W1PRM("OLDHZM",$$GETP^%W1PRM("HZM")) W 1' varName='PRM' varValue='prm' />
     var to="w4ordvw.jsp?JB="+GetJB()+"&ORD="+ord
     parent.location.replace(to)
    }
   }
 }
 
 return false;
}








