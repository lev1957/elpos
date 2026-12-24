<html>
<!-- -------------------- w3ordvw.jsp ------------ -->
<head>

<meta http-equiv="Content-Type" content="text/html; charset=utf-8">
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<title>Show Order</title>

<m:exec expr="D ^%W1ARG" />

<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("W3ORD")' />
</m:if>

<m:exec expr='D ^W3CSS D:$G(%ARG("MSD")) PUT^%W1PRM("MSD",%ARG("MSD")) D:$$OUTCA^W3PRM INIT^W3PAY' />

<style>
table {
  color:<m:out expr='$$FRHDFLD^W3CSS($$COLOR^W3CSS)' />
 }
</style>

<%@ include file="w3dhtml.jsp" %>
<script>

<%@ include file="w1proc.jsp" %>

<m:exec expr='D PARSE^%W1JS' />

function getMimeType()
 {
  var mimeType = "application/x-mplayer2"; //default
  var agt=navigator.userAgent.toLowerCase();
  if (navigator.mimeTypes && agt.indexOf("windows")==-1)
   //non-IE, no-Windows
   {
    var plugin=navigator.mimeTypes["audio/x-mpegurl"].enabledPlugin;
    if (plugin) mimeType="audio/x-mpegurl" //Mac/Safari & Linux/FFox
   }//end no-Windows
   return mimeType
 }//end function getMimeType
 
function setEmbed(ID, dir)
 {
   var vers=navigator.userAgent
   //if (vers.indexOf("Firefox/3.")>-1) return
   var element = document.getElementById(ID);
   if (element === null || element === undefined) return ;
   //Write the following three lines in one:
   var ht='<embed src="'+dir+ID+'.m3u" autostart="1" loop="1" width=200 heght=80  type="'+getMimeType()+'" />';
   //alert(ht)
   element.innerHTML = ht
   //element.style.visibility="hidden"
   element.style.zIndex=-10
   element.style.position="absolute"
   element.style.top=-200
 }// end function setEmbed  

function GetCibComp()
{ 
 return GetId("cibcompany");
}

function GetCibCard()
{ 
 return GetId("cibcard");
}

function ClearCib()
{
 var cibcomp=GetCibComp()
 if (cibcomp !== null && cibcomp !== undefined) { cibcomp.value=""; }
 var cibcard=GetCibCard()
 if (cibcard !== null && cibcard !== undefined) { cibcard.value=""; }
} 

function CibHidden()
 {
  var divcib=document.getElementById("divcib");
  if (divcib==null || divcib==undefined) return;
  ClearCib();
  divcib.style.visibility="hidden";
 }

function CibVis()
{
 var divcib=document.getElementById("divcib");
 divcib.style.visibility="visible";
}

function GetTnbComp()
{ 
 return ""
 return GetId("tnbcompany");
}

function GetTnbCard()
{ 
 return GetId("tnbcard");
}

function ClearTnb()
{
 var tnbcomp=GetTnbComp()
 if (tnbcomp !== null && tnbcomp !== undefined) { tnbcomp.value=""; }
 var tnbcard=GetTnbCard()
 if (tnbcard !== null && tnbcard !== undefined) { tnbcard.value=""; }
} 

function TnbHidden()
 {
  var divtnb=document.getElementById("divtnb");
  if (divtnb==null || divtnb==undefined) return;
  ClearTnb();
  divtnb.style.visibility="hidden";
 }

function TnbVis()
{
 var divtnb=document.getElementById("divtnb");
 divtnb.style.visibility="visible";
}

<%@ include file="w3crcard1.jsp" %>

function CredHidden()
 {
  var divca=document.getElementById("divca");
  if (divca==null || divca==undefined) return;
  ClearCred();
  divca.style.visibility="hidden";
 }

function CredVis()
{
 var divca=document.getElementById("divca");
 divca.style.visibility="visible";
}

