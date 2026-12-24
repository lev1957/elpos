<html>
<!-- -------------------- w4doc.jsp ---------------- -->
<head>
<meta http-equiv="Content-Type" content="text/html; charset=utf-8">
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("W4LKH")' />
</m:if>

<m:exec expr='D INIT^W4DOC' />

<script>

var curnom=0 

<%@ include file="w1proc.jsp" %>
<%@ include file="w4procl.jsp" %>

<m:exec expr='D FORMAT^%W1JS,PARSE^%W1JS' />

function InpDoc()
{
 var a="<m:out expr='$$INP^W4DOC($G(%ARG("NUMBER")))' />"
 if ( a=='1') return true
 return false
}

function HZMH()
{
 <m:if expr='$G(%ARG("NUMBER"))["HZMH"!($G(%ARG("DOC"))="HZMH")' >
 return true
 </m:if>

 return false
}

function MlyPrt()
{
 var a="<m:out expr='$$MLYPRT^W4DOC($G(%ARG("NUMBER")))' />"
 if ( a=='1') return true
 return false
}

function SmbMtb()
{ 
  return '<m:out expr='$$^W4SMBMTB' />'
} 

function ChangeCurrency()
{
 var hrf=HrefWithoutFirst(self)
 hrf=HrefWithoutPrmS(hrf,"&MTB=")
 hrf=hrf+"&MTB="+GetVl("selmtb")
 self.location.replace(hrf)
}

function Lkh()
{
 return '<m:out expr='$G(%ARG("LKH"))' />'
}


function OnKeyCode(e,nom,NOMDOC,el)
{
 if ( typeof NOMDOC == 'undefined' ) NOMDOC="0" 

 var cd=0
 if ( e.keyCode) { cd= e.keyCode }
 if ( e.which ) { cd = e.which }
 //alert("cd="+cd)
 if (!cd) return

 var Code=GetVl('code'+nom)

 //if ( cd == 61 ) {Submit(NOMDOC); return }

/*
 if ( cd == 61 )
 {
  var Code1=Code.replace(/\=/g,"")
  
  return
 }
*/
 //alert("cd="+cd)

 if ( cd == 115 ) 
 {
  Code=Code.replace(/\?/g,"")
  if ( Code !== "" ) { ShowItemCard(Code,'CR-'+nom); return }
  GetId('code'+nom).value=Code
  return
 }

 /*
 if ( cd == 115 )
 {
  <m:if expr='$$HMK^W4LHB' >
   Pay(Lkh());
   return
  </m:if>

 }
*/

 if ( cd == 13 ) cd=9
 if ( cd == 40 ) LineUpDown(nom,1,NOMDOC)

 var code=el.value
 if ( cd == 38 )
 {
  if ( code.indexOf("&") >-1 ) return

  LineUpDown(nom,-1,NOMDOC)
 } 
}

function KeyUpRkv(e,i)
{
 var cd=0
 if ( e.keyCode) { cd= e.keyCode }
 if ( e.which ) { cd = e.which }
 //alert("cd="+cd)
 if ( cd == 9 || cd == 13 || cd== 27 || cd ==40 ) return

 ChangeSum(i)
}

function OnKeyPress(e,nom,NOMDOC)
{
 if ( typeof NOMDOC == 'undefined' ) NOMDOC="0" 

 var cd=0
 if ( e.keyCode) { cd= e.keyCode }
 if ( e.which ) { cd = e.which }
 //alert("cd="+cd)
 if (!cd) return

 if ( EnterPressed(cd) ) { LineUpDown(nom,1,NOMDOC) ; Delay(); return }
 if ( cd == 40 ) { LineUpDown(nom,1,NOMDOC) ; Delay() ; return}
 if ( cd == 38 ) { LineUpDown(nom,-1,NOMDOC) ; Delay() ; return }
}

function LineUpDown(nom,step,NOMDOC)
{
  
  var trid=GetId("trid"+nom)
  if ( trid == null || trid == undefined ) return

  var tridn=GetId("trid"+(+nom+1))
  if ( (tridn == null || tridn == undefined) && step>0 )
  {
   Plus(NOMDOC,nom)
   return
  }

  var nexttr=TblDoc().rows[trid.rowIndex+step]
  if ( nexttr == null || nexttr == undefined ) return
  var nexttrid=nexttr.id
  NEXT=nexttrid.substr(4)
  //alert("nexttrid="+nexttrid+"  NEXT="+NEXT) 
  var nextel=GetId("code"+NEXT)
  if ( nextel == null || nextel == undefined ) return
  nextel.focus()
}

function GetPrMam()
{
  if ( InpDoc() ) return false

  var prmam='<m:out expr='$G(%ARG("PRMAM"))' />'
  if ( prmam == '' ) prmam=<m:out expr='$$PRMAM^W3PRM' />
  if (+prmam > 0 ) return true
  return false
}

function GetPrMamVl()
{
  if (GetPrMam()) return '1'
  return '0' 
}

function GetMam()
{
 return <m:out expr='+$G(@$$^W4PRM@("MAM"))' /> 
}


