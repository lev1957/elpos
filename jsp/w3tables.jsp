<html>
<head>
<!-- --------------------- W3TABLES.JSP --------------------- -->
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">

<m:exec expr='D ^%W1ARG,^W3CSS D KILL^%W1PRM("HRFB"),KILL^%W1PRM("NIR") D PUT^%W1PRM("MSDR",$G(%ARG("MSDR"))) S %W1LNG=$$GET^%W1PRM("LNG") S:%W1LNG["UNDEF" %W1LNG="H"' />
<m:exec expr='D:$G(%ARG("MSD")) PUT^%W1PRM("MSD",$G(%ARG("MSD"))) S MSD=$$GET^%W1PRM("MSD")' />

<%@ include file="w1jbarg.jsp" %>

<script>
<%@ include file="w1procg.jsp" %>

function SaveStam()
{
  PutHrf("HRFB-S",GetStam())
}

function SaveSelf()
{ 
 PutHrf("HRFB-S",HrefWithoutFirst(self))
}

function SaveParent()
{ 
 PutHrf("HRFB-S",HrefWithoutFirst(parent))
}

function ChangeRest()
{
 CloseTables()
 var msd=GetRest()
 var a=<m:serverExec expr='S SEFROM="W3BOHDR" D PUT^%W1PRM("MSD",MSD) W 1' varName='MSD' varValue='msd' />
 Stam()
}

function CloseTables(prmexc)
{
 if ( typeof prmexc == 'undefined' ) prmexc=""

 if ( prmexc !== "items" )
 { document.getElementById("items").selectedIndex=0 }

 if ( prmexc !== "customers" )
 { document.getElementById("customers").selectedIndex=0 }

 if ( prmexc !== "cities" )
 { document.getElementById("cities").selectedIndex=0 }

 if ( prmexc !== "misc" )
  {document.getElementById("misc").selectedIndex=0 }
}

