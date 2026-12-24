<html>
<!-- ----------------- w3hztsf.jsp --------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='D ^%W1ARG' />

<m:exec expr='S EEFROM="W3HZTSF" S W3CSS("NOBODY")="" D ^W3CSS,^W4CSS' /> 
<%@ include file="w3dhtml.jsp" %>
<%@ include file="w4msgastyle.jsp" %>
<script>

<%@ include file="w1proc.jsp" %>
<%@ include file="w4proc.jsp" %>
<%@ include file="w5proc.jsp" %>
<%@ include file="w4pizza.jsp" %>
<%@ include file="w3clrshid.jsp" %>
<%@ include file="w4msgaproc.jsp" %>

<m:exec expr="D PARSE^%W1JS,LEN^%W1JS,READONLY^%W1JS,DISABLE^%W1JS,SETFOCUS^%W1JS" />

var NOK=0;
var CTG=0;

function WW6()
{
 if ( W6() ) return true
 <m:if expr='$G(%ARG("W6"))'>
  return true
 </m:if>

 return false 
}

function GetTblAdd()
{
 return document.getElementById("TblAdd")
}

function RowInd(bgi) // ---- bgi - TMPTF index -> bg - TblAdd index
{
 var t=GetTblAdd()
 var trel=document.getElementById("trai"+bgi)
 //alert("RowInd.trel="+trel)
 if (trel ===null) return -1;
 if (trel ===undefined) return -1;
 var bg=trel.rowIndex
 //alert("RowInd : bgi="+bgi+"  bg="+bg)
 if (bg<1) return -1;
 return bg
}

function BrownWeight()
{
 <m:if expr='$$1024^W4WDSCR'>
  return "bold"
 </m:if>
 return "normal"
}

function SetBrown(I)
{
 //var el=GetId("idad"+I) ;
 var el=GetId("lbnm"+I) ;
 SetBrownEl(el)
}

function SetBrownEl(el)
{
 if (el== undefined || el == null ) return;
 var Color="<m:out expr='$$FGADD^W3CSS' />"
 if ( WW6() ) Color="brown"
 //alert("color="+Color) 
 
 el.style.fontWeight=BrownWeight()
 el.style.color=Color
 //alert("Brown:"+I)
}

function SetBlack(I)
{
 //alert("Black:"+I)
 //var el=GetId("idad"+I) ;
 var el=GetId("lbnm"+I) ;
 SetBlackEl(el)
}

function SetBlackEl(el)
{
 if (el== undefined || el == null ) return;
 var Color="<m:out expr='$$FGADDCHS^W3CSS' />"
 if ( WW6() ) Color="black"
 //alert("Color="+Color)
 el.style.fontWeight="bold"
 el.style.color=Color
}