function GetSugT(id)
{
 if (id=="cash") return 1;
 if (id=="check") return 2;
 if (id=="crcard") return 3;
 if (id=="credit") return 4;
 if (id=="cibus") return 5;
 if (id=="couponphone") return 6;
 if (id=="tenbis") return 7;
 if (id=="picul") return 9;
 return 0;
}

function Pay(ord,code)
{
 if ( typeof ord == 'undefined' ) return
 if ( typeof code == 'undefined' ) code=""

 var divca=GetId("divca")
 var divtnb=GetId("divtnb")
 var divcib=GetId("divcib")

 if ( divca !== null && divca !== undefined ) divca.style.visibility="hidden"
 if ( divtnb !== null && divtnb !== undefined ) divtnb.style.visibility="hidden"
 if ( divcib !== null && divcib !== undefined ) divcib.style.visibility="hidden"

 var to="w3pay.jsp?JB="+GetJB()+"&ORD="+ord+"&CODE="+code+"&FIRST=1"

 <m:if expr='+$$OUTCA^W3PRM=0'>
  CallIfr(to,"ifr",self,10,"90%","96%","5%","2%","0")
  return
 </m:if>

 <m:if expr='+$$OUTCA^W3PRM'>
  //alert("msgtxt="+msgtxt)
  var IH=InnerHeight(self)
  var IW=InnerWidth(self)
  var left=.05*IW
  var top=.02*IH
  var wd=.9*IW
  var hg=.96*IH
  paywin=dhtmlwindow.open('Pay', 'iframe', to,'Pay','width='+wd+',height='+hg+',left='+left+',top='+top+',resize=0,scrolling=0','recal');
  paywin.onclose=function() { OpenPay(ord,code) }
  return
 </m:if>
}

function OpenPay(ord,code)
{
  setTimeout('Pay(\"'+ord+'\",\"'+code+'\")',1000)
}

function SubmPay(ID)
{
 if ( typeof ID == 'undefined' ) { ID='' }

 var pay=document.getElementsByName("payment");
 var picul=document.getElementById("picul");
 var cmnt=document.getElementById("CMHD");
 if (pay===null) return;
 if (pay===undefined) return;

 CibHidden();
 CredHidden();
 TnbHidden();

 var i,a;

 for (var i=0; i<pay.length; i++)
 {
   if (pay[i].checked)
   { 
     //alert("id="+pay[i].id)

     parm=GetSugT(pay[i].id)+"~"+cmnt.value
     //alert("parm="+parm)
     a=<m:serverExec expr="D SETPAYM^W3ORDVW(PARM) W 1" varName="PARM" varValue="parm" />

     <m:if expr='$$TRANZILA^W3PRM!$$GET^%W1PRM("REST")'>
      if (pay[i].id.indexOf("crcard") > -1)
       {
        Tranzila()
        return;
       } 
     </m:if>

     <m:if expr='$$OUTCA^W3PRM'>
      if (pay[i].id.indexOf("crcard") > -1)
       {
        OutCA()
        return;
       } 
     </m:if>

     var cmca=document.getElementById("paymcomment");

     if (cmca !== null && cmca !== undefined)
     {
      cmca.innerHTML="&nbsp;"
      if (pay[i].id.indexOf("crcard") > -1)
       {
        <m:if expr='+$$^W4DLVCSR=0&(+$$DLVWEB^W4DLVCSR=0)' >
         <m:if expr='$$NOCRCARD^W3PRM=2' >
          cmca.innerHTML="<m:out expr='$$^%W1DICT("WECONNECT2")' />";
          cmca.style.backgroundColor="red"
          cmca.style.color="white"
          return
         </m:if>

         cmca.innerHTML="<m:out expr='$$^%W1DICT("WECONNECT")' />";
         cmca.style.backgroundColor="fafad2"
         cmca.style.color="red"
        </m:if>

        CredVis() 
        var card=GetCredCard()
        card.focus()
       } 
      else if (pay[i].id.indexOf("cib")>-1)
       {
        CibVis();
        var comp=GetCibComp();
        comp.focus();
       } 
      else if (pay[i].id.indexOf("ten")>-1)
       {
        TnbVis();
        var card=GetTnbCard();
        card.focus();
       } 
      else
       {
        cmca.innerHTML="&nbsp;"
        //cmca.style.backgroundColor="fafad2"
       } 
     }
   }
 }
}

