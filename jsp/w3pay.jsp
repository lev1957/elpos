<html>
<!-- -------------------- w3pay.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<script src="https://cdnjs.cloudflare.com/ajax/libs/crypto-js/4.0.0/crypto-js.min.js"></script>
<script src="https://cdnjs.cloudflare.com/ajax/libs/jquery/3.3.1/jquery.min.js"></script>

<!--
<script type="text/javascript" src="sha256.js"></script>
<script type="text/javascript" src="enc-base64.js"></script>
-->

<m:exec expr='D ^%W1ARG,^W3CSS,^W4CSS'  />

<%@ include file="w3dhtml.jsp" %>
<script>

<%@ include file="w1prcg.jsp" %>
<%@ include file="w3calc.jsp" %>

var Tshl=OrdSum() 

function OnKeyUp(el,ev,cardid,pr)
{
  var Id=el.id

  if ( typeof pr == 'undefined' ) pr=""
  if ( typeof cardid == 'undefined' ) cardid=""

  <m:if expr='+$$OUTCA^W3PRM=0'>
   if ( Id !== "cash" && GetVl(cardid) == "" ) {el.value="";return}
  </m:if>

  var cd=0
  if ( ev.keyCode) { cd= ev.keyCode }
  if ( ev.which ) { cd = ev.which }
  //alert("cd="+cd) 
  if ( cd == 115 ) // -- F4
  {
   el.value=GetVl("itra")
  }

  <m:if expr='$$OUTCA^W3PRM'>
  if ( Id.substr(0,2) == "ca" ) return
  </m:if>

  var vl=el.value
  if ( pr == '1' ) vl=-vl 
  var paid=Paid(el.id)
  paid=+paid+(+vl)
  //alert("paid="+paid+"  vl="+vl)
  itra=+Tshl-paid
  //alert("itra="+itra+"  Id="+Id )
  if ( itra < 0 && Id.indexOf("sum") > -1 )
  {
    var np=ClearNum(Id)
    var bg=ParseTxt(Id,"sum",1,1)
    var Id1=bg+"tip"+np
    //alert("np="+np+"  Id1="+Id1)
    var el1=GetId(Id1)
    if ( el1 !== null && el1 !== undefined )
    {
      //alert("paid="+paid+"  Tshl="+Tshl)
      GetId(Id1).value=Fmt(+GetId(Id1).value+(+paid-Tshl),2)
      paid=Tshl
      itra=0
    }
  }
  GetId("paid").value=Fmt(paid,2)
  GetId("itra").value=Fmt(itra,2)
}

function Paid(Id)
{
 var idsum,idtip
 var tot=0
 if ( Id !== "cash" )
 {
  tot=tot+(+GetVl("cash"))
 }

 var tb=GetId("tblca")
 for ( i=1 ; i < tb.rows.length ; i++ )
 {
   vl=GetVl("caid"+i)
   if ( vl !=="" )
   {
    idsum="casum"+i

    if ( Id !== idsum ) tot=tot+(+GetVl(idsum))
    idtip="catip"+i
    if ( Id !== idtip ) tot=tot-(+GetVl(idtip))
   }
 }

 var tb=GetId("tbltnb")
 for ( i=1 ; i < tb.rows.length ; i++ )
 {
   vl=GetVl("tnbcard"+i)
   if ( vl !=="" )
   {
    idsum="tnbsum"+i
    if ( Id !== idsum ) tot=tot+(+GetVl(idsum))
    idtip="tnbtip"+i
    if ( Id !== idtip ) tot=tot-(+GetVl(idtip))
   }
 }

 var tb=GetId("tblcib")
 for ( i=1 ; i < tb.rows.length ; i++ )
 {
   vl=GetVl("cibcard"+i)
   if ( vl !=="" )
   {
    idsum="cibsum"+i
    if ( Id !== idsum ) tot=tot+(+GetVl(idsum))
    idtip="cibtip"+i
    if ( Id !== idtip ) tot=tot-(+GetVl(idtip))
   }
 }

 return Fmt(tot,2)
}