function Submit(ListIt)
{
  w1procHideIframe(window.top,"w4abcn")
  RestFrameSet()

  var ToOrd="0"
  if ( typeof ListIt == 'undefined' ) ListIt=""
  if ( ListIt == 'O' ) ListIt='',ToOrd='1'
  //alert("ListIt="+ListIt)

  ClearSHID()

  var t=GetTblAdd()
  var ai=false
  var bg=""

  if (t !== null && t !== undefined )
  { var trid,is ;
   for (is=0 ; is<t.rows.length ; is++)
   {
    trid=t.rows[is].id
    if (trid !== null && trid !== undefined )
    {
     //alert("trid="+trid)
     if ( trid.substring(0,4)=="trai" )
     {
       ai=true
       bg=trid.substr(4)
       var elmx=GetId("idai"+bg)
       if ( elmx !== null && elmx !== undefined )
       {
         mx=elmx.abbr
        //alert("ai:is="+is+"  bg="+bg+"  mx="+mx)
        if (!SubmitGroup(bg,mx)) return false;
        //alert("OK")
       } 
     }
    }
   } // -- for
  } // -- if

  if ( !ai )
   { 
     var elmx=GetId("idai"+bg)
     if ( elmx !== null && elmx !== undefined )
     {
      mx=GetId("idai"+bg).abbr
      if (!SubmitGroup("",mx )) return false
     } 
   }

  var cmnt="" ; var qn=1
  var ezh=GetVl("ezh",parent.prt)
  //alert("ezh="+ezh)

  var ezh1=""
  if ( ezh !== "" )
  {
    var prm="w3hztsf.Submit-ezh;"+ezh
    ezh1=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) N A S A=$$INVH^%L1FRM($G(@$$^W4GL("P1CODH")@(PRM))) S:A="" A="<PUSTO>" W A' varName='PRM' varValue='prm' />
    if ( ezh1 == "<PUSTO>" ) ezh1=""
  } 

  if ( !Small() )
  {
    
    cmnt=GetVl("cmntid",parent.prt)
    qn=GetVl("qnid",parent.prt)
  }

  var cd="<m:out expr='$P($G(%ARG("TXT")),"~",2)' />"

  if ( Small() )
  {
   if ( cd !== "" )
   {
     cmnt=GetVl("cmnt"+cd)
     qn=GetVl("qn"+cd)
   }
  }

 if ( ezh1 !== "" && cmnt !=="" ) cmnt=ezh1+";"+cmnt
 if ( ezh1 !== "" && cmnt =="" ) cmnt=ezh1

 var prm=qn+";"+ClWeb(U2L(cmnt))
 //alert("prm1="+prm)

 <m:if expr='+$$LVTXT^W3HZTSF=0' >
 var a=<m:serverExec expr='D SETPARST^W3HZTSF(PRM) W 1' varName='PRM' varValue='prm' />;
 </m:if>

 var txt="<m:out expr='$P($G(%ARG("TXT")),"~",1,2)' />"
 if ( txt == "" )
  txt="<m:out expr='$P($G(%ARG("ITEMSHOW")),"~",1,2)' />"

 prm='w3hztsf.Submit-SetGr;'+txt+'~<m:out expr='$G(%ARG("TF3IND"))' />;<m:out expr='$G(%ARG("SHID"))' />;'+ListIt
 //alert("prm2="+prm)

 a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) N A S A=$$SETGR^W3HZTSF(PRM) S:A="" A="<PUSTO>" W A' varName='PRM' varValue='prm' />;
 if ( a== '<PUSTO>' ) a=" "
 //alert("SetGr.a="+a)
 if (+a== -3) 
 {
  msgaShow("NOVLDADD"); 
  return
 } 

 <m:if expr='+$$LVTXT^W3HZTSF'>
  //alert("w3hztsf.Back1")
  Back()
  //alert("w3hztsf.Back2")
  return
 </m:if>

 <m:if expr='$L($G(%ARG("SHID")))&(+$$^W4SMALL=0)&(+$$^W6=0)' >
  prm="w3hztsf.Submit;"+GetScrollY(parent.parent.ord)
  a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) S ^[$$^W3MAIN]TMPORD(JB,"SCRY")=+PRM W +PRM' varName='PRM' varValue='prm' />;
 </m:if>

 if ( W6() )
 {
  SaveItem(cd)
  var prm="w3hzt5df.Submit;"+ToOrd
  //alert('prm='+prm)
  if ( ToOrd == '1' ) ToKioskOrder()
  else ToKioskMenu()
  return true
 }

 if ( !Small() && !W6() ) 
 {
  parent.prt.ShowGr1("<m:out expr='$G(JB)' />","","0","<m:out expr='$$GET^%W1PRM("NMB")' />","<m:out expr='$$GET^%W1PRM("CDKV")' />")
  <m:if expr='$$DLV^W4DLVCSR!$$W^W6ARG'>
   var to="w4menubt.jsp?JB="+GetJB()+"&W6=<m:out expr='$$^W6ARG' />"
   parent.parent.bot.location.replace(to)
  </m:if>
 }

 if ( Small() ) 
 {
  SaveItem(cd)
  ShowSmallOrd(self)

 }
 return true
}

function Back()
{
  <m:if expr='$$CSRMOUSE^W4PRM'>
   var prm="w3hztsf.Back"
   var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) K @$$^W4MAIN("TMPTF")@(4) W 1' varName='PRM' varValue='prm' />
  </m:if>

  <m:if expr='$G(%ARG("OPWIN"))=1'>
   self.close()
   return
  </m:if>

  <m:if expr='$G(%ARG("OPWIN"))="PZ"'>
   var frset=GetId("w3mnpfrit",parent.parent) 
   if (frset)
   {
     frset.cols="60%,40%"
   }
  </m:if>

  var btn=GetId("DivBtn",parent.parent.prt)
  if ( btn ) btn.style.display=""

  parent.document.body.style.overflow="auto"

  //parent.ifrHide('MUST','ifr')
  var hrf=HrefWithoutFirst(parent)
  parent.location.replace(hrf)
}