function Edit(ord)
{
   var hrf=self.location.href
   var addr=ParseTxt(hrf,"/jsp/",1,1)+"/jsp/"
   addr=addr+"w3orddet.jsp?JB="+ord
   addr=addr+"&EDIT="+ord+"&FIRST=1" 
   //alert("addr="+addr)

   OpenWindow(addr)
   return
}

function BeforePrint()
{
  //alert("BeforePrint")
}

function Print()
{
 //alert("Print()")
 var pr=document.getElementsByName("print")
 if (pr !==null && pr !== undefined)
 {
  var i
  for ( i=0 ; i<pr.length ; i++ )
  {
    pr[i].style.visibility="hidden"
  }
 }
 var mkr=document.getElementById("makor") 
 if (mkr !==null && mkr !== undefined)
 {
  mkr.innerHTML="&nbsp;"
 }

 var bc=document.getElementById("backid") 
 if (bc !==null && bc !== undefined)
  {bc.style.visibility="hidden"}
 //alert(3)
 var submpay=document.getElementById("submpay")
 if (submpay !== null && submpay !== undefined)
 { submpay.style.visibility="hidden" }
 //alert(4)
 var upd=document.getElementById("updid") 
 if (upd !==null && upd !== undefined)
  {upd.style.visibility="hidden"}
 //alert(5)
 var cp=document.getElementById("cpid") 
 if (cp !==null && cp !== undefined)
  {cp.style.visibility="hidden"}
 //alert(6)
 var sbm=document.getElementById("submid") 
 if (sbm !==null && sbm !== undefined)
  {sbm.style.visibility="hidden"}

 //alert("PRINT")
 self.print()
 //alert(7)
 if (bc !==null && bc !== undefined)
  {setTimeout(function(){bc.style.visibility="visible"},5000)}
 //alert(8)
}


function SetHr()
{ var a1="0";
  var cm=document.getElementById("CMHD");
  var cmv=U2L(cm.value) 
  var a=<m:serverExec expr='S $P(@$$^W3TMPORD@(JB),"~",34)=$S($$^%W1DIR="RTL":$$INVH^%L1FRM(CM),1:CM) W 1' varName='CM' varValue='cmv' />
}

function Picul(ord)
{
 var prm="w3ordvw.Picul;"+ord
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$PICUL^W3HZMST(PRM)' varName='PRM' varValue='prm' />
 //alert("Picul.ord="+ord+"  a="+a)
 a=Trim(a)
 if ( isNaN(a) ) return false
 if ( +a > 0 ) return true
 return false
}