function MoveItra2Field()
{
 var itra=GetVl("itra")
 var actel=document.activeElement
 if ( actel == null || actel == undefined ) return
 var Id=actel.id 
 if ( Id == null || Id == undefined ) return

 if ( Id !=="cash" && Id.indexOf("casum") <0 && Id.indexOf("tnbsum") <0 && Id.indexOf("cibsum")<0 ) return

 GetId(Id).value=itra
 GetId("itra")=0
}

function OrdSum()
{
 var ord='<m:out expr='$G(%ARG("ORD"))' />'
 if ( ord == "" ) ord='<m:out expr='$G(%ARG("JB"))' />'
 //alert("OrdSum.ord="+ord)
 var prm="w3pay.OrdSum;"+ord
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$TSHL^W3HZMST(PRM)' varName='PRM' varValue='prm' />
 //alert("OrdSum.a="+a)
 a=Trim(a)
 return a
}

function CncFlag()
{
 if ( getCookie("W3PAYCNC"+GetJB()) == '1' ) return true
 return false
}

function Err(tb,Id,i,MsgKey)
{
  if ( CncFlag()) return false

  var vl=GetVl(Id)
  if ( vl == "" )
  {
   MsgA(MsgKey)
   tb.rows[i].style.backgroundColor="yellow"
   GetId(Id).focus()
   return true
  } 
  return false
}

function ErrDate(tb,idmm,idyy,i,MsgKey) 
{
 var d = new Date
 var yymmcur=d.getFullYear()+""+LeadZero(d.getMonth(),2)
 //alert("yymmcur="+yymmcur)
 var yymmcard=GetVl(idyy)+GetVl(idmm)
 //alert("yymmcard="+yymmcard)
 if (yymmcard < yymmcur )
 {
  MsgA(MsgKey)
  tb.rows[i].style.backgroundColor="yellow"
  GetId(Id).focus()
  return true
 } 
 return false
}

function ChkCa(tb,i)
{ 
  var credcardv=GetVl("caid"+i)
  var credcvl=GetVl("cacvv"+i)
  var credtzvl=GetVl("catz"+i)
  var mmyy=GetVl("mmid"+i)+GetVl("yyid"+i)
  var tsh= GetVl("casum"+i)
  var prm="w3ordvw.ChkCa;"+credcardv+";"+credcvl+";"+credtzvl+";"+mmyy+";"+tsh
  //alert("w3pay.ChkCa.prm="+prm)
  var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$CHKCA^W3ORDVW(PRM)' varName='PRM' varValue='prm' />
  a=Trim(a)
  var erv=ParseTxt(a,"~",1,1)
  //alert("i="+i+" a="+a+"  erv="+erv )
  if ( erv !== '000' && erv !== '999' && erv !== '003' )
  {
   var msg=ParseTxt(a,"~",2,2)
   //alert("msg="+msg) 
   MsgI("!"+erv + " " + msg)
   tb.rows[i].style.backgroundColor="yellow"
   return false
  } 

  return true
}