function GetMtb()
{
  return '<m:out expr='$G(%ARG("MTB"))' />'
} 

function Code(i)
{
 return ClrSmb(GetVl("code"+i))
}

function ItemName(i)
{
 return GetVl("name"+i)
}

function SerNum(i)
{
 return GetVl("sernum"+i)
}

function EM(i)
{
 return GetVl("em"+i)
}

function Color(i)
{
 return GetVl("color"+i)
}

function Size(i)
{
 return GetVl("size"+i)
}

function Prc(i)
{
 return GetVl("prc"+i)
}

function Qn(i)
{
 return GetVl("qn"+i)
}

function Disc(i)
{
 return GetVl("disc"+i)
}

function Bft(i)
{
 return GetNumHTML("bft"+i)
}

function Aft(i)
{
 return GetNumHTML("aft"+i)
}

function CmntSt(i)
{
 return GetVl("cmnt"+i)
}

function SetName(code,newname)
{
  var prm="w4doc.SetName;"+code+";"+ClWeb(U2L(newname))
  //alert("SetName:prm:"+prm)
  var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D SETNAME^W4PRT(PRM) W 1' varName='PRM' varValue='prm' />
}

function SetPrice(code,newprice,em)
{
  var prm="w4doc.SetPrice;"+code+";"+newprice+";"+em+";<m:out expr='$G(%ARG("VD"))' />;<m:out expr='$G(%ARG("NUMBER"))' />;<m:out expr='$G(%ARG("DAT"))' />"
  //alert("SetPrice:prm:"+prm)
  var a=<m:serverExec expr='N PAR,NAME S PRM=$$^W4PRMSRV(PRM) D SETMH^W4PRT(PRM) W 1' varName='PRM' varValue='prm' />
}

function OnChangeEm(i)
{
 var prm="w4doc.OnChangeEm;"+i+";"+EM(i)
 //alert("prm="+prm)
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$CHNPRC^W4DOC(PRM)' varName='PRM' varValue='prm' />
 a=Trim(a)
 //alert("a="+a)
 if ( a=='-') return
 GetId("prc"+i).value=a
 ChangeSum(i)
}

function OnChangePrMam()
{
 var prm="w4doc.OnChangePrm;"+GetTz()+";"+GetDiscPrc()+";"+GetDiscNis()
 prm=prm+";"+GetDlvPay()+";"+ClWeb(U2L(GetComment()))
 prm=prm+";<m:out expr='$G(%ARG("MTB"))' />"
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D PUTHD^W4DOC(PRM) W 1' varName='PRM' varValue='prm' />
 var arrprmam=document.getElementsByName("prmam")

 var hrf=HrefWithoutFirst(self)
 hrf=HrefWithoutPrmS(hrf,"&PRMAM")
 //alert("hrf="+hrf) 

 if (arrprmam[1].checked)
  { self.location.replace(hrf+"&PRMAM=1") }
  else
  { self.location.replace(hrf+"&PRMAM=0") }
}

function OnChangeName(i)
{
  curnom=i
  var code=Code(i)
  //alert("code="+code)
  if ( code == "" ) return ;
  
  if ( !IsCode(code) ) 
  { 
    MsgA("CODEISWRONG")
    FocSelID("code"+i)
    return
  }

  var NewName=GetVl("name"+i)

  if ( NewName == '' ) return
  if ( code == '0' ) { ChangeSum(i) ; return }

  prm = "w4doc.OnChangeName;"+code

  var OldName=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) S A=$$GETNAME^W4PRT($$FUNC^%UCASE(PRM)) S:A="" A="<PUSTO>" W A' varName='PRM' varValue='prm' />
  if ( OldName == '<PUSTO>' ) OldName =""
  OldName=OldName.replace(/ /g,"")
  if ( OldName !== '' && NewName !==' ' && NewName !=='' && OldName !== NewName )
   {
     var chn=confirm(Txt4Msg("CHANGEOLDNAME2NEW",OldName+";"+InvH(NewName)))
     if ( !chn ) return
   }

  SetName(code,NewName) // -- SET NAME IN ^PAR
}

function OnChangePrice(i)
{
  curnom=i
  var code=Code(i)
  //alert("code="+code)
  if ( code == "" ) return ;
  if ( !IsCode(code) ) 
  {
   MsgA("CODEISWRONG")
   FocSelID("code"+i)
   return
  }

  var NewPrice=Prc(i)
  var em=EM(i)

  if ( NewPrice == '' ) return
  if ( isNaN(NewPrice) ) return

  prm = "w4doc.OnChangePrice;"+code+";"+em

  var a=<m:serverExec expr='N W4DOC S PRM=$$^W4PRMSRV(PRM) S W4DOC="",A=$$GET^W4PRT(PRM,1) S:A="" A="<PUSTO>" W A' varName='PRM' varValue='prm' />
  //alert("a="+a)
  a=Trim(a)
  var OldPrice=Parse(a,";",1,1)
  var mam=Parse(a,";",2,2)

  if ( mam == '1' )
  { 
   if ( OldPrice == '<PUSTO>' ) OldPrice =""

   //alert("OldPrice="+OldPrice+" NewPrice="+NewPrice)

   OldPrice=OldPrice.replace(/ /g,"")
   if ( OldPrice !==' ' && OldPrice !== '' && +OldPrice !== +NewPrice )
   {
     var chn=confirm(Txt4Msg("CHANGEOLDPRICE2NEW",OldPrice+";"+Format(NewPrice,2)))
     if ( !chn ) return
   }
  }

  SetPrice(code,NewPrice,em) // -- SET PRICE IN ^PAR
} 