function SaveOrd(jb,TbId,Code)
{ 
  var a1="0";
  //alert("w3ordvw.SaveOrd.jb="+jb+"  TbId="+TbId+"  Code="+Code)
  var tb=document.getElementById(TbId);
  if (tb===null) {return;}
  if (tb===undefined) {return;}

  var hd=GetId("orderhd")

  var pay=document.getElementsByName("payment")
  if (pay===null) return;
  if (pay===undefined) return;

  var ok=0
  if ( Picul(jb) ) ok=1

  //alert("jb="+jb+" okafterpicul="+ok )
  <m:if expr='+$$GET^%W1PRM("HZMH")=0&(+$$^W3PRCOFR(JB)=0)' >
  //alert("paylength="+pay.length) 

  if ( !Picul(jb) ) 
  {
   for (var i=0; i<pay.length; i++)
   {
    if (pay[i].checked )
    {
     if (pay[i].id.indexOf("crcard")>-1)
     {
      <m:if expr='+$$NOCRCARD^W3PRM=0' >
      <%@ include file="w3crcard2.jsp" %>
      </m:if> // -- NOCRCARD
     } // -- end crcard

     if (pay[i].id.indexOf("cib")>-1)
     {
      CibVis()
      var cibcomp=GetCibComp()

      if (GetLen(cibcomp.value)>0)
       {
       
        if (isNaN(cibcomp.value))
        { 
          MsgA("WRONGCOMPANYNUMBER");
          cibcomp.select();cibcomp.focus()
          return
        }   
       }
     
      var cibcard=GetCibCard()
      if (cibcard.value.length<4) { MsgA("TYPECARDNUMBER");cibcard.focus() ; return; }
      if (isNaN(cibcard.value)) { MsgA("WRONGCARDNUMBER");cibcard.focus() ; return; }
      var prm=jb+";"+cibcard.value
      var encr=<m:serverExec expr='W $$^W3ENCR(PRM)' varName='PRM' varValue='prm' />
      var prm=cibcomp.value+";"+encr
      var a=<m:serverExec expr="D SETCIBUS^W3ORDVW(PRM) W 1" varName="PRM" varValue="prm" />
     }  // -- end cib

     if (pay[i].id.indexOf("ten")>-1)
     {
      TnbVis()
      var tnbcomp=GetTnbComp()
      if (GetLen(tnbcomp)>0)
       {if (isNaN(tnbcomp.value)) { MsgA("WRONGCOMPANYNUMBER");tnbcomp.select();tnbcomp.focus() ; return; }}
      var tnbcard=GetTnbCard()
      if (tnbcard.value.length<3) { MsgA("TYPECARDNUMBER");tnbcard.focus() ; return; }
      if (isNaN(tnbcard.value)) { MsgA("WRONGCARDNUMBER");tnbcard.focus() ; return; }
      var prm=jb+";"+tnbcard.value
      var encr=<m:serverExec expr='W $$^W3ENCR(PRM)' varName='PRM' varValue='prm' />
      var prm=tnbcomp.value+";"+encr
      var a=<m:serverExec expr="D SETTENBIS^W3ORDVW(PRM) W 1" varName="PRM" varValue="prm" />
     } // -- end tenb
     ok=1;
    } // -- end pay.checked
   }  // -- end for i
  }  // end if !Picul

  if (ok===0) {MsgA("CHOICEPAYMENT");return;}
  </m:if> 

  //alert("SaveComments")
  SaveComments(jb,TbId);
  var i;
  var btn1=document.getElementsByName('update');
  var btn2=document.getElementsByName('subm');
  var btnsp=document.getElementById('submpay');

 <m:if expr='$$ONLINE^W4DLVCSR'> 
  for ( i=0 ; i<btn1.length ; i++)
  {
   if (btn1[i] !== null && btn1[i] !== undefined)
    { btn1[i].style.visibility="hidden"; }
   }

  for ( i=0 ; i<btn2.length ; i++)
  {
   if (btn2[i] !== null && btn2[i] !== undefined)
    { btn2[i].style.visibility="hidden"; }
   }

  if (btnsp !== null && btnsp !== undefined)
   { btnsp.style.visibility="hidden"; }
 </m:if>
 
  var cmnt;
  for (i=1 ; i<tb.rows.length ; i++ )
   { cmtd=document.getElementById('cmtd'+i);
     cmtv=document.getElementById('CM'+i);
     if (cmtd !== null && cmtd !== undefined && cmtv !== null && cmtv !== undefined)
       { cmtd.innerHTML="&nbsp;"+cmtv.value;
       }
   } 

  for (i=0 ; i<tb.rows[0].cells.length ; i++ ) // change header color for print
   { tb.rows[0].cells[i].style.backgroundColor="fafad2";
     tb.rows[0].cells[i].style.color="000088";
   }
  
  var tbh=document.getElementById("TblHeadVw");
  tbh.style.backgroundColor="fafad2";
  tbh.style.color="000088";

  var pay=document.getElementsByName("payment")
  var tdid;
  var ich=-1
  for (var i=0; i<pay.length; i++)
   {
    if (pay[i].checked) ich=i;
   }
  for (var i=pay.length-1; i>-1; i--)
    {
     //alert(i)
     if (i !==ich)
      {payid=pay[i].id;
       //alert("payid="+payid)
       payid=payid+"id"
       var tdid=document.getElementById(payid)
       if (tdid !==null && tdid !== undefined)
        {tdid.innerHTML="&nbsp;"} 
      }
    }    

  var piculid=document.getElementById("piculid")
  if ( piculid !== undefined && piculid !== null )
  {
   piculid.innerHTML="&nbsp;"
  }
 
  hd.innerHTML="<m:out expr='$$^%W1DICT("ORDER")' />" + " "+jb
  
  <m:if expr='$$ONLINE^W4DLVCSR' >
   var prm="w3ordvw.SaveOrd;"+jb
   var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D TERM^W3ORDVW W 1' varName='PRM' varValue='prm' />
   var prn=confirm(Txt4Msg("PRINTORD",""));
   if (prn === true )
   {
    window.print();
   }
  </m:if>

  <m:if expr='$$CHOICEREST^W3ORDVW&(+$$CCWEBR^W4PRM=0)' >
   //alert("choicerest")
   var to="w3choicerest.jsp?JB="+GetJB()+"&CODE="+Code+"&FIRST=1"
   CallIfr(to,"ifrmsg",self,10,"40%","70%","30%","15%")
   return 
  </m:if>

  self.location.replace("w3msgterm.jsp?JB=<m:out expr='$G(%ARG("JB"))' />&CODE="+Code+"&FULLWIN=1");
}


