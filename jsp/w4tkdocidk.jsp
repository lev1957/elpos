
<html>
<!-- -------------------- w4tkdocidk.jsp ---------------- -->
<head>
<meta http-equiv="Content-Type" content="text/html; charset=utf-8">
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("W4LKH")' />
</m:if>

<m:exec expr='D INIT^W4TKDOC1' />

<%@ include file="w3dhtml.jsp" %>

<m:exec expr='D SCRIPT^%W1WEBMN' />

<script>

<%@ include file="w1proc.jsp" %>
<%@ include file="w4itcard.jsp" %>
<%@ include file="w4search.jsp" %>

<m:exec expr='D FORMAT^%W1JS,PARSE^%W1JS' />

function SearchText()
{
 BOSearch("","")
}

var oldFirstCell= null 

function ChoiceGroup()
{
 var hrf=self.location.href
 hrf=HrefWithoutPrmS(hrf,"&KVZ")
 hrf=hrf+"&KVZ="+GetVl("kvz")
 self.location.replace(hrf)
}

function FindItem()
{
 if ( oldFirstCell )
 {
  oldFirstCell.style.border=""
  oldFirstCell.style.backgroundColor=""
}

 var txt=GetVl("findItem")
 txt=txt.trim()

 if ( txt == "" ) return
 if ( txt.substr(0,1) == "&" ) txt=txt.substr(1)
 if ( txt.length >8 ) txt=txt.substr(txt.length-8,8)

 //alert("txt="+txt)

 GetId("findItem").value=txt

 var tb=GetId("TblTk")
 if ( !tb ) return

 var i,cd,elqn
 for ( i=1 ; i < tb.rows.length ; i++ )
 {
   firstCell=tb.rows[i].cells[0]
   if ( firstCell )
   {
    cd=tb.rows[i].cells[0].innerText 
    cd=cd.trim()
    //alert("cd="+cd) 
    if ( txt == cd )
    {
      firstCell.style.border="2px brown solid"
      firstCell.style.backgroundColor="yellow"
      oldFirstCell=firstCell
      elqn=GetId("qnreal"+i) 
      elqn.select(); elqn.focus()
      
      var Rect = elqn.getBoundingClientRect();
      var windowHeight = window.innerHeight;
      var windowTop = window.scrollY || window.pageYOffset;
      var windowBottom = windowTop + windowHeight;
      if ( Rect.top > windowBottom || Rect.bottom < windowTop )
      {
       if ( Rect.top < windowBottom-windowTop ) eltop=0;
       else eltop=Rect.top-120

       scrollTo(0,eltop)
      }
      break
    } 
   }
 }
}

function FindItemEnter(e)
{
 if (e===null) return;  
 if (e===undefined) return;
 if (e.keyCode ==13 || e.which == 13 ) FindItem()
}

function Spk()
{
 return '<m:out expr='$G(%ARG("SPK"))' />'
}

function OnKeyCode(e,nom,NOMDOC,el)
{
 if ( typeof NOMDOC == 'undefined' ) NOMDOC="0" 

 var cd=0
 if ( e.keyCode) { cd= e.keyCode }
 if ( e.which ) { cd = e.which }
 //alert("cd="+cd)
 if (!cd) return

 if ( cd == 13 ) cd=9
 if ( cd == 40 ) LineUpDown(nom,1,NOMDOC)

 var code=el.value
 if ( cd == 38 )
 {
  if ( code.indexOf("&") >-1 ) return

  LineUpDown(nom,-1,NOMDOC)
 } 

 if ( cd == 115 )
 {
  var Code=code.replace(/\?/g,"")
  //alert("Code="+Code)
  if ( Code !== "" ) { ShowItemCard(Code,'CR-'+nom); return }
  GetId('code'+nom).value=Code
  return
 }

}