function DiscNis(el)
{
 var tot=GetNumHTML("tot")
 var disca=GetNumHTML("disca")
 var dif=+tot-disca
 //alert("dif="+dif)
 if ( !VldDisc(el,dif) ) return false
 OnChangeSum(el)
 return true
}

function OnChangeComment(i)
{
 ChangeSum(i)
}

function DiscPrc(el)
{
 return DiscItem(el)
}

function DiscItem(el)
{
 if ( !VldDiscAh(el) ) return false

 OnChangeSum(el)
 return true
}

function TblDoc()
{
 return GetId("TblInvcBd")
}

function SumDoc(i,sumbft,sumaft)
{
  if ( typeof i == 'undefined' ) i=0
  if ( typeof sumbft == 'undefined' ) sumbft=0
  if ( typeof sumaft == 'undefined' ) sumaft=0

  //alert("SumDoc: i="+i)
  var Tbl=TblDoc()
  var k,vl,ki
  for ( k=1 ; 1>0 ; k++ )
  {
    ki=Tbl.rows[k].id
    if ( ki.indexOf("trid") == -1 ) break ;
    ki=ki.substr(4)
    if ( +ki !== +i)
     {
       vl=Bft(ki)
       if ( isNaN(vl) ) vl=0;
       sumbft=+sumbft+(+vl)
       //alert("ki="+ki+"  vl="+vl+"  sumbft="+sumbft)

       vl=Aft(ki)
       if ( isNaN(vl) ) vl=0;
       sumaft=+sumaft+(+vl)
     }
  }

  //alert("sumbft="+sumbft+" sumaft="+sumaft)

  ShowTot(sumbft,sumaft)  
}


function ChangeSum(i)
{
  //alert("i0="+i)
  var Tbl=TblDoc()
  if ( i == 0 ) { i=Tbl.rows[1].id ; i = i.substr(4) }
  //alert("i="+i)

  var nmid="name"+i
  var nmvl=GetVl(nmid)
  var sernumid="sernum"+i
  var sernumvl=GetVl(sernumid)
  var prcid="prc"+i
  var prcvl=GetVl(prcid)
  var qnid="qn"+i

  GetId(prcid).value=ClearNum(GetVl(prcid))
  GetId(qnid).value=ClearNum(GetVl(qnid))

  if ( !isNaN(prcvl) ) 
  {
   if (+prcvl !== 0 && nmvl.replace(/ /g,"")=="" ) 
    {
     MsgA("FILLITEMNAME")
     GetId(nmid).focus()
     return
    }
  }

  var prmam=GetPrMam()

  var mam=GetMam()
  var prm="w4doc.ChangeSum;"+Code(i)
  var mamcd=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$MAM^W4DMAM(PRM)' varName='PRM' varValue='prm' />
  mamcd=Trim(mamcd)
  var mam1=mam
  if ( mamcd =='0' ) mam1=0

  if (!prmam)
  {
   var bftvl=SumSt(i)
   var aftvl=Format(bftvl*(100+mam1)*.01,2)
  }

  if (prmam)
  {
   var aftvl=SumSt(i)
   var bftvl=Format(aftvl*100/(100+mam1),2)
  }

  //alert("i="+i+" aftvl="+aftvl+" bftvl="+bftvl )

  var bftid="bft"+i
  var aftid="aft"+i

  var bftidel=GetId(bftid)
  var aftidel=GetId(aftid)
  if ( bftidel !== null && bftidel !== undefined )
  {
   bftidel.innerHTML=bftvl+"&nbsp;"+SmbMtb()
  } 

  if ( aftidel !== null && aftidel !== undefined )
  {
   aftidel.innerHTML=aftvl+"&nbsp;"+SmbMtb()
  }

  var prm="w4doc.ChangeSum;"+i+";"+ClWeb(Code(i))+";"+ClWeb(U2L(ItemName(i)))
  prm=prm+";"+ClWeb(Prc(i))+";"+ClWeb(Qn(i))+";"+ClWeb(Disc(i))
  prm=prm+";"+ClWeb(SerNum(i))
  prm=prm+";"+ClWeb(EM(i))
  prm=prm+";"+ClWeb(Color(i))
  prm=prm+";"+ClWeb(Size(i))
  prm=prm+";"+ClWeb(U2L(CmntSt(i)))

  //alert("prm="+prm)
  var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D PUT^W4DOC(PRM) W 1' varName='PRM' varValue='prm' />

  var sumbft= bftvl
  var sumaft= aftvl
 
  //alert("i="+i+"  bftvl="+bftvl)

  SumDoc(i,sumbft,sumaft)
}