function Back2Ord(JB,TbId)
{
 if ( typeof JB == 'undefined' ) JB=GetJB()
 if ( isNaN(JB) ) JB=GetJB()
 if (JB=="") JB=GetJB()
 if (+JB==0) JB=GetJB()

 var a1="",a=0;
 var to="w3menu.jsp?JB="+JB+"&MSD=<m:out expr='$$GET^%W1PRM("MSD")' />&CODE=<m:out expr='$$GET^%W1PRM("CODE")' />&PR800=<m:out expr='+$$GET^%W1PRM("PR800")' />"
 //alert("Back2Ord: to="+to)
 var hrf=self.location.href
 var mainpage=MainPage()
 if ( hrf.indexOf(mainpage) > -1 )
  {
   to="https://"+mainpage+to
  }
 SaveComments(JB,TbId);
 window.location.replace(to);
 //parent.bot.Set(parent.ord.Sum());
}


function Copy(ordfrom)
{
 var prm="w3prdvw.Copy;"+ordfrom
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$COPY^W3ORDVW(PRM)' varName='PRM' varValue='prm' />
 BackHref("HREFLS",parent)
}

function Copy2Ord(JB,TbId)
{
 var a1="",a=0;
 //alert("JB="+JB)
 parent.location.replace("w3menu.jsp?JB=<m:out expr='$G(JB)' />&MSD=<m:out expr='$$GET^%W1PRM("MSD")' />&PR800=<m:out expr='+$$GET^%W1PRM("PR800")' />&CODE=<m:out expr='$$GET^%W1PRM("CODE")' />&BACK=2")
}

function Pizuim(ord)
{
  var to="w3pizuim.jsp?JB="+GetJB()+"&ORD="+ord
  CallIfr(to,"ifr",self,10,"80%","80%","10%","10%")
}