function ToItems()
{
  CloseTables("items")
  
  if (!CheckRest()) return;

  var it=document.getElementById("items").value

  if (+it==1)
   {
    var to="w3prted.jsp?JB="+GetJB()+"&MSDR=<m:out expr='$G(%ARG("MSDR"))' />&MSD="+GetRest()
    <m:if expr='($$PICTURE^W3PRM=1)=0' >
    to=to+"&NOPICTURES=1"
    </m:if>
    //alert("to="+to)
    parent.bd.location.replace(to)
   }
  else if (+it==1.5)
   {
    parent.bd.location.replace("w4cardit.jsp?JB="+GetJB()+"&MSDR=<m:out expr='$G(%ARG("MSDR"))' />&MSD="+GetRest()+"&W3TABLES=1&FIRST=1")
   }
  else if (+it==2)
   {
    parent.bd.location.replace("w3kvzed.jsp?JB="+GetJB()+"&MSDR=<m:out expr='$G(%ARG("MSDR"))' />&MSD="+GetRest())
   }
  else if (+it==3)
   {
    parent.bd.location.replace("w3kvped.jsp?JB="+GetJB()+"&MSDR=<m:out expr='$G(%ARG("MSDR"))' />&MSD="+GetRest()+"&FIRST=1")
   }
  else if (+it==4)
   {
    parent.bd.location.replace("w3kvsded.jsp?JB="+GetJB()+"&MSDR=<m:out expr='$G(%ARG("MSDR"))' />&MSD="+GetRest())
   }
  else if (+it==5)
   {
    parent.bd.location.replace("w3prsded.jsp?JB="+GetJB()+"&MSDR=<m:out expr='$G(%ARG("MSDR"))' />&MSD="+GetRest())
   }
  else if (+it==6)
   {
    parent.bd.location.replace("w3kvphr.jsp?JB="+GetJB()+"&MSDR=<m:out expr='$G(%ARG("MSDR"))' />&MSD="+GetRest())
   }
  else if (+it==7)
   {
    parent.bd.location.replace("w3prthr.jsp?JB="+GetJB()+"&MSDR=<m:out expr='$G(%ARG("MSDR"))' />&MSD="+GetRest())
   }
  else if (+it==8)
   {
    parent.bd.location.replace("w3ptsed.jsp?JB="+GetJB()+"&MSDR=<m:out expr='$G(%ARG("MSDR"))' />&MSD="+GetRest()+"&GRADD=0&NEW=1")
   }
  else if (+it==9)
   {
    parent.bd.location.replace("w3ptsed.jsp?JB="+GetJB()+"&MSDR=<m:out expr='$G(%ARG("MSDR"))' />&MSD="+GetRest()+"&GRADD=1&NEW=1")
   }
  else if (+it==9.5)
   {
    parent.bd.location.replace("w4pic4gr.jsp?JB="+GetJB()+"&MSDR=<m:out expr='$G(%ARG("MSDR"))' />&MSD="+GetRest()+"&FIRST=1")
   }
  else if (+it==10)
   {
    parent.bd.location.replace("w3seted.jsp?JB="+GetJB()+"&MSDR=<m:out expr='$G(%ARG("MSDR"))' />&MSD="+GetRest())
   }
  else if (+it==11)
   {
    parent.bd.location.replace("w3treeed.jsp?JB="+GetJB()+"&MSDR=<m:out expr='$G(%ARG("MSDR"))' />&MSD="+GetRest())
   }
  else if (+it==12)
   {
    parent.bd.location.replace("w3treeed.jsp?JB="+GetJB()+"&MSDR=<m:out expr='$G(%ARG("MSDR"))' />&MSD="+GetRest()+"&EZT=1&FIRST=1")
   }
  else if (+it==13)
   {
    parent.bd.location.replace("w3trited.jsp?JB="+GetJB()+"&MSDR=<m:out expr='$G(%ARG("MSDR"))' />&MSD="+GetRest())
   }

  else if (+it==14)
   {
    SaveStam()
    parent.bd.location.replace("w4sp.jsp?JB="+GetJB()+"&MSDR=<m:out expr='$G(%ARG("MSDR"))' />&MSD="+GetRest()+"&GLOB=P1CODH&FIRST=1")
   }

  else if (+it==15)
   {
    parent.bd.location.replace("w3phred.jsp?JB="+GetJB()+"&MSDR=<m:out expr='$G(%ARG("MSDR"))' />&MSD="+GetRest()+"&GRADD=0&NEW=1")
   }

  else if (+it==16)
   {
    parent.bd.location.replace("w3lkped.jsp?JB="+GetJB()+"&SLK=0&MHONLY=0&FIRST=1")
   }
 
  else if (+it==17)
   {
    parent.bd.location.replace("w3lkped.jsp?JB="+GetJB()+"&SLK=1&MHONLY=0&FIRST=1")
   }

  else if (+it==17.5)
   {
    parent.bd.location.replace("w4mvchr.jsp?JB="+GetJB()+"&FIRST=1")
   }

  else if (+it==18)
   {
    parent.bd.location.replace("w3prtbh.jsp?JB="+GetJB()+"&FIRST=1")
   }

  else if (+it==19)
   {
    SaveStam()
    parent.bd.location.replace("w4msdprt.jsp?JB="+GetJB()+"&FIRST=1")
    /*
    var to="w3kvped.jsp?JB="+GetJB()+"&MSD="+GetRest()+"&MSDPRT=1&FIRST=1"
    parent.bd.location.replace(to)
    */
   }

  else if (+it==20)
   {
    PutHrf("HRFPRMDEF",GetStam())
    parent.bd.location.replace("w4prmdef.jsp?JB="+GetJB()+"&SCRN=W4PRMPZM&HD=PRMPZMPARAMETERS&FIRST=1")
   }
  else if (+it==20.5)
  {
   SaveStam()
   parent.bd.location.replace("w3prtbh.jsp?JB="+GetJB()+"&GLOB=P1BLRD&FIRST=1")
  }

 <m:if expr='$$GETREST^W3TRM($$GETP^%W1PRM("MSD"))' >
  else if ( +it==21)
   {
    SaveStam()
    parent.bd.location.replace("w3mslit.jsp?JB="+GetJB()+"&FIRST=1")
   }

  else if ( +it==22)
   {
    SaveStam()
    parent.bd.location.replace("w3mslpic.jsp?JB="+GetJB()+"&FIRST=1")
   }
 </m:if>

  else if (+it==0)
   {
    Stam()
   }
}


