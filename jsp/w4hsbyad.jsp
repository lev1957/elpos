<html>
<!-- -------------------- w4hsbyad.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='D ^%W1ARG,^W3CSS' />

<m:exec expr='I $G(%ARG("FIRST")) K @$$TMP^W4HSBYAD,@$$TMPHBK^W4HSBYAD' />

<script>

<%@ include file="w1proc.jsp" %>

<m:exec expr='D FORMAT^%W1JS,PARSE^%W1JS' />

var colst=10

function SaveTmp(i)
{
  var prm="w4hsbyad.SaveTmp;"+i+";"
  if ( +i==0 ) prm=prm+";"
  if ( +i > 0 )
  {
   var bftid="bft"+i
   var aftid="aft"+i
   var cmntid="cmnt"+i
   var bftvl=ClearNum(GetVl(bftid))
   var aftvl=ClearNum(GetVl(aftid))
   var cmntvl=ClrVl(cmntid)
   prm=prm+cmntvl+"~"+bftvl+"~"+aftvl+";"
  }

  prm=prm+ClearNum(GetVl("discprc"))+"~"+ClearNum(GetVl("discnis"))+"~"+ClearNum(GetVl("dlvpay"))+";"
  prm=prm+cmntvl+";"+GetVl("chkprv")
  //alert("prm="+prm)

  var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D SAVETMP^W4HSBYAD(PRM) W 1' varName='PRM' varValue='prm' />
}

function ChangeSum(i,pr)
{
  var bftid="bft"+i
  var aftid="aft"+i
  var cmntid="cmnt"+i
  var bftvl=GetVl(bftid)
  var aftvl=GetVl(aftid)
  var cmntvl=GetVl(cmntid)

  if ( !isNaN(bftvl) )
  {
   <m:if expr='($G(%ARG("VD"))="HI")=0'>
   if ( bftvl < 0 )
   {
     bftvl=-bftvl
     GetId(bftid).value=bftvl
   }
   </m:if>
  }

  if ( !isNaN(aftvl) )
  {
   <m:if expr='($G(%ARG("VD"))="HI")=0'>
   if ( aftvl < 0 )
   {
     aftvl=-aftvl
     GetId(aftid).value=aftvl
   }
   </m:if>
  }
  
  var mam=<m:out expr='+$$AHMAM^W4HSBYAD' /> 

  if ( pr == '1' ) // field = before tax
  {
   if (isNaN(bftvl) && (bftvl !=="-" )) { FocSelID(bftid); return }
   aftvl=bftvl*(100+mam)*.01
   GetId(aftid).value=Format(aftvl,2)
   //GetId(bftid).value=Format(bftvl,2)
  }

  if ( pr == '2' ) // field = after tax
  {
   //if (isNaN(aftvl)) { FocSelID(aftid); return }
   bftvl=aftvl*100/(100+mam)
   GetId(bftid).value=Format(bftvl,2)
  }

  var Tbl=GetId("TblInvcBd")
  var sumbft= +bftvl
  var sumaft= +aftvl
 
  //alert("i="+i+"  bftvl="+bftvl)

  var k,vl
  for ( k=1 ; k < 1+colst ; k++ )
  {
    if ( +k !== +i)
     {
      
       vl=GetVl("bft"+k)
       if ( isNaN(vl) ) vl=0;
       sumbft=+sumbft+(+vl)
       //alert("k="+k+"  vl="+vl+"  sumbft="+sumbft)
      
       vl=GetVl("aft"+k)
       if ( isNaN(vl) ) vl=0;
       sumaft=+sumaft+(+vl)
     }
  }
  
  GetId("bftot").innerHTML="<b>"+Format(sumbft,2)+"</b>"
  //GetId("aftot").innerHTML="<b>"+Format(sumaft,2)+"</b>"
  GetId("tot").innerHTML="<b>"+Format(sumaft,2)+"</b>"

  var discprc=GetVl("discprc") 
  if ( isNaN(discprc) ) discprc=0

  var discnis=GetVl("discnis") 
  if ( isNaN(discnis) ) discnis=0

  var dmsh=GetVl("dlvpay") 
  if ( isNaN(dmsh) ) dmsh=0

  var disca=sumaft*discprc*.01

  //alert("sumaft="+sumaft+"  disca="+disca+"  discnis="+discnis+" dmsh="+dmsh)
  var total=sumaft-disca-discnis+(+dmsh)
  var discael=GetId("disca")
  if ( discael !== null && discael !== undefined )
  { discael.innerHTML="<b>"+Format(disca,2)+"</b>" }

  var totalel=GetId("total") 
  if ( totalel !== null && totalel !== undefined )
  { totalel.innerHTML="<b>"+Format(total,2)+"</b>" }
  
  //SaveTmp(i)

  var igulvl=0
  var itot=Format(Format(total,0),2)

  <m:if expr='+$$^W4NOIGUL=0'>
  var igul=GetId("igul")
  if ( igul !== undefined && igul !== null )
  {
   igulvl=Format(Format(total,0)-Format(total,2),2)
   igul.innerHTML="<b>"+igulvl+"</b>"
   var elitot=GetId("itot")
   if ( elitot)
   {
    elitot.innerHTML="<b>"+itot+"</b>"
   }
  }
  </m:if>
  //alert("itot="+itot+" mam="+mam)
  var tax=Format(itot*mam/(100+mam),2)
  GetId("tax").innerHTML="<b>"+tax+"</b>"
  var lmamel=GetId("lmam")
  if ( lmamel !== null && lmamel !== undefined )
  { lmamel.innerHTML="<b>"+Format(itot-tax,2)+"</b>" }
}