function Submit()
{
 var cacard=""
 var mmid="",vlmmid=""
 var yyid="",vlyyid=""
 var cacvv="",vlcvv=""
 var catz="",vltz=""
 var casum="",vlsum=""
 var catip="",vltip=""
 var vl

 var tb=GetId("tblca")
 var ssum=0
 var ssump=0

 var cash=GetVl("cash")
 //alert("cash="+cash)
 var prm="w3pay.Submit-cash;"+cash
 ssum=ssum+(+cash)
 //alert("prm-cash="+prm)
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$SETCASH^W3PAY(PRM)' varName='PRM' varValue='prm' />
 var dlm=";"

 //alert("Submit.begin")
 var i
 for ( i=1 ; i < tb.rows.length ; i++ )
 {
   tb.rows[i].style.backgroundColor=""
   //alert("Submit.i="+i)
   vl=GetVl("caid"+i)
   if ( vl !=="" || <m:out expr='+$$OUTCA^W3PRM' /> )
   {
     <m:if expr='+$$OUTCA^W3PRM=0'> 
     if ( vl.length < 7 || isNaN(vl) )
     {
      MsgA("WRONGCARDNUMBER")
      tb.rows[i].style.backgroundColor="yellow"
      GetId(Id).focus()
     }

     cacard=cacard+vl+dlm

     if ( ErrDate(tb,"mmid"+i,"yyid"+i,i,"PAGTOKEF") ) return
     mmid=mmid+GetVl("mmid"+i)+dlm
     
     yyid=yyid+GetVl("yyid"+i)+dlm

     if ( Err(tb,"cacvv"+i,i,"CVVWRONG") ) return
     cacvv=cacvv+GetVl("cacvv"+i)+dlm

     if ( Err(tb,"yyid"+i,i,"TZWRONG") ) return
     catz=catz+GetVl("catz"+i)+dlm

     if ( Err(tb,"casum"+i,i,"SUMWRONG") ) return

     <m:if expr='$$J5^W4PRM' >
      if ( !ChkCa(tb,i) ) return
     </m:if>

     </m:if>// --- OUTCA

     var sum= GetVl("casum"+i)
     var sump= GetVl("capaid"+i)
     var tip=GetVl("catip"+i)
     casum=casum+(+sum)+":"+tip+dlm

     <m:if expr='+$$OUTCA^W3PRM'>
      sum=sump 
     </m:if>

     ssum=ssum+(+sum)-tip
     ssump=ssump+(+sump)-tip
   }
   
 }

 cacard=cacard.substr(0,cacard.length-1)
 mmid=mmid.substr(0,mmid.length-1)
 yyid=yyid.substr(0,yyid.length-1)
 cacvv=cacvv.substr(0,cacvv.length-1)
 catz=catz.substr(0,catz.length-1)
 casum=casum.substr(0,casum.length-1)
 catip=catip.substr(0,catip.length-1)
 
 tb=GetId("tbltnb")
 var tnbcard=""
 var tnbsum=""

 for ( i=1 ; i < tb.rows.length ; i++ )
 {
   tb.rows[i].style.backgroundColor=""

   vl=GetVl("tnbcard"+i)
   if ( vl !=="" )
   {
     tnbcard=tnbcard+vl+dlm
     if ( Err(tb,"tnbsum"+i,i,"SUM") ) return
     var sum=GetVl("tnbsum"+i)
     var tip=GetVl("tnbtip"+i)
     ssum=ssum+(+sum)-tip  
     tnbsum=tnbsum+sum+":"+tip+dlm
   }
 }

 tb=GetId("tblcib")
 var cibcard="",cibsum=""
 for ( i=1 ; i < tb.rows.length ; i++ )
 {
   tb.rows[i].style.backgroundColor=""

   vl=GetVl("cibcard"+i)
   if ( vl !=="" )
   {
     cibcard=cibcard+vl+dlm
     if ( Err(tb,"cibsum"+i,i,"SUM") ) return
     var sum=GetVl("cibsum"+i)
     var tip=GetVl("cibtip"+i)
     ssum=ssum+(+sum)-tip
     cibsum=cibsum+sum+":"+tip+dlm
   }
 }
 var ordsum=OrdSum()
 //alert("ssum="+ssum+"  ordsum="+ordsum )

 if ( +ssum !== +ordsum && !CncFlag() )
 {
   MsgA("PAYMSUMNOTEQ2ORDSUM",Fmt(ssum,2)+";"+Fmt(ordsum,2))
   return
 }

 <m:if expr='+$$OUTCA^W3PRM=0'>
  var prm="w3pay.Submit;"+cacard+"~"+mmid+"~"+yyid+"~"+cacvv+"~"+catz+"~"+casum+"~"+catip
 </m:if>

 <m:if expr='+$$OUTCA^W3PRM'>
  var prm="w3pay.Submit;"+cacard+"~~~~~"+casum+"~"+catip
 </m:if>

 //alert("prm1="+prm)
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) S @$$^W3TMPORD@(JB,"PICUL")=1 W $$SETCA^W3PAY(PRM)' varName='PRM' varValue='prm' />

 prm="w3pay.Submit-tnb;"+tnbcard+"~"+tnbsum
 //alert("prm2="+prm)
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$SETTNB^W3PAY(PRM)' varName='PRM' varValue='prm' />

 prm="w3pay.Submit-cib;"+cibcard+"~"+cibsum
 //alert("prm3="+prm)
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$SETCIB^W3PAY(PRM)' varName='PRM' varValue='prm' />

 //alert("cncflag="+CncFlag())
 if ( !CncFlag() )
 {
  parent.SaveOrd('<m:out expr='$G(%ARG("ORD"))'/>','TblOrdVw','<m:out expr='$G(%ARG("CODE"))'/>')
 }

 parent.ifrHide('MUST')
}