function ToCustomers()
{
  CloseTables("customers")

  if ( !CheckRest()) return;

  var cust=document.getElementById("customers")

  if (cust.selectedIndex==1)
   {
    SaveParent()
    parent.bd.location.replace("w3hzglkh.jsp?JB="+GetJB()+"&MSDR=<m:out expr='$G(%ARG("MSDR"))' />&MSD="+GetRest()+"&FIRST=1")
   }

  if (cust.selectedIndex==2)
   {
    parent.bd.location.replace("w3lksed.jsp?JB="+GetJB()+"&MSDR=<m:out expr='$G(%ARG("MSDR"))' />&MSD="+GetRest()+"&FIRST=1")
   }

  if (cust.selectedIndex==3)
   {
    SaveSelf()
    parent.bd.location.replace("w4sp.jsp?JB="+GetJB()+"&GLOB=SUGL&FIRST=1")
   }

  if (cust.selectedIndex==4)
   {
    SaveSelf()
    parent.bd.location.replace("w4custtb.jsp?JB="+GetJB()+"&MSDR=<m:out expr='$G(%ARG("MSDR"))' />&MSD="+GetRest()+"&FIRST=1")
   }

  <m:if expr='$$OUTCOMP^W3VHOD' >
  if (cust.selectedIndex==5)
   {
    SaveSelf()
    parent.bd.location.replace("w3comp.jsp?JB="+GetJB()+"&MSDR=<m:out expr='$G(%ARG("MSDR"))' />&MSD="+GetRest()+"&FIRST=1")
   }
  </m:if>

  if (cust.selectedIndex==0)
   {
    Stam()
   }
}

function ToCitiesTable()
{
  CloseTables("cities")

  if ( !CheckRest()) return;

  var cities=document.getElementById("cities")

  if (cities.selectedIndex==1)
   {
    parent.bd.location.replace("w3ctyed.jsp?JB="+GetJB()+"&MSDR=<m:out expr='$G(%ARG("MSDR"))' />&MSD="+GetRest()+"&FIRST=1")
   }

  if (cities.selectedIndex==2)
   {
    SaveStam()
    var to="w4sp.jsp?JB="+GetJB()+"&GLOB=W4MAPPRM&SCR=W4MAPPRM&FIRST=1"
    parent.bd.location.replace(to)
   }

  if (cities.selectedIndex==3)
   {
    parent.bd.location.replace("w3azred.jsp?JB="+GetJB()+"&MSDR=<m:out expr='$G(%ARG("MSDR"))' />&MSD="+GetRest()+"&FIRST=1")
   }

  if (cities.selectedIndex==4)
   {
    var to=HrefWithoutFirst(self)
    PutHrf("HRFSRV",to)
    to="w4crplgn.jsp?JB="+GetJB()+"&FUNC=SHOW&FIRST=1"
    parent.bd.location.replace(to)
   }

  else if (cities.selectedIndex==0)
   {
    Stam()
   }
}