function GetDiscPrc()
{
 return GetVl("discprc")
}

function GetDiscNis()
{
 return GetVl("discnis")
}

function GetDlvPay()
{
 return GetVl("dlvpay")
}

function Igul(total)
{
 var total0=total
 total=Format(total,0)
 GetId("igul").innerHTML="<b>"+Format(total-Format(total0,2),2)+"</b>&nbsp;"+SmbMtb()
 GetId("itot").innerHTML="<b>"+Format(total,2)+"</b>&nbsp;"+SmbMtb()
}

function ShowTot(sumbft,sumaft)
{
  var ahmam=GetMam()
  var discprc=+GetDiscPrc()
  var discnis=+GetDiscNis() 
  var disca=Format(sumaft*discprc*.01,2)
  var dmsh=+GetDlvPay() 
  var total=Format(+sumaft-disca-discnis+dmsh,2)

  GetId("bftot").innerHTML="<b>"+Format(sumbft,2)+"</b>&nbsp;"+SmbMtb()
  if ( GetId("aftot") !== null && GetId("aftot") !== undefined ) 
  { 
   GetId("aftot").innerHTML="<b>"+Format(sumaft,2)+"</b>&nbsp;"+SmbMtb()
  }

  GetId("tot").innerHTML="<b>"+Format(sumaft,2)+"</b>&nbsp;"+SmbMtb()

  GetId("disca").innerHTML="<b>"+disca+"</b>&nbsp;"+SmbMtb()
  GetId("total").innerHTML="<b>"+total+"</b>&nbsp;"+SmbMtb()

  <m:if expr='+$$^W4NOIGUL=0'>
  Igul(total)
  </m:if>

  //GetId("tax").innerHTML="<b>"+Format(total*ahmam/(100+ahmam),2)+"</b>&nbsp;"+SmbMtb()
  var smam=0
  if ( +sumaft !== 0 ) smam=(sumaft-sumbft)+((total-sumaft)*ahmam/(100+ahmam))
  var taxel=GetId("tax")
  if ( taxel !== null && taxel !== undefined )
  {
   taxel.innerHTML="<b>"+Format(smam,2)+"</b>&nbsp;"+SmbMtb()
  } 
}

function OnChangeSum(el)
{
   if ( el == undefined || el == null ) return
   el.value=Format(el.value,2)
}


function Back()
{
  BackHref("HRFHBY")
} 

function SetEm(idem,em)
{
  var emel=GetId(idem) 
  if ( emel == null || emel == undefined ) return
  emel.value=em 
  return 
 
  var i
  for ( i=0 ; i < emel.options.length ; i++ )
  {
   //alert("i="+i+ " vl="+ emel.options[i].value)
   if ( emel.options[i].value == em ) 
   {
    emel.selectedIndex=i 
    return
   }
  }
}

function HideMe()
{
  ifrHide('MUST','ifrmsg')
}

function MeasureTable()
{
 var to="w4sp.jsp?JB="+GetJB()+"&GLOB=MLMIDA&FIRST=1" 
 CallIfr(to,"ifrmsg",self,10,"94%","94%")
}

function OneGlPar()
{
 <m:if expr='$$ONEGLPAR^W3PRM' >
  return true
 </m:if>

 return false
}

function Par2Tbl(elid,elpar)
{
  var elv=elpar
  //alert( "elv0="+elv )
  var len=elv.length

  elv=CdSuper(elv)
  GetId(elid).value=elv

 /*-- 01.05.23
  if ( elv.substr(0,1) == "&" && !isNaN(elv.substr(1,1)) )
  {
   if ( len > 8 )  elv=+elv.substr(len-8,8)
   else { elv = +elv.substr(1) }
   //alert("elv="+elv)
   GetId(elid).value=elv
  }
 */

  var ind=elid.substr(4)
  var idname="name"+ind
  var idprc="prc"+ind
  var iddisc="disc"+ind
  var idem="em"+ind

  //alert("elpar="+elpar+"  elv="+elv+"  idname="+idname+"  idprc="+idprc)
  var prm="w4doc.Par2Tbl;"+elv+";"+Org()
  if ( elv.length >0 )
  {
   //alert("prm="+prm)
   elv=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$TRCODE^W4PRT(PRM)' varName='PRM' varValue='prm' />
   elv=Trim(elv)
   //alert("elv="+elv)
   GetId("code"+ind).value=elv
  }

  if ( elv !== '0' )
  {
   prm="w4doc.Par2Tbl;"+elv+"^"+Org()
   var vl=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) N A S A=$$GETPRM^W4PRT(PRM) S:A="" A="<PUSTO>" W A' varName='PRM' varValue='prm' />
   vl=Trim(vl) 
   if ( vl == '<PUSTO>' ) vl =""
   //alert("vl="+vl)
   var name=unescape(ParseTxt(vl,";",1,1))
   var prc=ParseTxt(vl,";",2,2)
   <m:if expr='$G(%ARG("LKH"))&($G(%ARG("DOC"))="HBW")&($G(%ARG("VD"))="TM")&$$NOMHTM^W4PRM'> 
   prc=0
   </m:if>
   var em=ParseTxt(vl,";",3,3)
   var kf=ParseTxt(vl,";",4,4)
   var disc=ParseTxt(vl,";",5,5)
   if ( name == "" && ( MlyPrt() || OneGlPar() ))
   {
     var cr=confirm(Txt4Msg("CREATENEWITEM"))
     if ( !cr ) return
     ShowItemCard(elv,"CR-"+ind)
     return
   }

   GetId(idname).value=Txt4Inp(name)
   GetId(idprc).value=prc
   var discel=GetId(iddisc)
   if ( discel !== null && discel !== undefined ) GetId(iddisc).value=disc
   //alert("em="+em+"  idem="+idem)
   SetEm(idem,em)
  }

  if ( +Qn(ind) == 0 ) { GetId("qn"+ind).value=1 }

  ChangeSum(ind)

  if ( GetVl(idname) == "" ) { GetId(idname).focus() }
  else
  {
   <m:if expr='$$SERNUM^W3PRM' >
   FocSelID("sernum"+ind) 
   return
   </m:if>

   if ( +GetVl("prc"+ind)  == 0 )
   {
    FocSelID("prc"+ind) 
    return
   }
   
   FocSelID("qn"+ind) 
  }
  return
}