function PaidCmpn(cmpn)
{
 var card,sum,i
 var tb=GetId("tbl"+cmpn)
 var st=""
 if ( tb == null || tb == undefined ) return

 for ( i=1 ; i < tb.rows.length ; i++ )
 {
  card=GetVl(cmpn+"card"+i)
  sum=GetVl(cmpn+"sum"+i)
  if ( card !== "" && !isNaN(sum) )
  {
   st=st+card+"^"+sum+":"+GetVl(cmpn+"tip"+i)+";"
  }
 }
 st=st.substr(0,st.length-1) 
 return st
}

function PayOutCA(ind)
{
 <m:if expr='$$PLC^W3PRM'>
  var sum=GetVl("casum"+ind) 
  var tip=GetVl("catip"+ind) 
  var prm="w3pay.PayOutCA;"+ind+";"+sum+";"+tip
  ;
  prm=prm+"~"+GetVl("cash")
  prm=prm+"~"+PaidCmpn("tnb")
  prm=prm+"~"+PaidCmpn("cib")
  //alert("PRM="+prm)
  var a=<m:serverExec expr='N A S PRM=$$^W4PRMSRV(PRM) S A=$$GETURLPLC^W3PAY(PRM) S:A="" A="<PUSTO>" W A' varName='PRM' varValue='prm' />
  if ( a == "<PUSTO>" || a == "" ) a = "NOOUTANS"
  if ( a.substr(0,4) !== "http" )
  {
    MsgA(a)
    return
  }

  //alert("a="+a)

  var url=a
  self.location.replace(url) 
  return
 </m:if>

 /*  ----------------------- NAJAX  ------------------------------
 var PHK="JUW0LRDDOA"
 var ID=4638956

 var sum=GetVl("casum"+ind) 
 var tip=GetVl("catip"+ind) 

 //var MerchantNumber='<m:out expr='$J($G(@$$^W4PRM@("ASH","MASOF")),7)' />'
 var MerchantNumber=ID
 var prm="w3pay.PayOutCA;"+ind+";"+sum+";"+tip
 ;
 prm=prm+"~"+GetVl("cash")
 prm=prm+"~"+PaidCmpn("tnb")
 prm=prm+"~"+PaidCmpn("cib")

 //alert("PaidOutCA.prm="+prm)

 var nom=<m:serverExec expr='W $$NOMCAOUT^W3PAY(PRM)' varName='PRM' varValue='prm' />
 if ( nom.indexOf("_") < 0 )
 {
   MsgA(nom)
   return
 }

 var trans_refNum = nom
 var trans_installments='1'
 var trans_amount=sum
 var trans_currency="ILS"
 var disp_lng="he-IL"
 
 var hrf=HrefWithoutFirst(self)
 if ( hrf.indexOf("replyCode") > -1 )
 {
  hrf=ParseTxt(hrf,"&replyCode",1,1)
 }

 var url_redirect=hrf
 
 var notification_url=hrf

 var Sgn = MerchantNumber + '0' + trans_refNum
 Sgn=Sgn + trans_installments + trans_amount + trans_currency
 //Sgn=Sgn + PLID
 Sgn=Sgn + disp_lng + url_redirect + notification_url + PHK

 Sgn=CryptoJS.SHA256(Sgn)

 var Sgn64 = Sgn.toString(CryptoJS.enc.Base64);

 var hash = encodeURIComponent(Sgn64);

 var src = "https://uiservices.ecom.nayax.com/hosted/default.aspx?"
 src=src+ "merchantId=" + MerchantNumber + "&trans_type=" + '0'
 src=src+"&trans_refNum=" + trans_refNum 
 src=src+"&trans_installments=" + trans_installments 
 src=src+"&trans_amount=" + trans_amount 
 src=src+ "&trans_currency="+trans_currency
 //src=src +"&PLID=" + PLID
 src=src+ "&disp_lng=" + disp_lng
 src=src+"&url_redirect=" + encodeURIComponent(url_redirect)
 src=src+"&noification_url=" + encodeURIComponent(notification_url)
 src=src+"&signature="+hash
 //alert("src="+src)
 self.location.replace(src) 
 -------------------------------------- NAJAX ---------------- */
}
 