function ToMiscTables()
{
  if ( !CheckRest()) return;

  var misc=document.getElementById("misc")

  <m:if expr='$$SHOWOPT^W3BOR'>
  if (misc.selectedIndex==1)
   {
    parent.bd.location.replace("w3msged.jsp?JB="+GetJB()+"&MSDR=<m:out expr='$G(%ARG("MSDR"))' />&MSD="+GetRest()+"&FIRST=1")
   }

  if (misc.selectedIndex==2)
   {
    parent.bd.location.replace("w3mvcs.jsp?JB="+GetJB()+"&MSDR=<m:out expr='$G(%ARG("MSDR"))' />&MSD="+GetRest()+"&FIRST=1")
   }

  if (misc.selectedIndex==3)
   {
    parent.bd.location.replace("w3coup.jsp?JB="+GetJB()+"&MSDR=<m:out expr='$G(%ARG("MSDR"))' />&MSD="+GetRest()+"&FIRST=1")
   }

   if (misc.selectedIndex==4)
   {
    SaveStam()
    parent.bd.location.replace("w4sp.jsp?JB="+GetJB()+"&GLOB=P1HNH&FIRST=1")
   }

   if (misc.selectedIndex==5)
   {
    SaveStam()
    parent.bd.location.replace("w4sp.jsp?JB="+GetJB()+"&GLOB=P1SHNH&FIRST=1")
   }
  </m:if>

 <m:if expr='+$$MMCC^W4PRM=0' > 
  if (misc.selectedIndex==6)
   {
    PutHrf("HRFSPV",GetStam())
    parent.bd.location.replace("w4spv.jsp?JB="+GetJB()+"&SCR=W4LEVKVZ&GLOB=LEVKVZ&NODEL=1&FIRST=1")
   }

  if (misc.selectedIndex==7)
   {
    PutHrf("HRFSPV",GetStam())
    parent.bd.location.replace("w4spv.jsp?JB="+GetJB()+"&SCR=W4LEVPR&GLOB=NAME&NODEL=1&FIRST=1")
   }

  if (misc.selectedIndex==8)
   {
    SaveStam()
    parent.bd.location.replace("w4sp.jsp?JB="+GetJB()+"&SCR=W4LEVTB&GLOB=NAME&NODEL=1&FIRST=1")
   }

  </m:if >

  <m:if expr='$$SHOWOPT^W3BOR=0'>
  if (misc.selectedIndex==1)
   {
    PutHrf("HRFSPV",GetStam())
    parent.bd.location.replace("w4spv.jsp?JB="+GetJB()+"&SCR=W4LEVKVZ&GLOB=LEVKVZ&NODEL=1&FIRST=1")
   }

  if (misc.selectedIndex==2)
   {
    PutHrf("HRFSPV",GetStam())
    parent.bd.location.replace("w4spv.jsp?JB="+GetJB()+"&SCR=W4LEVPR&GLOB=NAME&NODEL=1&FIRST=1")
   }

  if (misc.selectedIndex==3)
   {
    SaveStam()
    parent.bd.location.replace("w4sp.jsp?JB="+GetJB()+"&SCR=W4LEVTB&GLOB=NAME&NODEL=1&FIRST=1")
   }
   <m:if expr='$$OUTCA^W3PRM'>
   if (misc.selectedIndex==4)
    {
     SaveStam()
     parent.bd.location.replace("w4sp.jsp?JB="+GetJB()+"&SCR=W3PLCPRM&GLOB=TMPPLC&NODEL=1&FIRST=1")
    }
   </m:if>
  </m:if> // -- SHOWOPT^W3BOR

  if (misc.selectedIndex==0)
   {
    Stam()
   }

}

function Stam()
{
 parent.bd.location.replace(GetStam())
}

function GetStam()
{
 return "w3stam.jsp?JB="+GetJB()+"&MSDR=<m:out expr='$G(%ARG("MSDR"))' />&MSD="+GetRest()
}

function CheckRest()
{
  var rest=GetRest()
  <m:if expr='+$$DLVWEB^W4DLVCSR=0' >
  if (isNaN(rest)) { MsgA("CHOICEREST") ; return false; } 

  var a=<m:serverExec expr='W $D(^[$$^W3MAIN]UCI(MSD))' varName='MSD' varValue='rest' />
   if ( a !=='1' )
   { MsgA("DATABASENOTEXIST") ; return false; }

  var prm="<m:out expr='$G(%ARG("MSDR"))' />;"+rest
  a=<m:serverExec expr='S A=$$STAT^W3MSDR(+$P(PRM,";"),+$P(PRM,";",2)) S:A="" A="<PUSTO>" W A' varName='PRM' varValue='prm'/>
  if ( a== '<PUSTO>' ) a=" "
  if (a=='2') { MsgA("NOPERMISSION"); return false; }
  </m:if>
  return true;
}

var cnt=0
var sec=0 

function AddCnt()
{
 cnt=cnt+1
 return cnt
}

function ShowHead()
{
 <m:if expr='+$$DLVWEB^W4DLVCSR=0' >
 if ( CheckPassword() === 0) return ;

 if ( CheckPassword() <1 )
   { MsgA("PSWINVALID") ; PswFocus(); return ;}
 </m:if>

 var to="w3tables.jsp?JB="+GetJB()+"&MSDR=<m:out expr='$G(%ARG("MSDR"))' />&MKR=<m:out expr='$G(%ARG("MKR"))' />&OLD=1"
 parent.location.replace(to)
}