function OnKeyPress(e,nom,NOMDOC)
{
 if ( typeof NOMDOC == 'undefined' ) NOMDOC="0" 

 var cd=0
 if ( e.keyCode) { cd= e.keyCode }
 if ( e.which ) { cd = e.which }
 //alert("cd="+cd)
 if (!cd) return

 if ( cd == 13 ) { LineUpDown(nom,1,NOMDOC) ; Delay(); }
 if ( cd == 40 ) { LineUpDown(nom,1,NOMDOC) ; Delay() ; }
 if ( cd == 38 ) { LineUpDown(nom,-1,NOMDOC) ; Delay() ; }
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

function Code(i)
{
 var cd=GetId("code"+i)
 if (cd == null || cd == undefined )
 {
  return GetHTML("tdcdid"+i)
 }
 return GetVl("code"+i)
}

function ItemName(i)
{
 var el=GetId("name"+i)

 if ( el == null || el == undefined )
 {
  return GetHTML("tdnmid"+i)
 }

 return GetVl("name"+i)
}

function Prc(i)
{
 return GetVl("prc"+i)
}

function QnComp(i)
{
 return GetNumHTML("qncomp"+i)
}

function QnReal(i)
{
 return GetVl("qnreal"+i)
}

function EM(i)
{
 return GetVl("em"+i)
}

function SumComp(i)
{
 return GetNumHTML("sumcomp"+i)
}

function SumReal(i)
{
 return GetNumHTML("sumreal"+i)
}

function SetName(code,newname)
{
  var prm="w4tkdocidk.SetName;"+code+";"+ClWeb(U2L(newname))
  //alert("SetName:prm:"+prm)
  var a=<m:serverExec expr='N PAR,NAME S PRM=$$^W4PRMSRV(PRM) S PAR=$$FUNC^%UCASE($P(PRM,";")),NAME=$P(PRM,";",2) S $P(@$$^W4GL("PAR")@(PAR),"**")=$$INVH^%L1FRM($$CNWEB^%L1FRM(NAME)) W 1' varName='PRM' varValue='prm' />
}

function SetPrice(code,newprice)
{
  var prm="w4doc.SetPrice;"+code+";"+newprice
  //alert("SetPrice:prm:"+prm)
  //var a=<m:serverExec expr='N PAR,NAME S PRM=$$^W4PRMSRV(PRM) S PAR=$$FUNC^%UCASE($P(PRM,";")),PRC=$P(PRM,";",2) S $P(@$$^W4GL("PAR")@(PAR),"**",9)=$J(PRC,2,2) W 1' varName='PRM' varValue='prm' />
  var a=<m:serverExec expr='N PAR,NAME S PRM=$$^W4PRMSRV(PRM) S PAR=$$FUNC^%UCASE($P(PRM,";")),PRC=$P(PRM,";",2) S $P(@$$GLMLPAR^W4MLPRT@(PAR,1),"\",7)=$J(PRC,2,2) W 1' varName='PRM' varValue='prm' />
}

function OnChangePrMam()
{
 var prm="w4doc.OnChangePrm;"
 prm=prm+";"+ClWeb(U2L(GetComment()))
 //alert("prm="+prm)
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D PUTHD^W4TKDOC1(PRM) W 1' varName='PRM' varValue='prm' />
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
  var code=Code(i)
  //alert("code="+code)
  if ( code == "" ) return ;
  if ( !IsCode(code) ) return;

  var NewName=GetVl("name"+i)

  if ( NewName == '' ) return

  prm = "w4tkdocidk.OnChangeName;"+code

  var OldName=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) S A=$$MLNAME^W4MLPRT(PRM) S:A="" A="<PUSTO>" W A' varName='PRM' varValue='prm' />
  if ( OldName == '<PUSTO>' ) OldName =""
  OldName=OldName.replace(/ /g,"")
  if ( OldName !== '' && NewName !==' ' && NewName !=='' && OldName !== NewName )
   {
     var chn=confirm(Txt4Msg("CHANGEOLDNAME2NEW",OldName+";"+InvH(NewName)))
     if ( !chn ) return
   }

  SetName(code,NewName) 
}