function Back2OrdList(jb,Code,pc)
{
 <m:if expr='$G(%ARG("WIN"))="IFR"' >
  parent.ifrHide("MUST")
  return
 </m:if>

 //alert("w3ordvw.Back2OrdList.pc="+pc) 
 if (pc === '2') // copy
 {
  var to="w3ordls.jsp?JB="+jb+"&CODE="+Code+"&FULLWIN=1&MEDAT=<m:out expr='$H-60' />&ADDAT=<m:out expr='+$H' />"
  window.location.replace(to)
  return;
 }

 if (parent.hd !== null && parent.hd !== undefined )
  {
   if (Parse(pc,"~",1,1) === '3' ) // from receive
    {
     parent.hd.ShowList()
    }  
    return
  }
  var prm="prm"
  var a=<m:serverExec expr='S A=$$GET^%W1PRM("HREF") D KILL^%W1PRM("HREF") S:(A["http:/")=0 A="NOK" W A' varName='PRM' varValue='prm' />
  //alert("a="+a)
  a=a.replace(/\^/g,"&")
  //alert("a="+a)
  if (a !== "NOK") // 1158
   { self.location.replace(a) }
}


function SaveComments(jb,TbId)
{
 var tb=document.getElementById(TbId);
 if (tb===null) {return;}
 if (tb===undefined) {return;}
 var cmnt=jb+"~";
 var cl,clv;
 for (var i=1; i<tb.rows.length ; i++)
  {
    cl=document.getElementById("CM"+i);
    if ( cl !==null && cl !== undefined)
     {
       clv=cl.value
       clv=clv.replace(/\~/g,"-")
       cmnt=cmnt+U2L(clv)+"~";
     }
  }
  cmnt=cmnt.substr(0,cmnt.length-1)
  //alert("cmnt="+cmnt)
  var a=<m:serverExec expr="D SAVECMNT^W3ORDVW(CMNT) W 1" varName="CMNT" varValue="cmnt" />;
} 

function ComprView(jb,el)
 {
 if (el===null) return;
 if (el===undefined) return;

 if (el.checked)
  { self.location.replace(PayPage()+'?JB='+jb+"&COMPRVIEW=1");return;}

 self.location.replace(PayPage()+'?JB='+jb+"&COMPRVIEW=0");return;
 }

function GetFirstName()
{
 var prm="w3ordvw.GetFirstName"
 var a=<m:serverExec expr='W $$FIRSTNAME^W3ORDVW' varName='PRM' varValue='prm' />
 return a
}

function GetLastName()
{
 var prm="w3ordvw.GetLastName"
 var a=<m:serverExec expr='W $$LASTNAME^W3ORDVW' varName='PRM' varValue='prm' />
 return a
}

function GetSum()
{
 var prm="w3ordvw.GetSum"
 var a=<m:serverExec expr='W $$TOT^W3ORDVW' varName='PRM' varValue='prm' />
 return a
}

function GetMsd()
{
 return "<m:out expr='$$GET^%W1PRM("MSD")' />"
}

function GetMsd1()
{
 var msd=GetMsd();
 if (msd =="" ) return "";
 var prm="w3ordvw.GetMsd1;"+msd;
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) N MSD1 S MSD1=$$MSD^W3R(PRM) S:MSD1="" MSD1="NO NAME" W MSD1' varName='PRM' varValue='prm' />
 return a;
}

function GetAddr()
{
 return "<m:out expr='$$CLWEB^%L1FRM($$KTV1^W3R(+$$GET^%W1PRM("MSD")))' />"
}

function Tranzila()
{
 var fr=document.getElementById("ifr")
 var path="<m:out expr='"https:"_$P($$WEB^W3MAIN,":",2,20)' />"
 var to=path+"w3tranz.jsp?JB="+GetJB()+"&MSD="+GetMsd()+"&MSD1="+GetMsd1()+"&KTV="+GetAddr()+"&FIRSTNAME="+GetFirstName()+"&LASTNAME="+GetLastName()+"&SUM="+GetSum()
 var url = path+"w3tranz.jsp"

 fr.src=to

 fr.style.left="210px"
 fr.style.width="500px"
 fr.style.height="280px"
 fr.style.top="220px"
 fr.style.backgroundColor="white"
 fr.style.visibility="visible"
}