function Password()
{
 var p=document.getElementById("pswid")
 if (p===null) return null;
 if (p===undefined) return null;
 return Clear(p.value)
}


function CheckPassword()
{
   var psw=Password()
   if ( psw === null || psw === undefined) { return 0;}
   if ( psw === '') return 0.1
   var pswsis='<m:out expr='$$PSW^W3MSDR($G(%ARG("MSDR")))' />'
   //alert("psw="+psw+"  pswsis="+pswsis)
   if ( psw !== pswsis ) return 0.2
   var a=<m:serverExec expr='S SEFROM="W3BOHDR-CP" D PUT^%W1PRM("PSW",1) W 1' varName='PSW' varValue='psw' />
   return 1
}

function PswFocus()
{
 var p=document.getElementById("pswid")
 if (p===null) return ;
 if (p===undefined) return ;
 p.select(); p.focus();
}

function GetRest()
{ 
 return GetVl("nmid")
}

function Back()
{
 var to="w3bohdr.jsp?JB="+GetJB()+"&MSDR=<m:out expr='$G(%ARG("MSDR"))' />&MSD="+GetRest()
 //alert(to)

 <m:if expr='$$DLVWEB^W4DLVCSR'>
 var to="w3bocchd1.jsp?JB="+GetJB()+"&MSDR=<m:out expr='$G(%ARG("MSDR"))' />&MSD="+GetRest()+"&OLD=1"
 </m:if>

 self.location.replace(to)
}

function OnLoad()
{
 Stam()
 <m:if expr='+$$GET^%W1PRM("PSW")=0&(+$$DLVWEB^W4DLVCSR=0)' >
  PswFocus()
 </m:if>
}
</script>

</head>

<body onLoad='OnLoad()'>
<div align="center" >

 <table class="hdvw" style="font-size:<m:out expr='$$^W3FSZ(16)' />" width="100%" border="1">
  <tr>
   <td dir="<m:out expr="$$^%W1DIR" />">
    <m:out expr='$$^%W1DICT("TABLES")' /> -
    <m:if expr='+$G(%ARG("MSD"))=0'>
     <m:out expr='$$NAMEU^W3MSDR($G(%ARG("MSDR")))' />
    </m:if>
    <m:if expr='$G(%ARG("MSD"))'>
     <m:out expr='$$MSDU^W3R($G(%ARG("MSD")))' />
    </m:if>
   </td>
  </tr> 
 </table>


<table id="menu" dir="<m:out expr='$$^%W1DIR' />" width="99%" border="0" >
 <m:if expr='+$$GET^%W1PRM("PSW")=0&(+$$DLVWEB^W4DLVCSR=0)' > 
  <tr> 
   <td width="15%"><m:out expr='$$^%W1DICT("PASSWORD")' />&nbsp;<input type="password" id="pswid" name="psw" size="8" onKeyPress="if (event.keyCode ===13 ) {ShowHead()}" ></td>
   <td><m:exec expr='D ROUNDBUT^%W1JS("pswsbm",$$^%W1DICT("SUBMIT"),"ShowHead()","color:green","wh,22")' /></td>
  </tr> 
 </m:if>

 <m:if expr='$$GET^%W1PRM("PSW")!$$DLVWEB^W4DLVCSR' > 
 <!--
 <tr>
   <td><m:exec expr='S EEFROM="W3TABLES" N W3BOR S W3BOR="" D SELNAME^W3ORDLS(+$G(%ARG("MSDR")))' /></td>
 </tr>