function OnChangePrice(i)
{
  return
 
  var code=Code(i)
  //alert("code="+code)
  if ( code == "" ) return ;
  if ( !IsCode(code) ) return;

  var NewPrice=GetVl("prc"+i)

  if ( NewPrice == '' ) return
  if ( isNaN(NewPrice) ) return

  prm = "w4tkdocidk.OnChangePrice;"+code

  var OldPrice=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) S A=$$MHL^W4MLPRT(PRM) S:A="" A="<PUSTO>" W A' varName='PRM' varValue='prm' />
  if ( OldPrice == '<PUSTO>' ) OldPrice =""
  OldPrice=OldPrice.replace(/ /g,"")

  if ( OldPrice !==' ' && OldPrice !== '' && +OldPrice !== +NewPrice )
   {
     var chn=confirm(Txt4Msg("CHANGEOLDPRICE2NEW",OldPrice+";"+Format(NewPrice,2)))
     if ( !chn ) return
   }

  SetPrice(code,NewPrice) 
} 


function TblDoc()
{
 return GetId("TblTk")
}

function SumDoc(i)
{
  if ( typeof i == 'undefined' ) i=0

  //alert("SumDoc: i="+i)
  var Tbl=TblDoc()
  var k,vl,ki
  var qncomp=0,qnreal=0,sumcomp=0,sumreal=0
  for ( k=1 ; 1>0 ; k++ )
  {
    ki=Tbl.rows[k].id
    if ( ki.indexOf("trid") == -1 ) break ;
    ki=ki.substr(4)
    if ( +ki !== +i)
     {
       vl=QnComp(ki)
       if ( isNaN(vl) ) vl=0;
       qncomp=+qncomp+(+vl)
       vl=QnReal(ki)
       if ( isNaN(vl) ) vl=0;
       qnreal=+qnreal+(+vl)

       vl=SumComp(ki)
       if ( isNaN(vl) ) vl=0;
       sumcomp=+sumcomp+(+vl)
       vl=SumReal(ki)
       if ( isNaN(vl) ) vl=0;
       sumreal=+sumreal+(+vl)
     }
  }

  ShowTot(qncomp,qnreal,sumcomp,sumreal)  
}


function ChangeSum(i)
{
  var Tbl=TblDoc()

  if ( i == 0 ) { i=Tbl.rows[1].id ; i = i.substr(4) }
  
  var nmid="name"+i
  var nmvl=ItemName(i) // GetVl(nmid) -- 07/05/23
  //alert("i="+i+" nmvl="+nmvl)
  var prcid="prc"+i
  var prcvl=GetVl(prcid)
  var qncompid="qncomp"+i
  var qnrealid="qnreal"+i
  var sumcompid="sumcomp"+i
  var sumrealid="sumreal"+i


  GetId(prcid).value=ClearNum(GetVl(prcid))
  var qnc=QnComp(i)
  GetId(qncompid).innerHTML=qnc
  var qnr=QnReal(i)
  GetId(qnrealid).value=qnr
  var span,dif
  dif=qnr-qnc
  if ( !isNaN(dif) )
  {
   if ( dif < 0 )
   {
    span='<span style="color:red;font-weight:bold">'
   }
   else { span='<span style="color:green;font-weight:bold">' }

   GetId("qndif"+i).innerHTML=span+dif+"</span>"
  }

  <m:if expr='+$G(%ARG("HOW"))=0' >
  if ( !isNaN(prcvl) ) 
  {
   if (+prcvl !== 0 && nmvl.replace(/ /g,"")=="" ) 
   {
    MsgA("FILLITEMNAME")
   }
  }
  </m:if>

  var prmam=GetPrMam()

  var mam=GetMam()

  var scomp=SumSt(i,"C")
  var sreal=SumSt(i,"R")


  GetId(sumcompid).innerHTML="&nbsp;"+scomp+"&nbsp;"
  GetId(sumrealid).innerHTML="&nbsp;"+sreal+"&nbsp;"

  var prm="w4tkdocidk.ChangeSum;"+i+";"+ClWeb(Code(i))+";"+ClWeb(U2L(ItemName(i)))+";"+Prc(i)+";"+QnComp(i)+";"+QnReal(i)+";"+EM(i)
  //alert("w4tkdocidk.ChangeSum;prm="+prm)
  
  var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D PUT^W4TKDOC1(PRM) W 1' varName='PRM' varValue='prm' />

  SumDoc(0)
}