function ShowItemCard(code,opt)
{
 
 if ( typeof opt == 'undefined' ) opt='VW'
 
 code=code.replace(/\?/g,"")
 //alert("code="+code)
 var to="w4mlprt.jsp?JB="+GetJB()+"&CODE="+code+"&MODE="+opt+"&FIRST=1"
 CallIfr(to,"ifrmsg",self,10,"94%","94%")
}

function Delete(rowid)
{
 var del=confirm(Txt4Msg("AREYOUSURE"))
 if ( !del ) return

 var tb=TblDoc()
 if ( tb == null || tb == undefined) return ;
 var sh=GetId(rowid).rowIndex
 tb.deleteRow(sh)
 var prm="w4doc.Delete;"+sh
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D DEL^W4DOC(PRM) W 1' varName='PRM' varValue='prm' />
 SumDoc(0)
}

function InpPrc(nomcel,newrow,prm)
{
 var celprc=newrow.insertCell(nomcel) 
 celprc.align="center"
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$INPPRC^W4DOC(PRM)' varName='PRM' varValue='prm' />
 celprc.innerHTML=a
}

var tc=0 ;
function Find(idsrch,idto,idprc,gl)
{
 if ( tc == 1) return ;
 //alert("el="+el)

 noIfrHide=0;
 var elv=GetVl(idsrch)
 elv=ClrSmb(elv)
 if ( elv == '=' ) return

 //alert("elv="+elv+"  code="+IsCode(elv) )

 if ( IsCode(elv) ) { Par2Tbl(idto,elv); return; }

 var fr=document.getElementById("ifr")

 var to="w4find.jsp?JB="+GetJB()+"&FIND="+ClWeb(U2L(elv))+"&ID="+idto+"&GL="+gl+"&MYID=ifr"
 //alert("to="+to) 
 fr.src=to

 fr.style.left="300px"
 fr.style.width="600px"
 fr.style.height="500px"
 fr.style.top=(+document.body.scrollTop+150)+"px"
 fr.style.backgroundColor="white"
 fr.style.visibility="visible"
}