function PlusQn(cd)
{
 var qncd="qn"+cd
 var qn=GetVl(qncd)
 var qn1=+qn+1
 GetId(qncd).value=qn1
}

function MinusQn(cd)
{
 var qncd="qn"+cd
 var qn=GetVl(qncd)    
 if ( +qn >1 )
 {
  GetId(qncd).value=+qn-1
 }
}

function SetTmptf(I,vl)
{
 var ur=3 
 <m:if expr='$$LVTXT^W3HZTSF'>
 ur=4
 </m:if>

 var prm=I+";"+vl+";"+ur
 var a=<m:serverExec expr='W $$SETTMPTF^W3HZTSF(PRM)' varName='PRM' varValue='prm' />
 //alert("SetTmptf: prm="+prm+" a="+a)
}

var oldgrhd=null

function SubmitGroup(Bgi,Max)
{
 if ( oldgrhd !== null ) oldgrhd.style.border=""

 var Bg=RowInd(Bgi) 
 if ( Bgi == "" ) Bg=0
 //alert("SubmitGroup: Bgi="+Bgi+" Bg="+Bg+"  Max="+Max+" CTG="+CTG)
 if (Bg<0) return;
 var t=document.getElementById("TblAdd");
 if (t===null) {return;}
 if (t===undefined) {return;}

 var EQA=false
 var BOX=false
 var MIN=false

 if (Max.indexOf("\!")>-1)
  { Max=ParseTxt(Max,"!",1,1); EQA=true }
 if (Max.indexOf("\=")>-1)
  { Max=ParseTxt(Max,"=",1,1); EQA=true }
 if (Max.indexOf("\-")>-1)
  { Max=ParseTxt(Max,"-",1,1); BOX=true }
 if (Max.indexOf("\>")>-1 )
  { Max=ParseTxt(Max,">",1,1) ; MIN=true }
 if (Max.indexOf("\^")>-1 )
  { Max=ParseTxt(Max,"^",1,1) ; MIN=true }

 if (isNaN(Max)) {return true;}

 if (Max == 0) {return true;}

 var SQn=TotQnAdd(Bgi); //----- Compute & Display add items total

 //alert("SubmitGroup 2: SQn="+SQn+"  Max="+Max + " MIN="+MIN )

 if ((+SQn !== +Max && EQA) || (+SQn>+Max && !MIN ) || (SQn < Max && MIN) ) //------------ Display error message if total is wrong
   {
     var msgtx="QUANTGRWRONG"
     var p=Max+";"+SQn
     if ( SQn < Max && MIN )
     {
      msgtx="QUANTGRMIN"
      p=Max
     }
     msgaShow(msgtx,p) ;
     var grhd=GetId("idai"+Bgi)
     //alert("Bg="+Bg+"  Bgi="+Bgi)
     if ( grhd !== null && grhd !== undefined ) 
     {
       grhd.style.border="brown 2px solid" 
       oldgrhd=grhd 
     }
     //alert("Wrong !")
     NOK=1;
     var first= FirstQn(Bg,t)
     if (first===null) {return true;}
     if (first===undefined) {return true;}
     if (Max>0)
     {
      first.select();
      first.focus();
      //alert("SY="+first.scrollY+"  ST="+document.body.scrollTop)
      setTimeout("SetFirstY('"+Bg+"')",300)
      //var to="#B"+Bgi
      //alert(to)
      //self.location=self.location+to
     }
     return false;
   }
  
  return true;
}

function SetFirstY(Bg)
{
  var t=document.getElementById("TblAdd");
  var first= FirstQn(Bg,t)
  if (first===null) {return true;}
  if (first===undefined) {return true;}
  //alert("top="+first.offsetParent.offsetTop+"  bodytop="+document.body.scrollTop)
  scrollBy(0,first.offsetParent.offsetTop-document.body.scrollTop-40)
} 