function OutCA()
{
 var fr=document.getElementById("ifr")
 var path="<m:out expr='"https:"_$P($$WEB^W3MAIN,":",2,20)' />"
 var to=path+"w3outca.jsp?JB="+GetJB()

 fr.src=to

 fr.style.left="210px"
 fr.style.width="500px"
 fr.style.height="280px"
 fr.style.top="220px"
 fr.style.backgroundColor="white"
 fr.style.visibility="visible"
}

function SendPrcOfr(ord)
{
 var fr=document.getElementById("ifr")
 var path=""
 var to=path+"w3sndhmh.jsp?JB="+GetJB()

 fr.src=to

 fr.style.left="20%"
 fr.style.width="60%"
 fr.style.height="420px"
 fr.style.top=GetScrollY(self)+(InnerHeight(self)-380)/2
 fr.style.backgroundColor="#fafafa"
 fr.style.visibility="visible"
}

function SubmSnd()
{
 ToOrdDet()
}

function ToOrdDet()
{
 self.location.replace("w3orddet.jsp?JB="+GetJB()+"&W4LKH=1&FIRST=1")
}

function openPic1(cd)
{ 
 var path=<m:serverExec expr='S SEFROM="W3HZPRTN" S A=$$GETPIC^W3ENTER(CD) S:A="" A="NOK" W A' varName="CD" varValue="cd" />;
 if (path=="NOK") { path=""; }
 path=ParseTxt(path,"~",2,2)
 if (path==="") return;
 var path="<img src='"+path+"' />"
 //alert(path)
 ddrivetip(path,'white',250);
}

function closePic1()
{ 
 hideddrivetip()
}

function OnLoad()
{
 KillMsgTop()

 <m:if expr='$$NOCASH^W3PRM&$$NOASR^W3PRM&$$NOCHECK^W3PRM'>
  var ca=document.getElementById("crcard")
  if (ca !==null && ca !== undefined) { ca.click() }

 </m:if>

}


</script>
</head>


<body class="bodynext" onLoad="OnLoad()">
<%@ include file="w1toltip.jsp" %>
<span id="w3sound" ></span>

<m:if expr='+$G(%ARG("W3ORDLS"))=0' >
 <m:exec expr='D ^W3ORDVW($S($G(COMPRVIEW):1.5,1:1))' />
</m:if>

<m:if expr='+$G(%ARG("W3ORDLS"))' >
 <m:exec expr='D ^W3ORDVW($S($G(RCV):3,1:2))' />
</m:if>

<script>
 <m:if expr='+$G(%ARG("RCV"))=9' >
  var hz="<m:out expr='+$G(%ARG("W3ORDLS"))' />"
  var prm="w3ordvw.OnLoad;"+hz+";<m:out expr='%REM' />"
  var a=<m:serverExec expr='N HZ S HZ=$$^W4PRMSRV(PRM) W $$PCHZ^W3ORDVW(HZ)' varName='PRM' varValue='prm' />
  //alert("w3ordvw.a="+a)
  if ( +a=== 0)
  {   
   Print()
   var a=<m:serverExec expr='N HZ S HZ=$$^W4PRMSRV(PRM) D SETPC^W3ORDVW(HZ) W 1' varName='PRM' varValue='prm' />
   setEmbed("w3sound","") 
   setTimeout(function(){Back2OrdList("<m:out expr='$G(%ARG("JB"))' />","",3)},3000)
  } 
  var bc=document.getElementById("backid")
  if (bc!== null && bc!== undefined) bc.click()
 </m:if>
</script>

<iframe name="cwindow" id="ifr" class="ifr"></iframe>
<iframe name="cwindow" id="ifrmsg" class="ifr"></iframe>

</m:session>
</body>
</html>