function Plus(nom,ind)
{
 var tbl=TblDoc()
 var sh=GetId("trid"+ind).rowIndex

 var tridn,indn,sh1

 sh1=sh+1

 tridn=tbl.rows[sh1].id
 indn=tridn.substr(4)
 //alert("sh="+sh+" tridn="+tridn+" ind="+ind+" indn="+indn)

 if ( indn == "" ) indn=+ind+2

 var newrow=tbl.insertRow(sh1)

 var indnew= (+ind+(+indn))/2
 
 newrow.id="trid"+indnew

 //alert("tridn="+tridn+" ind="+ind+" indn="+indn+"  indnew="+indnew)

 var celcd=newrow.insertCell(0) 
 var prm="w4doc.Plus;"+nom+";"+indnew
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$INPCODE^W4DOC(PRM)' varName='PRM' varValue='prm' />
 celcd.innerHTML=a
 celcd.align="center"

 var celnm=newrow.insertCell(1) 
 celnm.align="center"
 a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$INPNAME^W4DOC(PRM)' varName='PRM' varValue='prm' />
 celnm.innerHTML=a

 var nomcel=2
 <m:if expr='$$SERNUM^W3PRM'>
 var celser=newrow.insertCell(nomcel) 
 celser.align="center"
 a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$INPSERNUM^W4DOC(PRM)' varName='PRM' varValue='prm' />
 celser.innerHTML=a
 nomcel=nomcel+1
 </m:if>

 if ( MlyPrt() )
 {
  var celem=newrow.insertCell(nomcel) 
  celem.align="center"
  a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$INPEM^W4DOC(PRM)' varName='PRM' varValue='prm' />
  celem.innerHTML=a
  nomcel=nomcel+1
 }

 <m:if expr='+$$^W4MLQNMH=0'>
 InpPrc(nomcel,newrow,prm)
 nomcel=nomcel+1
 </m:if>

 var celqn=newrow.insertCell(nomcel) 
 celqn.align="center"
 a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$INPQN^W4DOC(PRM)' varName='PRM' varValue='prm' />
 celqn.innerHTML=a
 nomcel=nomcel+1

 <m:if expr='$$^W4MLQNMH'>
 InpPrc(nomcel,newrow,prm)
 nomcel=nomcel+1
 </m:if>

 <m:if expr='+$$NODISCST^W4LKH=0'>
 var celdisc=newrow.insertCell(nomcel) 
 a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$INPDISC^W4DOC(PRM)' varName='PRM' varValue='prm' />
 celdisc.innerHTML=a
 celdisc.align="center"
 nomcel=nomcel+1
 </m:if>

 var celbft=newrow.insertCell(nomcel) 
 celbft.id="bft"+indnew
 celbft.align="right"
 celbft.dir="LTR"
 celbft.style.color="black"
 var prmnom="w4doc.Plus;"+nom
 var hbz=<m:serverExec expr='S PRMNOM=$$^W4PRMSRV(PRMNOM) W $$HBZ^W4DOC(PRMNOM)' varName='PRMNOM' varValue='prmnom' />
 if ( hbz=='1' ) { cel7.style.color="red" }
 a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$INPBFTAX^W4DOC(PRM)' varName='PRM' varValue='prm' />
 celbft.innerHTML=a+" "+SmbMtb()
 nomcel=nomcel+1


 var celaft=newrow.insertCell(nomcel) 
 celaft.id="aft"+indnew
 celaft.align="right"
 celaft.dir="LTR"
 celaft.style.color="black"
 if ( hbz=='1' ) { celaft.style.color="red" }
 a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$INPAFTAX^W4DOC(PRM)' varName='PRM' varValue='prm' />
 celaft.innerHTML=a+" "+SmbMtb()
 nomcel=nomcel+1

<m:if expr='$$CMNST^W4LKH'>
 var celcmn=newrow.insertCell(nomcel) 
 celcmn.align="center"
 a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$INPCMNST^W4DOC(PRM)' varName='PRM' varValue='prm' />
 celcmn.innerHTML=a
</m:if>

 GetId("code"+indnew ).focus()
}

function GetTz()
{ 
 return GetVl("TZ")
}

function GetComment()
{ 
 return GetVl("cmnt")
}

function GetPrm()
{
 var prm=GetTz()+";"
 prm=prm+ClrVl("comment")+"~"+GetVl("chkprv")+";"
 prm=prm+ClWeb(GetDiscPrc())+";"+ClWeb(GetDiscNis())+";"
 prm=prm+ClWeb(GetDlvPay())+";"
 prm=prm+ClWeb(GetMtb())+";"
 prm=prm+GetVl("ERUADATE:D")+";"+GetVl("ERUATIME:T")+";"+GetVl("guests")+";"
 prm=prm+ClWeb(GetVl("mazmin"))+";"+GetVl("pelemazmin")+";"

 <m:if expr='$$^W4NOIGUL=0'>
 prm=prm+GetNumHTML("itot")
 </m:if>

 <m:if expr='$$^W4NOIGUL'>
 prm=prm+GetNumHTML("total")
 </m:if>

 if ( InpDoc() )
 {
  var dat=GetVl("DAT:D")
  var datp=GetVl("DATP:D")
  if ( dat == "" || !DatVld("DAT") )
  {
   dat=GetHTML("todate")
   datp=GetHTML("paymentdate")
  }
  //alert("dat="+dat)

  prm=prm+";"+dat+";"+datp 
 }
 return prm
}

