<html>
<!-- -------------------- w5ordvw.jsp ------------ -->
<head>

<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<title>Show Order</title>

<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("W3ORD")' />
</m:if>

<m:exec expr='D INIT^W5ORDVW' />

<style>

 td {
      padding:<m:out expr='$S($$^W4SIMUL:3,1:7)' />px
    }

 body {
      <m:out expr='$$BGBDSMALL^W3CSM(1)' />
      }

</style>

<%@ include file="w3dhtml.jsp" %>
<script>

<%@ include file="w1proc.jsp" %>

<m:exec expr='D PARSE^%W1JS' />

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
  divcib.style.visibility="collapse";
 }

function CibVis()
{
 var divcib=document.getElementById("divcib");
 divcib.style.visibility="visible";
}

function GetTnbComp()
{ 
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
  divtnb.style.visibility="collapse";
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
  //divca.style.visibility="collapse";
  GetId("caid").disabled=true
  GetId("caidhd").style.color="lightgrey"
  GetId("cacvv").disabled=true
  GetId("cacvvhd").style.color="lightgrey"
  GetId("catz").disabled=true
  GetId("catzhd").style.color="lightgrey"
  GetId("mmid").disabled=true
  GetId("yyid").disabled=true
  GetId("mmyyhd").style.color="lightgrey"
}
  
function CredVis()
{
 var divca=document.getElementById("divca");
 divca.style.visibility="visible";
 GetId("caid").disabled=false
 GetId("caidhd").style.color="black"
 GetId("cacvv").disabled=false
 GetId("cacvvhd").style.color="black"
 GetId("catz").disabled=false
 GetId("catzhd").style.color="black"
 GetId("mmid").disabled=false
 GetId("yyid").disabled=false
 GetId("mmyyhd").style.color="black"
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

function SubmPay(ID)
{
 if ( typeof ID == 'undefined' ) { ID='' }

 var pay=document.getElementsByName("payment");
 
 var cmntvl=GetVl("CMHD")
 if (pay===null) return;
 if (pay===undefined) return;

 CibHidden();
 CredHidden();
 TnbHidden();

 var el=GetId(ID)
 var lb=GetId("lb"+ID)
 var lbnm=GetId("lbnm"+ID)
 
 if ( el !== null && el !== undefined && lb !== null && lb !== undefined )
 {
  lb.innerHTML='<m:out expr='$$SHOWV^W3CSM(1)' />'
  lbnm.style.color="brown"
 }

 var i,a,lbid ;

 for (var i=0; i<pay.length; i++)
 {
   if (pay[i].id !== ID) 
   {
    lbid="lb"+pay[i].id
    lb=GetId(lbid)
    lbid="lbnm"+pay[i].id
    lbnm=GetId(lbid)
    if ( lb !== null && lb !== undefined )
    {
      lb.innerHTML=" "
      lbnm.style.color="black"
    }
   }
   else // ----- CHOICED
   { 
     parm=GetSugT(pay[i].id)+"~"+cmntvl
     //alert("parm="+parm)
     a=<m:serverExec expr="D SETPAYM^W5ORDVW(PARM) W 1" varName="PARM" varValue="parm" />

     <m:if expr='$$TRANZILA^W3PRM'>
      if (pay[i].id.indexOf("crcard") > -1)
       {
        Tranzila()
        return;
       } 
     </m:if>

     var cmca=document.getElementById("paymcomment");

     if (cmca !== null && cmca !== undefined)
     {
      cmca.innerHTML="&nbsp;"
      if (pay[i].id.indexOf("crcard") > -1)
       {
        cmca.innerHTML="<m:out expr='$$^%W1DICT("WECONNECT")' />";
        cmca.style.color="red"
        cmca.style.textAlign="center"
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
        var comp=GetTnbComp();
        comp.focus();
       } 
      else if (pay[i].id.indexOf("picul") > -1)
       {
        cmca.innerHTML="<m:out expr='$$^%W1DICT("WECONNECT1")' />";
        cmca.style.color="red"
        cmca.style.textAlign="center"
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

function SetHr()
{ var a1="0";
  var cm=document.getElementById("CMHD");
  var cmv=U2L(cm.value) 
  var a=<m:serverExec expr='S $P(@$$^W3TMPORD@(JB),"~",34)=$S($$^%W1DIR="RTL":$$INVH^%L1FRM(CM),1:CM) W 1' varName='CM' varValue='cmv' />
}

function SaveOrd(TbId,Code)
{
  var jb=GetJB()
  var a1="0";
  var ok=0

  var pay=document.getElementsByName("payment")
  if (pay===null) return;
  if (pay===undefined) return;

  <m:if expr='+$$GET^%W1PRM("HZMH")=0&(+$$^W3PRCOFR(JB)=0)' >
  for (var i=0; i<pay.length; i++)
  {
   if (pay[i].checked )
   {
    if (pay[i].id.indexOf("crcard")>-1)
     {
      <%@ include file="w3crcard2.jsp" %>
     }

    if (pay[i].id.indexOf("cib")>-1)
     {
      CibVis()
      var cibcomp=GetCibComp()
      if (GetLen(cibcomp)>0)
       {if (isNaN(cibcomp.value)) { MsgA("WRONGCOMPANYNUMBER");cibcomp.select();cibcomp.focus() ; return; }}

      var cibcard=GetCibCard()
      if (cibcard.value.length<7) { MsgA("TYPECARDNUMBER");cibcard.focus() ; return; }
      if (isNaN(cibcard.value)) { MsgA("WRONGCARDNUMBER");cibcard.focus() ; return; }

      var prm=jb+";"+cibcard.value
      var encr=<m:serverExec expr='W $$^W3ENCR(PRM)' varName='PRM' varValue='prm' />
      var prm=cibcomp.value+";"+encr
      var a=<m:serverExec expr="D SETCIBUS^W3ORDVW(PRM) W 1" varName="PRM" varValue="prm" />
     }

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
     }
     ok=1;
   }
  }

  if (ok===0) {MsgA("CHOICEPAYMENT");self.location.href="#PAY";return;}
  </m:if> 

  self.location.replace("w5msgterm.jsp?JB="+GetJB());
}


function Back2Ord()
{
 var a1="",a=0;
 var to="w5orddt2.jsp?JB="+GetJB()
 //alert("Back2Ord: to="+to)
 var hrf=self.location.href
 var mainpage=MainPage()
 if ( hrf.indexOf(mainpage) > -1 )
  {
   to="http://"+mainpage+to
  }
 self.location.replace(to);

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


<body onLoad="OnLoad()" >
<%@ include file="w1toltip.jsp" %>

<m:exec expr='D ^W5ORDVW(0)' />

<iframe name="cwindow" id="ifr" class="ifr"></iframe>
<iframe name="cwindow" id="ifrmsg" class="ifr"></iframe>

</m:session>
</body>
</html>






























































































































































































































