function ShowTot(sqncomp,sqnreal,ssumcomp,ssumreal)
{

  GetId("totqnc").innerHTML="<b>"+Format(sqncomp,2)+"</b>&nbsp;"
  GetId("totqnr").innerHTML="<b>"+Format(sqnreal,2)+"</b>&nbsp;"
  var dif=sqnreal-sqncomp
  var span
  if ( dif < 0 )
  {
   span='<span style="color:red;font-weight:bold">'
  }
  else { span='<span style="color:green;font-weight:bold">' }

  GetId("totdif").innerHTML=span+Format(dif,2)+"</span>&nbsp;"
  GetId("totsumc").innerHTML="<b>"+Format(ssumcomp,2)+"</b>&nbsp;"
  GetId("totsumr").innerHTML="<b>"+Format(ssumreal,2)+"</b>&nbsp;"

}

function OnChangeSum(el)
{
   if ( el == undefined || el == null ) return
   el.value=Format(el.value,2)
}


function Back()
{
   <m:if expr='$G(%ARG("WIN"))="IFR"' >
    parent.ifrHide("MUST")
    return
   </m:if>

  BackHref("HRFITK")
} 

function ParExist(elid,tid,nom)
{
 if ( typeof tid == "undefined" ) tid=""
 if ( typeof nom == "undefined" ) nom=0

 var item=GetVl(elid)
 if ( item == "" ) return ""

 var i,t,cd,tdid

 if ( tid !== "" ) t=GetId(tid)
 if ( t !== null )
 {
  for ( i = 1; i < t.rows.length ; i++ )
  {
    tdid=t.rows[i].cells[nom].id
    cd=GetNumHTML(tdid)
    if ( cd == item ) return i
  } 
 }

 var mitems=document.getElementsByName("code")
 //alert("mitems.length="+mitems.length+" item="+item )
 if ( mitems == null ) return ""
 var mid 
 for ( i = 0; i < mitems.length ; i++ )
 {
   mid=mitems[i].id
   if (mid == elid ) continue ;
   //alert("mid="+mid)
   if ( GetVl(mid) == item ) return mid
 } 
 return ""
}

function Par2Tbl(elid,elpar)
{
  var np=ParExist(elid,"TblTk")
  if ( np !=="" ) 
  {
    MsgA("ITEMTYPEDINDOC")
    GetId(elid).value=""
    GetId(np).focus()
    return
  }

  ifrHide("MUST")
  var elv=CdSuper(elpar)
  
  GetId(elid).value=elv

  var ind=elid.substr(4)
  var idname="name"+ind
  var idprc="prc"+ind
  var idqnc="qncomp"+ind

  //alert("elpar="+elpar+"  elv="+elv+"  idname="+idname+"  idprc="+idprc)

  var prm="w4tkdocidk.Par2Tbl;"+elv
  var vl=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) N A S A=$$MLNAME^W4MLPRT(PRM) S:A="" A="<PUSTO>" W $$H2U^%L1FRM(A)' varName='PRM' varValue='prm' />
  vl=Trim(vl)
  if ( vl == '<PUSTO>' ) vl =""
  //alert("vl="+vl)
  GetId(idname).value=Txt4Inp(vl)

  var prc=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) N A S A=$$MHL^W4MLPRT(PRM) S:A="" A="<PUSTO>" W A' varName='PRM' varValue='prm' />
  prc=Trim(prc)
  if ( prc == '<PUSTO>' ) prc =""
  GetId(idprc).value=Format(prc,2)

  var prm="w4tkdocidk.Par2Tbl-2;"+elv+";<m:out expr='$G(%ARG("DAT"))' />"
  //alert("prm="+prm)
  var qnc=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM),DAT=$P(PRM,";",2),PRM=$P(PRM,";",1) N A S A=$$^W4GETMLY(PRM,DAT) S:A="" A="<PUSTO>" W A' varName='PRM' varValue='prm' />
  qnc=Trim(qnc)
  GetId(idqnc).innerHTML=qnc

  ChangeSum(ind)

  if ( GetVl(idname) == "" ) { GetId(idname).focus() }
  else { FocSelID("qnreal"+ind) }

  return
}