function FirstQn(Bg,t)
 {
  var i,trid,ind,qnid,cm;
  for (i=+Bg+1; i<t.rows.length ; i++) //
   { 
    trid=t.rows[i].id
    if (trid===null) {return null;} 
    if (trid===undefined) {return null;}
    if (trid.indexOf("trend")>-1) {return null;}
    if (trid.indexOf("trad")==-1) {continue;}
    ind=Parse(trid,"trad",2,2)
    qnid="QNADD"+ind
    //alert ("FirstQn : "+Bg)
    cm=document.getElementById(qnid);
    if (cm === null) {continue ;}
    if (cm === undefined) {continue ;}
    return cm;
   }
 }
 

function selChange(I)
 {
   var sel=document.getElementById("sel"+I)
   if (sel===null) return;
   if (sel===undefined) return;
   //alert("I="+I+"  selind="+sel.selectedIndex)
   SetTmptf(I+sel.selectedIndex,"1!")
 }

function OpenDescr(cd)
{
 var prm='w3hztsf.OpenDescr;'+cd
 var txt=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) S A=$$DESC1^W3HZPRTN(PRM) S:A="" A="<PUSTO>" W $$CLWEB^%L1FRM(A)' varName='PRM' varValue='prm' />
 //alert("txt="+txt)
 if ( txt == '<PUSTO>' ) return
 ddrivetip(CnWeb(txt),'#fafad2',250);
}

function CloseDescr()
{
 hideddrivetip()
}

function qnClickNm(BGA,I,Max,eqa)
{ 
  if ( typeof eqa == "undefined" ) eqa="0"
  var qnel=document.getElementById("QNADD"+I);
  if (qnel === null) return;   
  if (qnel === undefined) return;   
  if (qnel.disabled) return;   
  qnel.value=+qnel.value+1
  OnKeyUp(I,BGA,Max,eqa)
}


function qnMin(I,BGA,Max,eqa)
{ 
  if ( typeof eqa == "undefined" ) eqa="0"
  var qnel=document.getElementById("QNADD"+I);
  if (qnel === null) return;   
  if (qnel === undefined) return;   
  if (isNaN(qnel.value)) return;
  if (qnel.value<1) return;
  if (qnel.disabled) return;
  qnel.value=+qnel.value-1
  OnKeyUp(I,BGA,Max,eqa)
}

function OnKeyUp(I,BGA,Max,eqa)
{ 
  if ( typeof eqa == "undefined" ) eqa="0"
  //alert("OnKeyUp: I="+I+" BGA="+BGA+"  Max="+Max+" eqa="+eqa)
  var qnel=document.getElementById("QNADD"+I);
  if (qnel === null) return;   
  if (qnel === undefined) return;   

  var chb=document.getElementById("chad"+(+I+1))
  var sel=document.getElementById("sel"+(+I+1))

  if (+qnel.value ===0) 
  {
    if (chb !== null && chb !== undefined)
    {
      chb.checked=true //false;
      chb.disabled=true; 
    }

    if (sel !== null && sel !== undefined)
    {
      sel.disabled=true; 
    }
  }
  else
  {
    if (chb !== null && chb !== undefined)
    {
      chb.checked=false;
      chb.disabled=false; 
    }

    if (sel !== null && sel !== undefined)
    {
      sel.disabled=false; 
    }
  }

  SetTot(BGA)

  if ( TooMuch(qnel,BGA,Max,eqa) ) {SetBrown(I)}

  //alert("OnKeyUp: qnel.value="+qnel.value )

  <m:if expr='+$$^W6ARG'>
  if ( +qnel.value == 0 ) { SetBrown(I) }
  else { SetBlack(I) }
  </m:if>

  <m:if expr='+$$^W6ARG=0'>
  var nmel=GetId("idad"+I)
  if ( nmel ) {
   if ( +qnel.value == 0 ) { nmel.style.color="black" }
   else { nmel.style.color="brown"  }
  }
  </m:if>

  SetTmptf(I,qnel.value)
}