-->
 <tr>
  <m:if expr='$$SHOWOPT^W3BOR'>
   <td style="color:<m:out expr='$$MENUBO^W3CSS($$COLOR^W3CSS)' />;font-size:<m:out expr='$$^W3FSZ(12)' />;cursor:pointer;font-weight:bold" valign="top" >
    <m:out expr='$$^%W1DICT("ITEMS")' />
   </td>

   <td>&nbsp;|&nbsp;</td>


   <td style="color:<m:out expr='$$MENUBO^W3CSS($$COLOR^W3CSS)' />;font-size:<m:out expr='$$^W3FSZ(12)' />;cursor:pointer;font-weight:bold" valign="top" >
    <m:out expr='$$^%W1DICT("CUSTOMERS")' />
   </td>

   <td>&nbsp;|&nbsp;</td>

   <td style="color:<m:out expr='$$MENUBO^W3CSS($$COLOR^W3CSS)' />;font-size:<m:out expr='$$^W3FSZ(12)' />;cursor:pointer;font-weight:bold" valign="top" >
    <m:out expr='$$^%W1DICT("CITIESANDDISTRICTSTABLE")' />
   </td>
  
   <td>&nbsp;|&nbsp;</td>
  </m:if>

  <m:if expr='+$$SHOWOPT^W3BOR=0'>
   <td>&nbsp;</td>
   <td>&nbsp;</td>
   <td>&nbsp;</td>
   <td>&nbsp;</td>
   <td>&nbsp;</td>
   <td>&nbsp;</td>
   <td>&nbsp;</td>
   <td>&nbsp;</td>
   <td>&nbsp;|&nbsp;</td>
  </m:if>

   <td style="color:<m:out expr='$$MENUBO^W3CSS($$COLOR^W3CSS)' />;font-size:<m:out expr='$$^W3FSZ(12)' />;cursor:pointer;font-weight:bold" valign="top" >
    <m:out expr='$$^%W1DICT("MISCTABLES")' />
   </td>

   <td>&nbsp;|&nbsp;</td>

   <td style="color:<m:out expr='$S($$DLVWEB^W4DLVCSR!$$ONLINE^W4DLVCSR:"RED",1:$$MENUBO^W3CSS($$COLOR^W3CSS))' />;font-size:<m:out expr='$$^W3FSZ(12)' />;cursor:pointer;font-weight:bold" valign="top" onClick="Back()">
    <m:out expr='$$^%W1DICT("TOMAINMENU")' />
   </td>

 </tr>

 <tr>
  <m:if expr='$$SHOWOPT^W3BOR' >
   <td><select id="items" onChange="ToItems()">
       <option value="0"><m:out expr='$$^%W1DICT("CHOICEOPTION")' /></option>
       <option value="1"><m:out expr='$$^%W1DICT("ITEMSTABLE")' /></option>
       <option value="1.5"><m:out expr='$$^%W1DICT("ITEMCARD")' /></option>
       <option value="2"><m:out expr='$$^%W1DICT("ITEMSGROUPTABLE")' /></option>
       <option value="3"><m:out expr='$$^%W1DICT("GROUPITEMSTABLE")' /></option>
       <option value="4"><m:out expr='$$^%W1DICT("ITEMSGROUPORDERING")' /></option>
       <option value="5"><m:out expr='$$^%W1DICT("ITEMSORDERING")' /></option>
       <option value="6"><m:out expr='$$^%W1DICT("SHOWITEMGROUPSACCORDINGTOTIME")' /></option>
       <option value="7"><m:out expr='$$^%W1DICT("SHOWITEMSACCORDINGTOTIME")' /></option>
       <option value="8"><m:out expr='$$^%W1DICT("ITEMADDSTABLE")' /></option>
       <option value="9"><m:out expr='$$^%W1DICT("ITEMSGROUPADDSTABLE")' /></option>
       <option value="9.5"><m:out expr='$$^%W1DICT("PICTURES4GROUPS")' /></option>
       <option value="10"><m:out expr='$$^%W1DICT("SETITEMSTABLE")' /></option>
       <option value="11"><m:out expr='$$^%W1DICT("LUNCHSETSTABLE")' /></option>
       <option value="12"><m:out expr='$$^%W1DICT("ITEMADDGROUPTABLE")' /></option>
       <option value="13"><m:out expr='$$^%W1DICT("ITEMSTRANSLATIONTABLE")' /></option>
       <option value="14"><m:out expr='$$^%W1DICT("COMMENTSTABLE")' /></option>
       <option value="15"><m:out expr='$$^%W1DICT("ADDSCOMMENTSTABLE")' /></option>
       <option value="16"><m:out expr='$$^%W1DICT("CUSTOMERITEMSPRICESLIST")' /></option>
       <option value="17"><m:out expr='$$^%W1DICT("CUSTOMERSGROUPITEMSPRICESLIST")' /></option>
       <option value="17.5"><m:out expr='$$^%W1DICT("HAPPYHOUERSTABLE")' /></option>
       <option value="18"><m:out expr='$$^%W1DICT("ITEMSWITHOUTDISCOUNTTABLE")' /></option>
       <option value="19"><m:out expr='$$^%W1DICT("SPECIALITEMSFORREST")' /></option>
       <option value="20"><m:out expr='$$^%W1DICT("ITEM4COMPENSATION")' /></option>
       <option value="20.5"><m:out expr='$$^%W1DICT("ITEMSWITHVARIABLEPRICE")' /></option>

       <m:if expr='$$GETREST^W3TRM(%ARG("MSD"))' >
        <option value="21"><m:out expr='$$^%W1DICT("MENU2MISHLOHIM")' /></option>
        <option value="22"><m:out expr='$$^%W1DICT("PICTURES2MISHLOHIM")' /></option>
       </m:if>
      </select>
   </td>

   <td>&nbsp;</td>

   <td><select id="customers" onChange="ToCustomers()">
       <option><m:out expr='$$^%W1DICT("CHOICEOPTION")' /></option>
       <option><m:out expr='$$^%W1DICT("CUSTOMERSLIST")' /></option>
       <option><m:out expr='$$^%W1DICT("CREDITANDSERVISTABLE")' /></option>
       <option><m:out expr='$$^%W1DICT("CUSTOMERGROUPSTABLE")' /></option>
       <option><m:out expr='$$^%W1DICT("CUSTOMTABLE")' /></option>
      <m:if expr='$$OUTCOMP^W3VHOD' >
       <option><m:out expr='$$^%W1DICT("MAINCUSTOMER")' /></option>
      </m:if>
      </select>
   </td>

   <td>&nbsp;</td>

   <td><select id="cities" onChange="ToCitiesTable()">
       <option><m:out expr='$$^%W1DICT("CHOICEOPTION")' /></option>
       <option><m:out expr='$$^%W1DICT("CITIESTABLE")' /></option>
       <option><m:out expr='$$^%W1DICT("MAPTABLE")' /></option>
       <option><m:out expr='$$^%W1DICT("CITYDISTRICTSTABLE")' /></option>
       <option><m:out expr='$$^%W1DICT("DISTRICTPAINTING")' /></option>
      </select>
   </td>

   <td>&nbsp;</td>
  </m:if>
   
  <m:if expr='+$$SHOWOPT^W3BOR=0'>
   <td>&nbsp;</td>
   <td>&nbsp;</td>
   <td>&nbsp;</td>
   <td>&nbsp;</td>
   <td>&nbsp;</td>
   <td>&nbsp;</td>
   <td>&nbsp;</td>
   <td>&nbsp;</td>
   <td>&nbsp;</td>
  </m:if>

   <td><select id="misc" onChange="ToMiscTables()">
     <option><m:out expr='$$^%W1DICT("CHOICEOPTION")' /></option>
     <m:if expr='$$SHOWOPT^W3BOR'>
       <option><m:out expr='$$^%W1DICT("MESSAGESTABLE")' /></option>
       <option><m:out expr='$$^%W1DICT("SALEPERSUM")' /></option>
       <option><m:out expr='$$^%W1DICT("COUPONSALES")' /></option>
       <option><m:out expr='$$^%W1DICT("DISCOUNTSTABLE")' /></option>
       <option><m:out expr='$$^%W1DICT("DISCOUNTCAUSES")' /></option>
     </m:if> 

     <m:if expr='$$MAINCC^W3BOR'>
       <option><m:out expr='$$^%W1DICT("WORKERSGROUPTABLE")' /></option>
       <option><m:out expr='$$^%W1DICT("WORKERSTABLE")' /></option>
       <option><m:out expr='$$^%W1DICT("WORKERSTIPTABLE")' /></option>
        <m:if expr='$$OUTCA^W3PRM'>
         <option><m:out expr='$$^%W1DICT("RESTSHVAPRM")' /></option>
        </m:if>
    </m:if>
      </select>
   </td>
   
   <td>&nbsp;</td>
   <td>&nbsp;</td>

 </tr> 
</m:if>
</table>
</div>
</m:session>
</body>
</html>