function Delete(rowid)
{
 var del=confirm(Txt4Msg("AREYOUSURE"))
 if ( !del ) return

 var tb=TblDoc()
 if ( tb == null || tb == undefined) return ;
 var sh=GetId(rowid).rowIndex
 tb.deleteRow(sh)
 var prm="w4tkdocidk.Delete;"+sh
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D DEL^W4TKDOC1(PRM) W 1' varName='PRM' varValue='prm' />
 //var newrowid=tb.rows[1].id
 //ShowTot(0,0) 
 //if ( newrowid.indexOf("trid") < 0 ) { ShowTot(0,0) } 
 //var i=newrowid.substr(4)
 //alert("i="+i)
 SumDoc(0)
}


var tc=0 ;
function Find(idsrch,idto,idprc,gl)
{
 if ( tc == 1) return ;
 //alert("el="+el)

 noIfrHide=0;
 var elv=GetVl(idsrch)

 //alert("elv="+elv+"  code="+IsCode(elv) )

 if ( IsCode(elv) ) { Par2Tbl(idto,elv); return; }

 var fr=document.getElementById("ifr")

 var to="w4find.jsp?JB="+GetJB()+"&FIND="+ClWeb(U2L(elv))+"&ID="+idto+"&GL="+gl+"&INP=1"
 //alert("to="+to) 
 fr.src=to

 fr.style.left="400px"
 fr.style.width="300px"
 fr.style.height="380px"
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

 var cel1=newrow.insertCell(0) 
 cel1.align="center"
 var prm="w4doc.Plus;"+nom+";"+indnew
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$INPCODE^W4TKDOC1(PRM)' varName='PRM' varValue='prm' />
 cel1.innerHTML=a

 var cel2=newrow.insertCell(1) 
 cel2.align="center"
 a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$INPNAME^W4TKDOC1(PRM)' varName='PRM' varValue='prm' />
 cel2.innerHTML=a

 var nomcel=2

 var cel35=newrow.insertCell(nomcel) 
 cel35.align="center"
 a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$INPEM^W4TKDOC1(PRM)' varName='PRM' varValue='prm' />
 cel35.innerHTML=a
 nomcel=nomcel+1

 var cel4=newrow.insertCell(nomcel) 
 cel4.align="center"
 a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$INPPRC^W4TKDOC1(PRM)' varName='PRM' varValue='prm' />
 cel4.innerHTML=a
 nomcel=nomcel+1

 var cel5=newrow.insertCell(nomcel) 
 cel5.id="qncomp"+indnew
 cel5.align="right"
 a="&nbsp;"
 cel5.innerHTML=a
 nomcel=nomcel+1

 var cel6=newrow.insertCell(nomcel) 
 cel6.align="center"
 a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$INPQNR^W4TKDOC1(PRM)' varName='PRM' varValue='prm' />
 cel6.innerHTML=a
 nomcel=nomcel+1

 var cel7=newrow.insertCell(nomcel) 
 cel7.id="qndif"+indnew
 cel7.align="right"
 a="0"
 cel7.innerHTML=a
 nomcel=nomcel+1


 var cel8=newrow.insertCell(nomcel) 
 cel8.id="sumcomp"+indnew
 cel8.align="right"
 cel8.dir="LTR"
 cel8.style.color="black"
 a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$SUMCOMP^W4TKDOC1(PRM)' varName='PRM' varValue='prm' />
 cel8.innerHTML=a
 nomcel=nomcel+1


 var cel9=newrow.insertCell(nomcel) 
 cel9.id="sumreal"+indnew
 cel9.align="right"
 cel9.dir="LTR"
 cel9.style.color="black"
 a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$SUMREAL^W4TKDOC1(PRM)' varName='PRM' varValue='prm' />
 cel9.innerHTML=a
 nomcel=nomcel+1

 GetId("code"+indnew ).focus()
}

function GetComment()
{ 
 return GetVl("cmnt")
}