function TooMuch(qnel,BGA,Max,eqa)
{
  //alert("w3hztsf.TooMuch.Max0="+Max)
  if ( typeof Max == 'undefined' ) Max=0
  Max=Max+""
  var MIN=false
  if ( Max.indexOf("\>") > -1 || Max.indexOf("\^") >-1 ) MIN=true

  var sum=TotQnAdd(BGA)

  Max=parseInt(Max)

  //alert("TooMuch: qn="+qnel.value+"  sum="+sum+"  Max="+Max+ " eqa="+eqa )

  if (sum>+Max && +Max>0 && ( +eqa !== 2 ) && !MIN )
   {
     msgaShow("QNTOOMUCH",Max);
     qnel.value=+qnel.value+Max-sum
     
     //alert("vl="+qnel.value)
     SetTot(BGA)
     qnel.select();
     qnel.focus();
     return true;
   } 

}


function radClickNm(BGAI,I,Max,eqa)
{
 if ( typeof eqa == "undefined" ) eqa="0"
 if (typeof chbox =='undefined') chbox=0;
 var qnid=document.getElementById("QNADD"+I)
 if (qnid===null) return;
 if (qnid===undefined) return;
 //qnid.click()
 radClick(BGAI,I,Max,eqa)
} 
 
function radClick(BGAI,I,Max,eqa)
 {
  Max=Max+""
  //alert("radClick.Max0="+Max)
  if ( typeof eqa == "undefined" ) eqa="0"
  var rad=false
  if (Max=="!") { Max == 1; rad=true} // was 0

  var MIN=false
  if ( Max.indexOf("\>") > -1 || Max.indexOf("\^") >-1 ) MIN=true

  Max=parseInt(Max)
  if (isNaN(Max)) { Max=1 } // was 0
  //alert("WW6="+WW6())
  if ( Small() || WW6() )
  {
   var nm="QNADD"+BGAI
   ClickSmallChk("QNADD"+I,"lb"+I,"lbnm"+I,nm,rad)
  }

  var BGA=RowInd(BGAI)
  //alert("radClick. BGAI="+BGAI+"  BGA="+BGA+"  I="+I)  
  //if (+BGA<0) return;

  var t=document.getElementById("TblAdd");
  var qnel=document.getElementById("QNADD"+I);
  if (qnel===null) return
  if (qnel===undefined) return
 
  var sum=TotQnAdd(BGAI)

  //alert("radClick.sum="+sum+"  Max="+Max )

  if ( +Max>0 && qnel.checked && +sum > +Max && !MIN && ( +eqa == 0 || +eqa== 1 ) )
  { 
    msgaShow("QNTOOMUCH",Max);
    qnel.checked=false
    SetBrown(I)
    SetTot(BGAI)

    if ( Small() || WW6() )
    {
     var nm="QNADD"+BGAI
     ClickSmallChk("QNADD"+I,"lb"+I,"lbnm"+I,nm,rad)
    }
    return
  }

  var prm="w3hztsf.radClick;"+I
  var qn=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W +$$QN^W3HZTSF(PRM)' varName='PRM' varValue='prm' />
 
  if (+qn == 0 )
   {
    qnel.checked=true
    SetTmptf(I,1);
    SetBlack(I)
    var prm="w3hztsf.radClick;"+I
    //alert("prm="+prm)

    <m:if expr='+$$LVTXT^W3HZTSF=0'>
     var tsft=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) N A S A=$$CDI^W3HZTSF(PRM) S:A=""!(+$$ADDS^W3HZTSF(A)=0) A="<PUSTO>" W A' varName='PRM' varValue='prm' />
     //alert("tsft="+tsft)
     if ( tsft !== "<PUSTO>" )
     {
      ShowTsf(tsft,I)
     }
    </m:if> 
   }

  else 
   {
    SetTmptf(I,0);
    SetBrown(I)
    qnel.checked=false
    var nm="QNADD"+BGAI
    ClickSmallChk("QNADD"+I,"lb"+I,"lbnm"+I,nm,rad)
    var divtsf=GetId("tsf"+I)
    if (divtsf) divtsf.style.display="none"
   }

  //alert("I="+I)
  if (qnel.type=="radio" ) { ClearRadioColor(BGA) }

  SetTot(BGAI)
  CheckSel(qnel,I)
 }