function CancelOutCA(refId,Amount)
{
 /* -------------------------- NAJAX ---------------------------
 var PHK="JUW0LRDDOA"
 var ID=4638956

 var MerchantNumber=ID

var CompanyNum=ID
var Currency='0'

var backurl=self.location.href
if ( backurl.indexOf("replyCode") > -1 )
{
    backurl=ParseTxt(backurl,"&replyCode",1,1)
}
if ( backurl.indexOf("&FIRST") > -1 )
{
    backurl=ParseTxt(backurl,"&FIRST",1,1)
}
    backurl=encodeURIComponent(backurl)

var Sgn = CompanyNum + Currency + '00' + Amount + refId + backurl+ PHK
    Sgn = CryptoJS.SHA256(Sgn)
var Sgn64 = Sgn.toString(CryptoJS.enc.Base64);
var hash = encodeURIComponent(Sgn64);

var src = "https://process.ecom.nayax.com/member/remote_charge.asp?"
    src=src + "CompanyNum=" + CompanyNum 
    src=src + "&Currency=" + Currency
    src=src + "&TypeCredit=" + 0
    src=src + "&TransType="  + 0
    src=src + "&Amount=" + Amount
    src=src + "&RefTransID=" + refId
    src=src + "&notification_url=" + backurl
    src=src + "&Signature=" + hash;

    //alert("src="+src)

 self.location.replace(src) 
---------------------------------- NAJAX ----------------------------*/
}


function OnLoad()
{
 <m:if expr='+$$OUTCA^W3PRM=0'>
  GetId("caid1").focus()
 </m:if>
}

function Back()
{
 <m:if expr='+$$OUTCA^W3PRM&(+$D(@$$^W3ORD@(+$G(%ARG("ORD"))))=0)'>
 var i,ssump=0
 var tb=GetId("tblca")
 for ( i=1 ; i < tb.rows.length ; i++ )
 {
   vl=GetVl("capaid"+i)
   ssump=ssump+(+vl)
 }
  
 if ( ssump > 0 )
 {
   MsgA("CREDCARDPAIDNOBACK!")
   return
 }

 //parent.ifrHide('MUST')
 parent.location.reload() 
 return
 </m:if>

 <m:if expr='+$$OUTCA^W3PRM&$D(@$$^W3ORD@(+$G(%ARG("ORD"))))'>
  parent.location.reload()
  return
 </m:if>

 var yes=confirm(Txt4Msg("SAVEPAYMDATA?"))
 if ( yes ) 
 {
  setCookie("W3PAYCNC"+GetJB(),'1',1)
  Submit()
  parent.location.reload()
  return
}
 parent.ifrHide('MUST')
}
</script>
</head>

<body onLoad="OnLoad()" >
<script>
 setCookie("W3PAYCNC"+GetJB(),'',0)
</script>

<div align="center" dir="<m:out expr='$$^%W1DIR' />" >
 <m:exec expr='D ^W3PAY($G(%ARG("ORD")))' />
</div>

<iframe name="cwindow" id="ifr" class="ifr"></iframe>
<iframe name="cwindow" id="ifrmsg" class="ifr"></iframe>

</body>
</m:session>
</html>


















































































































































