function Submit(NOM)
{

 var i;
 var prm="w4tkdocidk.Submit;"+NOM+";"+ClrVl("comment")+"~"+GetVl("chkprv")+";"

 //alert("prm="+prm)

 var Number=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$SUBMIT^W4TKDOC1(PRM)' varName='PRM' varValue='prm' />
 //alert("Number="+Number)
 var ans=Number

 if (isNaN(ans.substr(0,1)))
 {
   MsgA(ans);
   return;
 }
 
 Show(Number)
}

function Show(Number)
{ 
 var to="w4tkdocidk.jsp?JB="+GetJB()+"&NUMBER="+Number+"&SHOW=1"
 var cls=GetVl("vwcls")
 if ( +cls == 1 )
 { 
  to=to+"&CLOSED=1"
 } 
 self.location.replace(to)
}

function Print(Number)
{ 
 var to="w4tkdocidk.jsp?JB="+GetJB()+"&NUMBER="+Number+"&SHOW=<m:out expr='+$G(%ARG("SHOW"))' />&PRINT=1"
 
 self.location.replace(to)
}

function Update(Number)
{
 var to="w4tkdocidk.jsp?JB="+GetJB()+"&NUMBER="+Number+"&FIRST=1"
 
 self.location.replace(to)
}

function SumSt(k,prm)
{
 var qn=QnComp(k)
 if ( prm== "R" ) qn=QnReal(k)

 var prc=Prc(k)

 if ( isNaN(qn) ) qn=0
 if ( isNaN(prc) ) prc=0

 var vl=qn*prc
 return Format(vl,2)
}


function BftVl(k,pr)
{
 var vl
 var prmam=GetPrMam()
 var ahmam=GetMam()

 if (prmam)
 {
  vl=SumSt(k)*100/(100+ahmam)
 }
 else { vl=SumSt(k,pr) }

 if ( +vl == 0 ) return ""

 return Format(vl,2) 
}


function AftVl(k,pr)
{
 var vl
 var prmam=GetPrMam()
 var ahmam=GetMam()

 if (!prmam)
 {
  vl=Format(SumSt(k,pr)*(100+ahmam)*.01,2)
 }
 else
 {
  vl=SumSt(k,pr)
 }
 //alert("AftVl:prmam="+prmam+" vl="+vl)

 if (+vl == 0 ) return ""
 return Format(vl,2)
}

function ShowItemCard(code,opt)
{
 
 if ( typeof opt == 'undefined' ) opt='VW'
 
 code=code.replace(/\?/g,"")
 //alert("code="+code)
 var to="w4mlprt.jsp?JB="+GetJB()+"&CODE="+code+"&MODE="+opt+"&FIRST=1"
 CallIfr(to,"ifr",self,10,"94%","94%")
}

function ShowItemHist(par,dat)
{
 if ( par.substr(0,4) == 'code' ) par=GetVl(par)
 //alert("ShowItemHist:par="+par+" dat="+dat)
 var to="w4partn.jsp?JB="+GetJB()+"&PAR="+par+"&ADDAT="+dat+"&FIRST=1&WIN=IFR"
 CallIfr(to,"ifr",self,100,"95%","95%")
}

function OnLoad()
{
 <m:if expr='$G(%ARG("PRINT"))' >
  var divbut=GetId("divbut")
  divbut.style.visibility="hidden"
  self.print()
  setTimeout(function(){ Back() },8000)
  return
 </m:if>

 var cd1=GetId("code1")
 if ( cd1 !== null && cd1 !== undefined )
 {
  if ( GetVl("code1") == "" ) { GetId("code1").focus() }
 }

 <m:if expr='$G(%ARG("PAR"))' >
  var par='<m:out expr='$G(%ARG("PAR"))' />'
  //alert("par="+par)
  self.find(par)
 </m:if>
}

</script>
</head>

<body onLoad='OnLoad()' onMouseUp='ifrHide("MUST")' onKeyPress='OnKeyPress(event,this)' >

 <div align="center">
  <%@ include file="w4myhd.jsp" %>
  <m:exec expr='D ^W4TKDOC1' />
  <br />
 </div>

 <iframe name="cwindow" id="ifr" class="ifr"></iframe>
</m:session>
</body>
</html>


















































































































































