function CheckSel(qnel,I)
{
  //alert("CheckSel.I="+I)
  var sel=document.getElementById("sel"+(I));
  if (sel !==undefined && sel !== null)
  {
    if (qnel.checked) {
      sel.disabled=false
    } 

    else {sel.selectedIndex=0 ; sel.disabled=true}
  }
}

function ShowTsf(tsft,I)
{
  var prm="w3hztsf.ShowTsf;"+tsft
  var to="w3hztsf.jsp?JB="+GetJB()+"&TXT=1~"+tsft+"&TF3IND="+I+"&SHID=<m:out expr='$G(%ARG("SHID"))' />&FIRST=1"

  var pizza=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$PIZZA^W3HZTSF(PRM)' varName='PRM' varValue='prm' />
  if ( pizza == "1" )
  {
   var frset=GetId("w3mnpfrit",parent) 
   if (frset)
   {
     frset.cols="99%,1%"
   }
   to=to+"&OPWIN=PZ"
  }

  var btn=GetId("DivBtn",parent.prt)
  if ( btn ) btn.style.display="none"

  SaveScrollY(self,"TSF3")

  document.body.style.overflow="hidden"
  CallIfr(to,"ifr",self,10,"96%","96%","2%","2%")
}


function SetTot(BGI)
 {
  //alert("w3hztsf.SetTot")
  BG=RowInd(BGI)
  console.log("SetTot: BGI="+BGI+"  BG="+BG)
  //if (BG<0) return;
  var tot=document.getElementById("totgrid"+BGI);
  console.log("tot="+tot)
  if (tot===null) return;
  if (tot===undefined) return;
  tot.value=TotQnAdd(BGI);
 }

function SetTotPz(BGI)
 {
  //alert("w3hztsf.SetTot")
  BG=RowInd(BGI)
  //alert ("SetTotPz: BGI="+BGI+"  BG="+BG)
  if (BG<0) return;
  var tot=document.getElementById("totgrid"+BGI);
  if (tot===null) return;
  if (tot===undefined) return;
  tot.value=TotQnAddPz(BGI);
 }

function ClearRadioColor(BG)
 {
  var t=GetTblAdd()
  if (t===null) {return;}
  if (t===undefined) {return;}
  for (var i=+BG+1; i<t.rows.length ; i++ )
   {
     trid=t.rows[i].id
     if (trid===null) {break;} 
     if (trid===undefined) {break;}
     if (trid.indexOf("trend")>-1) {break;}
     if (trid.indexOf("trad")==-1) {continue;}
     
     var ind=Parse(trid,"trad",2,2)
     qnid="QNADD"+ind

     cm=document.getElementById(qnid); 
     if (cm===null) {continue;}
     if (cm===undefined) {continue;}
     
     cmv=cm.value;
     if (cm.type==="radio" )
        {if (cm.checked) {SetBlack(ind);}
         else {SetBrown(ind) ;}
        }
   }
 }

function TotQnAdd(BG)
 {
  //var prm="w3hztsf.TotQnAdd;"+BG
  //var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W +$$TOTGR^W3HZTSF(PRM)' varName='PRM' varValue='prm' />
  //alert("TotQnAdd: BG="+BG+" TOT="+a) 
  //return a
  

  var t=document.getElementById("TblAdd");
  
  //alert("TQ1: BG="+BG)
  if (t===null) {return;}
  if (t===undefined) {return;}
  var SQn=0;
  var cm,cmv,qnid;
  var nmc,nm1,trid ;

  //var nm=document.getElementById("QNADD"+(+BG+1));
  //if (nm===null) {return 0 ; }

  var bg=RowInd(BG)
  //alert("TQ2: bg="+bg+" t.rows.length="+t.rows.length)
  //nm1=nm.name ;
  for (var i=+bg+1; i<t.rows.length ; i++ )
   {
     trid=t.rows[i].id
     //alert("TQ3:trid="+trid) 
     if (trid===null) {break;} 
     if (trid===undefined) {break;}
     if (trid.indexOf("trend")>-1) {break;}
     if (trid.indexOf("trad")==-1) {continue;}
     var ind=Parse(trid,"trad",2,2)
     qnid="QNADD"+ind
     //alert("TotQnAdd: i="+i+"  trid="+trid+" qnid="+qnid) 

     cm=document.getElementById(qnid); 
     if (cm===null) {continue;}
     if (cm===undefined) {continue;}
     
     cmv=cm.value;
     if (cm.type==="radio" || cm.type==="checkbox" )
        {if (cm.checked) {cmv=1;}
         else {cmv=0;}
        }

     cmv=+cmv
     if (isNaN(cmv)) {cmv=0;}
     //alert("TotQnAdd: cmv="+cmv)
     SQn=+SQn+cmv;
   }
   //alert("TotQnAdd: BG="+BG+" bg="+bg+" SQn="+SQn )
   return SQn;
 }