function Submit(NOM)
{
 //alert("curnom="+curnom)
 //alert("w4doc.Submit.NOM="+NOM)
 if ( curnom !==0 ) ChangeSum(curnom) 

 if ( InpDoc() )
 {
  var dd=GetId("DATIDdd")
  if ( dd !== undefined && dd !== null ) 
  {
   if ( GetVl("DAT:D") == ".." || !DatVld("DAT") )
   { 
    MsgA("WRONGDATE")
    return
   } 
  }
 }
 if ( !VldDoc() ) return
 var i;
 var ord=GetVl("order")
 if ( ord == "" ) ord=GetVl("hzmh")+"HZMH"
 
 if ( !isNaN(ord) && ord !== "" )
 {
  var prmord="w4doc.Submit;"+ord+";"+Org()+";<m:out expr='$G(%ARG("VD"))' />"
  //alert("prmord="+prmord)
  var a=<m:serverExec expr='S ORD=$$^W4PRMSRV(PRMORD) W $$EXISTORD^W4DOC(ORD)' varName='PRMORD' varValue='prmord' />
  //alert("a="+a)
  if ( a == '0' )
  {
   var conf=confirm(Txt4Msg("ORDERNOTTYPED",ord))
   if ( !conf ) return
  }
 }

 var prm="w4doc.Submit;"+NOM+";"+ord+";"+GetPrMamVl()
 prm=prm+";"+GetPrm()

 //alert("prm="+prm)
 
 var Number=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$SUBMIT^W4DOC(PRM)' varName='PRM' varValue='prm' />

 //alert("Number="+Number)
 var ans=Number

 if ( ans.indexOf("Z")>-1 ) { ans=ParseTxt(ans,"Z",1,1) }

 if (isNaN(ans.substr(0,1)))
 {
   prm=ParseTxt(ans,";",2,2)
   ans=ParseTxt(ans,";",1,1)

   MsgA(ans,prm);
   return;
 }

 
 <m:if expr='$$DOCCSR^W4LKHCSR&(+$$INP^W4DOC($G(%ARG("NUMBER")))=0)' >
  <m:if expr='$G(%ARG("VD"))=""' >
   Number=Number+"H"
  </m:if>
  var prm="w4doc.Submit;"+Number
  //alert("Number="+Number)
  var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$^W4PCHMK(PRM)' varName='PRM' varValue='prm' />
  a=Trim(a)
  if ( a !== "OK" )
  {
   var prmer=ParseTxt(a,";",2,2)
   a=ParseTxt(a,";",1,1)
   MsgA(a,prmer)
  }

  Back()
  return
 </m:if>

 
 var divbut=GetId("divbut")
 divbut.style.visibility="hidden"

 var dop=""
 if ( !InpDoc() && !HZMH() )
 {
  dop="&PRINT=1" 
 }

 if ( InpDoc() && Org() !=="" )
 { dop="&SPK="+Org() }


 var to="w4docvw.jsp?JB="+GetJB()+"&NUMBER="+Number+"&DOC=HBW"+dop
 
 var cmd="self.location.replace('"+to+"')"
 //alert("cmd="+cmd)
 setTimeout(cmd,1000)
 return 
}

function SumSt(k)
{
 var qn=Qn(k)
 var prc=Prc(k)
 var disc=Disc(k)

 if ( isNaN(qn) ) qn=0
 if ( isNaN(prc) ) prc=0
 if ( isNaN(disc) ) disc=0

 var vl=qn*prc*(100-disc)*.01
 return Format(vl,2)
}

function BftVl(k)
{
 var vl
 var prmam=GetPrMam()
 var ahmam=GetMam()
 if (prmam)
 {
  vl=SumSt(k)*100/(100+ahmam)
 }
 else { vl=SumSt(k) }

 if ( +vl == 0 ) return ""

 return Format(vl,2) 
}

function AftVl(k)
{
 var vl
 var prmam=GetPrMam()
 var ahmam=GetMam()

 if (!prmam)
 {
  vl=Format(SumSt(k)*(100+ahmam)*.01,2)
 }
 else
 {
  vl=SumSt(k)
 }
 //alert("AftVl:prmam="+prmam+" vl="+vl)

 if (+vl == 0 ) return ""
 return Format(vl,2)
}