function DiscPrc(el)
{
 if ( !VldDiscAh(el) ) return false
 
 OnChangeSum(el,0)
 return true
}

function DiscNis(el)
{
 var tot=GetNumHTML("tot")
 var disca=GetNumHTML("disca")
 var dif=+tot-disca
 if ( !VldDisc(el,dif) ) return false

 OnChangeSum(el,0)
 return true
}

function OnChangeSum(el,i)
{
   if ( typeof i == 'undefined' ) i=0
   var idel=el.id
   GetId(idel).value=Format(GetVl(idel),2)
   SaveTmp(i)
}

function Back()
{
  <m:if expr='+$G(%ARG("GROUP"))=0'>
   //self.location.replace("w4hsby.jsp?JB="+GetJB()+"&LKH=<m:out expr='$G(%ARG("LKH"))' />")
   BackHref("HRFHBY",self)
   return
  </m:if>
} 

function VldDoc()
{
 if (!DiscPrc(GetId("discprc"))) return false
 if (!DiscNis(GetId("discnis"))) return false

 if (GetVl("dlvpay")<0 )
 {
  MsgA("DATAINVALID")
  FocSelTO("dlvpay")
  return false
 }
 return true
 
}

function Submit(cust,csr)
{
 if (!VldDoc()) return
 if ( typeof csr=='undefined' ) csr='0'
 var i;

 var sum=GetId("lmam").innerText
 sum=sum.trim()

 var coddoc="<m:out expr='$$CODDOC^W4HSBYAD' />"

 var prm="w4hsbyad.Submit;"+sum
 var oldtoken=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM)  W $$OLD^W4HBMSTK(PRM)' varName='PRM' varValue='prm' />
 if ( oldtoken == '1' ) 
 {
   MsgA("UPDATETOKENPLEASE")
   <m:if expr='+$$TKNOMUST^W4PRM=0'>
    return
   </m:if>
 }

 var tz=ClrVlN("TZ")
 var prm="w4hsbyad.Submit-1;"+tz
 var errtz=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$^W4TZ(PRM)' varName='PRM' varValue='prm' />
 errtz=Trim(errtz)
 if ( errtz == '0' || tz == "" ) 
 {
  /*
   var res=confirm(Txt4Msg("ERRTZ"))
   if (!res) { GetId("TZ").focus() ; return }
  */

   MsgA("TZWRONG")
   GetId("TZ").focus()
  return
 } 

 var prm="w4hsbyad.Submit-2;"+sum

 var ustzopr=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM)  W $$USTZOPR^W4HBMAS(PRM)' varName='PRM' varValue='prm' />
 ustzopr=Trim(ustzopr)
 var tzopr="<m:out expr='$$OPRTRTZ^W4HSBGET' />"

 if ( ustzopr == "1" )
 {
  var res=false
  errtz="0"

  prm="w4hsbyad.Submit-2.5;"+tzopr
  if ( tzopr.length > 6 )
  {
   errtz=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$^W4TZ(PRM)' varName='PRM' varValue='prm' />
  }

  while ( errtz == "0" )
  {
   tzopr=prompt(Txt4Msg("OPRTRTZ"))
   prm="w4hsbyad.Submit-3;"+tzopr
   errtz=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$^W4TZ(PRM)' varName='PRM' varValue='prm' />
   errtz=Trim(errtz)
   if ( tzopr == "" ) errtz="0"
   if ( errtz == '0' ) 
   {
    MsgA("TZWRONG")
   } 
  }
 }

 if ( tzopr.length > 6 )
 {
   prm="w4hsbyad.Submit-4;"+tzopr
   var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D SETOPRTRTZ^W4LKHPRM(PRM) W 1' varName='PRM' varValue='prm' />
 }

 var prm="w4hsbyad.Submit;"+cust+";<m:out expr='$G(%ARG("DAT"))' />;"+tz+";"+ClrVl("comment")+"~"+GetVl("chkprv")+";<m:out expr='$G(%ARG("NOM"))' />~"+tzopr

 //alert("prm="+prm)
 var Nom=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$PUT^W4HSBYAD(PRM)' varName='PRM' varValue='prm' />
 //alert("Nom="+Nom)
 if (isNaN(Nom))
 {
   MsgA(Nom);
   if ( Nom == "ERRTZ" || Nom == "NOTTZ" ) { GetId("TZ").focus() }
   return;
 }

  ShowYadInvoice(Nom,coddoc,cust,csr)
 }