function TotQnAddPz(BG)
 {
  var prm="w3hztsf.TotQnAdd;"+BG
  var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W +$$TOTGR^W3HZTSF(PRM)' varName='PRM' varValue='prm' />
  //alert("TotQnAdd: BG="+BG+" TOT="+a) 
  return a
 }

function QntClick(El,I,BGA,Max,eqa)
{
  if ( typeof eqa == "undefined" ) eqa="0"
  var nm=El.name;
  var id=El.id;

  var grnmb=Parse(nm,"QNADD",2,2);
  //alert("QntClick: name="+nm+"  id="+id+"  grnmb="+grnmb)

  if (El.value==="")
   { El.value=1;
     OnKeyUp(I,BGA,Max,eqa)
     El.select();
   }
  else
    {El.select();}
}

function Back2Menu()
{
 var prm="w3hztsf.Back2Menu"
 var a=<m:serverExec expr='S @$$^W4MAIN("VRM")@("CUR","QN")=0 W 1' varName='PRM' varValue='prm' />
 Back2Items()
}

var int=null

function OnLoad()
{
 <m:if expr='$$CSRMOUSE^W4PRM&(+$$LVTXT^W3HZTSF=0)'>
 SetScrollY("TSF3")
 </m:if>

 var i,j,tdid,inm,qnel
 
 var frbot=parent.parent.bot

 if ( frbot !== null && frbot !== undefined )
 {
  var termid=frbot.document.getElementById("termid")
  //alert("termid="+termid) 
  if ( termid !== null && termid !== undefined )
  { 
   termid.style.visibility="hidden"
  }

  var misc=frbot.document.getElementById("misc")
  //alert("misc="+misc) 
  if ( misc !== null && misc !== undefined )
  { 
   misc.style.visibility="hidden"
  }

  var cncid=frbot.document.getElementById("cncid")
  //alert("cncid="+cncid) 
  if ( cncid !== null && cncid !== undefined )
  { 
   cncid.style.visibility="hidden"
  }

  var cncex=frbot.document.getElementById("cncex")
  //alert("cncex="+cncex) 
  if ( cncex !== null && cncex !== undefined )
  { 
   cncex.style.visibility="hidden"
  }

 }

 var t=GetTblAdd()
 if ( t== null || t == undefined ) return ;

 for (i=1 ;i < t.rows.length ; i++ )
  {
    for ( j=0 ; j< t.rows[i].cells.length ; j++ )
     {
       tdid=t.rows[i].cells[j].id
       if (tdid.indexOf("idad")>-1)
         {
           inm=tdid.substr(4)
           qnel=GetId("QNADD"+inm)
           if (qnel !== null && qnel !== undefined) 
           {
             if (qnel.type=="radio" || qnel.type=="checkbox")
              {
               if (qnel.checked)
                { SetBlack(inm)}
               else { SetBrown(inm) }
               continue
              }
              if (qnel.value >0 ) { SetBlack(inm) }
              else { SetBrown(inm) }
           }
         }
     }
  }

}

function OnBodyClick()
{
 if (int !== null && int !== undefined)
  {
    clearInterval(int)
  }
}

</script>
</head>

<body class="bodytsfbg noselect"
 onLoad="OnLoad()" onClick="OnBodyClick()" >
<%@ include file="w1toltip.jsp" %>

<m:if expr='$D(TXT)' >
  <m:exec expr='D ^W3HZTSF(TXT)' />
</m:if>

<%@ include file="w4msgadiv.jsp" %>

<iframe name="cwindow" id="ifr" class="ifr"></iframe>

</m:session>

</body>
</html>





































































































































































































