function Compute()
{ 
  var Tbl=TblDoc()
  var prmam=GetPrMam()

  var k,ki
  for ( k=1 ; 1>0 ; k++ )
  {
   ki=Tbl.rows[k].id
   if ( ki.indexOf("trid") < 0 ) break ;
   ki=ki.substr(4)

   bftid="bft"+ki
   elb=GetId(bftid)
   aftid="aft"+ki
   ela=GetId(aftid)

   if ( elb !== null && elb !== undefined && ela !==null && ela !== undefined )
   {
    bftvl=BftVl(ki)
    aftvl=AftVl(ki)
    GetId(bftid).innerHTML=bftvl+"&nbsp;"+SmbMtb()
    if ( GetId(aftid) !== null && GetId(aftid) !== undefined )
    {
     GetId(aftid).innerHTML=aftvl+"&nbsp;"+SmbMtb()
    }
   } 
  }
  ChangeSum(0)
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

function Pay(cust)
{
 if (!VldDoc()) return

 var i;
 var prm="w4doc.Pay;0;"+GetVl("order")+";"+GetPrMam()+";"+GetPrm()

 var Nom=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$SUBMIT^W4DOC(PRM,"TMP")' varName='PRM' varValue='prm' />

 if (isNaN(Nom))
 {
   MsgA(Nom);
   if ( Nom == "ERRTZ" || Nom == "NOTTZ" ) { GetId("TZ").focus() }
   return;
 }

 PutHrf("HRFCB",HrefWithoutFirst(self))
 var to="w4lcbcr.jsp?JB="+GetJB()+"&LKH="+cust+"&FIRST=1"
 
 self.location.replace(to)

}

function FindOrd(docfrom,org,dat)
{
 var to="w4ordlist.jsp?JB="+GetJB()
 to=to+"&DOC="+docfrom+"&ORG="+org+"&DAT="+dat+"&WIN=IFRORD"

 CallIfr(to,"ifrord",self,100,"90%","90%")
}

function Org()
{ 
 var org="<m:out expr='$G(%ARG("SPK"))' />"
 if ( org == "" )
  { org="<m:out expr='$G(%ARG("LKH"))' />" }
 if ( org == "" )
  { org="<m:out expr='$G(%ARG("ORG"))' />" }

 return org
}

function ShowOrd(org,doc)
{
 var ord=GetVl("order")

 if ( org.indexOf("_I") > -1 && doc == "HZ" )
 { 
   org=ParseTxt(org,"_I",1,1)
   doc="IHZ"
 } 

 if ( doc == "HZMH" ) ord=GetVl("hzmh")

 if ( ord == "" )
 {
   MsgA("FILLORDERNUMBER")
   GetId("order").focus()
   return 
 }

 if ( isNaN(ord) ) return

 var prm="w4doc.ShowOrd;"+ord+";"+org+";"+doc
 //alert("prm="+prm)
 var ex=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$EXISTORD^W4DOC(PRM)' varName='PRM' varValue='prm' />
 ex=Trim(ex)
 //alert("ex="+ex+" doc="+doc) 
 if ( ex == '0' )
 {
   MsgA("ORDERNOTEXIST")
   return
 }

 var prmorg=""
 if ( doc == "IHZ" ) // { prmorg="&SPK="+org }
 {
   //alert("org="+org+" ord="+ord)
   ShowSupplOrd(org,ord,'IFR')
   return
 }

 if ( doc == "HZ" ) { prmorg="&SPK="+org }

 var to="w4docvw.jsp?JB="+GetJB()+prmorg+"&NUMBER="+ord+doc+"&VD=HBW&VIEWONLY=1&WIN=IFRORD"
 CallIfr(to,"ifrord",self,100,"80%","80%")
}

function CopyOrd2Invoice(doc,org)
{
 var nomord=GetVl("order")
 if ( doc == 'HZMH') nomord= GetVl("hzmh")+"HZMH"

 var nomhb="<m:out expr='+$G(%ARG("NUMBER"))' />"
 
 if ( nomord == "" )
 {
   MsgA("FILLORDERNUMBER")
   GetId("order").focus()
   return
 }

 var prm="w4doc.CopyOrd2Invoice;"+org+";"+nomord+";"+nomhb+";"+GetPrMamVl()+";"+doc
 //alert("prm="+prm)
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$COPYORD2INVOICE^W4DOC(PRM)' varName='PRM' varValue='prm' />
 a=Trim(a) 
 if ( a !== "OK" )
 {
  var prmer
  prmer=ParseTxt(a,";",2,2)
  a=ParseTxt(a,";",1,1)
  MsgA(a,prmer)
  return
 } 

 var hrf=HrefWithoutFirst(self)
 self.location.replace(hrf)
}

function ShowPrcCSR(el)
{
  var Id=el.id
  var nom=Id.substr(2)
  var cdid="code"+nom
  var cd=GetVl(cdid)
  if ( cd == "" ) return
  window["prccsrcd"]=cd
  var nmid="name"+nom 
  var nm=GetVl(nmid)
  GetId("cdnm").innerHTML=nm
  var prm="w4doc.ShowPrcCSR;"+cd
  var prccsr=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $J($$MH^W4P(PRM),2,2)' varName='PRM' varValue='prm' />

  GetId("prccsr").value=prccsr
  var crd=el.getBoundingClientRect() 
  var div=GetId("divprccsr")
  var Top=window.pageYOffset+crd.top-<m:out expr='+$$^W4KF(100)' />
  div.style.top=Top
  div.style.left=crd.left-<m:out expr='+$$^W4KF(250)' />
  //alert("top="+div.style.top+" left="+div.style.left)
  div.style.backgroundColor="white"
  div.style.zIndex=10
  div.style.display="block"
}

function SbmPrcCSR(sbm)
{
 var div=GetId("divprccsr")
 if ( div == null || div == undefined ) return
 if ( typeof sbm == 'undefined' ) sbm='0'
 if ( sbm == '0' ) { div.style.display="none"; return }

 var cd=window["prccsrcd"]
 delete window["prccsrcd"]
 if ( cd == null || cd == undefined || cd == "" ) return
 var prc=GetVl("prccsr")
 var prm="w4doc.ShowPrcCSR;"+cd+";"+prc
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) N CD,MH S CD=$P(PRM,";"),MH=$P(PRM,";",2) D:CD PUT^W4P(CD,"MH",MH) W 1' varName='PRM' varValue='prm' />
 div.style.display="none"
}

function OnLoad()
{
  //Compute()
  if ( GetVl("code1") == "" ) { GetId("code1").focus() }
}

</script>
</head>

<body onLoad='OnLoad()' onMouseDown='ifrHide("MUST")' >

 <div align="center">
  <%@ include file="w4myhd.jsp" %>
  <m:exec expr='D ^W4DOC' />
  <br />
 </div>

 <iframe name="cwindow" id="ifr" class="ifr"></iframe>
 <iframe name="cwindow" id="ifrmsg" class="ifr"></iframe>
 <iframe name="cwindow" id="ifrord" class="ifr"></iframe>
</m:session>
</body>
</html>


















































































































































