function ShowYadInvoice(Nom,coddoc,cust,csr,notz)
{
  if ( typeof notz == "undefined" ) notz="0"

  var prm="w4payvw.OnLoad-hbmas;"+Nom+";"+coddoc
  //alert("w4hsbyad.ShowYadInvoice.prm="+prm)

  var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$ERHBMAS^W4LHBNEW(PRM)' varName='PRM' varValue='prm' />
  a=Trim(a)

  //alert("w4hsbyad.ShowYadInvoice="+a)
  var ermas=ParseTxt(a,"*",1,1)  
  var ermasmsg=ParseTxt(a,"*",2,2)  

  if ( !isNaN(ermas) )
  {
    if ( (ermas == 422 || ermas == 432 ) && notz == "0" ) // -- HOSER TZ SHEL LAKUAH
    {
     var to="w4vvtz.jsp?JB="+GetJB()+"&FIRST=1&CODDOC="+coddoc+"&HB="+Nom+"&CUST="+cust+"&CSR="+csr+"&YAD=1"
     CallIfr(to,"ifr",self,100,"40%","70%","30%","15%")
     return 
    }

    if (+ermas > 0 && +ermas !==200 )
    {
      MsgA("HBMASERROR",ermas+"<>"+ermasmsg)
    }
  }

  var divbut=GetId("divbut")
  divbut.style.visibility="hidden"
  GetId("invoicenumber").innerHTML="<m:out expr='$$^%W1DICT("INVOICENMB")' /> "+Nom
  GetId("makor").innerHTML="<m:out expr='$$^%W1DICT("ORIGINAL")' /> "

  if ( csr == '1' )
  {
     var prm="w4hsbyvw.Print;"+Nom+";1;"+coddoc
     //alert("prm="+prm)
     var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$PRINTCSR^W4HSBYVW(PRM)' varName='PRM' varValue='prm' />
     a=Trim(a)
  
     //alert("a="+a)
     if ( a !=='1' ) 
     {
      MsgA("PRINTERROR")
      if ( BackHref("HRFHBY") ) return
      return
     }
  
     MsgA("PRINTOK")
     if ( BackHref("HRFHBY") ) return
     return
  }

  var prn='1'
  var to="w4hsbyvw.jsp?JB="+GetJB()+"&NOM="+Nom+"&LKH="+cust+"&PRINT="+prn+"&MKR=1"
  ;
  self.location.replace(to)

}


function Pay(cust)
{
 var i;
 if (!VldDoc()) return

 var prm="w4hsbyad.Pay;"+cust+";<m:out expr='$G(%ARG("DAT"))' />;"+ClrVlN("TZ")+";"+ClrVl("comment")+"~"+GetVl("chkprv")+";"

 //alert("prm="+prm)
 var Nom=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$PUT^W4HSBYAD(PRM)' varName='PRM' varValue='prm' />
 //alert("Nom="+Nom)
 if (isNaN(Nom))
 {
   MsgA(Nom);
   if ( Nom == "ERRTZ" || Nom == "NOTTZ" ) { GetId("TZ").focus() }
   return;
 }

 PutHrf("HRFCB",HrefWithoutFirst(self))
 var to="w4lcbcr.jsp?JB="+GetJB()+"&LKH="+cust+"&FIRST=1"
 ;
 self.location.replace(to)

}

function OnLoad()
{
 <m:if expr='$G(%ARG("GROUP"))' >
   Submit('<m:out expr='$G(%ARG("LKH"))' />')
 </m:if>
}

</script>
</head>

<body onLoad='OnLoad()' >

 <div align="center">
  <%@ include file="w4myhd.jsp" %>

  <m:exec expr='D ^W4HSBYAD' />
  <br />
 </div>

 <iframe name="cwindow" id="ifr" class="ifr"></iframe>
</m:session>
</body>
</html>


















































































































































































