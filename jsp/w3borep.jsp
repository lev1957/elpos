<html>
<head>
<!-- --------------------- W3TABLES.JSP --------------------- -->
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<m:exec expr='D ^%W1ARG,^W3CSS D PUT^%W1PRM("MSDR",$G(%ARG("MSDR"))) S %W1LNG=$$GET^%W1PRM("LNG") S:%W1LNG["UNDEF" %W1LNG="H"' />
<%@ include file="w1jbarg.jsp" %>

<script>
<%@ include file="w1procg.jsp" %>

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

  var it=document.getElementById("items")

  if (it.selectedIndex==1)
   {
    parent.bd.location.replace("w3prted.jsp?JB="+GetJB()+"&MSDR=<m:out expr='$G(%ARG("MSDR"))' />&MSD="+GetRest())
   }
  else if (it.selectedIndex==2)
   {
    parent.bd.location.replace("w3kvzed.jsp?JB="+GetJB()+"&MSDR=<m:out expr='$G(%ARG("MSDR"))' />&MSD="+GetRest())
   }
  else if (it.selectedIndex==3)
   {
    parent.bd.location.replace("w3kvped.jsp?JB="+GetJB()+"&MSDR=<m:out expr='$G(%ARG("MSDR"))' />&MSD="+GetRest())
   }
  else if (it.selectedIndex==4)
   {
    parent.bd.location.replace("w3kvsded.jsp?JB="+GetJB()+"&MSDR=<m:out expr='$G(%ARG("MSDR"))' />&MSD="+GetRest())
   }
  else if (it.selectedIndex==5)
   {
    parent.bd.location.replace("w3prsded.jsp?JB="+GetJB()+"&MSDR=<m:out expr='$G(%ARG("MSDR"))' />&MSD="+GetRest())
   }
  else if (it.selectedIndex==6)
   {
    parent.bd.location.replace("w3ptsed.jsp?JB="+GetJB()+"&MSDR=<m:out expr='$G(%ARG("MSDR"))' />&MSD="+GetRest())
   }
  else if (it.selectedIndex==7)
   {
    parent.bd.location.replace("w3seted.jsp?JB="+GetJB()+"&MSDR=<m:out expr='$G(%ARG("MSDR"))' />&MSD="+GetRest())
   }
  else if (it.selectedIndex==8)
   {
    parent.bd.location.replace("w3treeed.jsp?JB="+GetJB()+"&MSDR=<m:out expr='$G(%ARG("MSDR"))' />&MSD="+GetRest())
   }
  else if (it.selectedIndex==0)
   {
    parent.bd.location.replace("w3stam.jsp?JB="+GetJB()+"&MSDR=<m:out expr='$G(%ARG("MSDR"))' />&MSD="+GetRest())
   }
}


function ToCustomers()
{
  CloseTables("customers")

  if ( !CheckRest()) return;

  var cust=document.getElementById("customers")

  if (cust.selectedIndex==1)
   {
    parent.bd.location.replace("w3lksed.jsp?JB="+GetJB()+"&MSDR=<m:out expr='$G(%ARG("MSDR"))' />&MSD="+GetRest()+"&FIRST=1")
   }

  else if (cust.selectedIndex==0)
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
    parent.bd.location.replace("w3azred.jsp?JB="+GetJB()+"&MSDR=<m:out expr='$G(%ARG("MSDR"))' />&MSD="+GetRest()+"&FIRST=1")
   }

  if (cities.selectedIndex==3)
   {
    parent.bd.location.replace("w3azsed.jsp?JB="+GetJB()+"&MSDR=<m:out expr='$G(%ARG("MSDR"))' />&MSD="+GetRest()+"&FIRST=1")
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

  if (misc.selectedIndex==1)
   {
    parent.bd.location.replace("w3msged.jsp?JB="+GetJB()+"&MSDR=<m:out expr='$G(%ARG("MSDR"))' />&MSD="+GetRest()+"&FIRST=1")
   }

  else if (misc.selectedIndex==0)
   {
    Stam()
   }
}

function Stam()
{
 parent.bd.location.replace("w3stam.jsp?JB="+GetJB()+"&MSDR=<m:out expr='$G(%ARG("MSDR"))' />&MSD="+GetRest())
}

function CheckRest()
{
  var rest=GetRest()
  if (isNaN(rest)) { MsgA("CHOICEREST") ; return false; } 

  var a=<m:serverExec expr='W $D(^[$$^W3MAIN]UCI(MSD))' varName='MSD' varValue='rest' />
   if ( a !=='1' )
   { MsgA("DATABASENOTEXIST") ; return false; }

  var prm="<m:out expr='$G(%ARG("MSDR"))' />;"+rest
  a=<m:serverExec expr='S A=$$STAT^W3MSDR(+$P(PRM,";"),+$P(PRM,";",2)) S:A="" A="<PUSTO>" W A' varName='PRM' varValue='prm'/>
  if ( a == '<PUSTO>' ) a=" "
  if (a=='2') { MsgA("NOPERMISSION"); return false; }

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
 if ( CheckPassword() === 0) return ;

 if ( CheckPassword() <1 )
   { MsgA("PSWINVALID") ; PswFocus(); return ;}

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
 Stam()
 self.location.replace("w3bohdr.jsp?JB="+GetJB()+"&MSDR=<m:out expr='$G(%ARG("MSDR"))' />&MSD="+GetRest())
}

function OnLoad()
{
 <m:if expr='+$$GET^%W1PRM("PSW")=0' >
  PswFocus()
 </m:if>
}
</script>

</head>

<body onLoad='OnLoad()'>
<div align="center" >

<table id="menu" dir="<m:out expr='$$^%W1DIR' />" width="99%" border="0" >
<m:if expr='+$$GET^%W1PRM("PSW")=0' > 
  <tr> 
   <td width="15%"><m:out expr='$$^%W1DICT("PASSWORD")' />&nbsp;<input type="password" id="pswid" name="psw" size="8" onKeyPress="if (event.keyCode ===13 ) {ShowHead();Delay()}" ></td>
   <td><m:exec expr='D ROUNDBUT^%W1JS("pswsbm",$$^%W1DICT("SUBMIT"),"ShowHead()","color:green","wh,22")' /></td>
  </tr> 
</m:if>

<m:if expr='$$GET^%W1PRM("PSW")' > 
 <tr>
   <td><m:exec expr='S EEFROM="W3TABLES" N W3BOR S W3BOR="" D SELNAME^W3ORDLS(+$G(%ARG("MSDR")))' /></td>

   <td style="color:<m:out expr='$$BGHD^W3CSS($$COLOR^W3CSS)' />;font-size:<m:out expr='$$^W3FSZ' />;cursor:pointer;width:10%" valign="top" >
    <m:out expr='$$^%W1DICT("ITEMS")' />
   </td>

   <td>&nbsp;|&nbsp;</td>


   <td style="color:<m:out expr='$$BGHD^W3CSS($$COLOR^W3CSS)' />;font-size:<m:out expr='$$^W3FSZ' />;cursor:pointer;width:10%" valign="top" >
    <m:out expr='$$^%W1DICT("CUSTOMERS")' />
   </td>

   <td>&nbsp;|&nbsp;</td>

   <td style="color:<m:out expr='$$BGHD^W3CSS($$COLOR^W3CSS)' />;font-size:<m:out expr='$$^W3FSZ' />;cursor:pointer;width:10%" valign="top" >
    <m:out expr='$$^%W1DICT("CITIESANDDISTRICTSTABLE")' />
   </td>
  
   <td>&nbsp;|&nbsp;</td>

   <td style="color:<m:out expr='$$BGHD^W3CSS($$COLOR^W3CSS)' />;font-size:<m:out expr='$$^W3FSZ' />;cursor:pointer;width:10%" valign="top" >
    <m:out expr='$$^%W1DICT("MISCTABLES")' />
   </td>

   <td>&nbsp;|&nbsp;</td>

   <td style="color:<m:out expr='$$BGHD^W3CSS($$COLOR^W3CSS)' />;font-size:<m:out expr='$$^W3FSZ' />;cursor:pointer;width:10%" valign="top" onClick="Back()">
    <m:out expr='$$^%W1DICT("TOMAINMENU")' />
   </td>

 </tr>

 <tr>
   <td>&nbsp;</td>

   <td><select id="items" onChange="ToItems()">
       <option><m:out expr='$$^%W1DICT("CHOICEOPTION")' /></option>
       <option><m:out expr='$$^%W1DICT("ITEMSTABLE")' /></option>
       <option><m:out expr='$$^%W1DICT("ITEMSGROUPTABLE")' /></option>
       <option><m:out expr='$$^%W1DICT("GROUPITEMSTABLE")' /></option>
       <option><m:out expr='$$^%W1DICT("ITEMSGROUPORDERING")' /></option>
       <option><m:out expr='$$^%W1DICT("ITEMSORDERING")' /></option>
       <option><m:out expr='$$^%W1DICT("ITEMADDSTABLE")' /></option>
       <option><m:out expr='$$^%W1DICT("SETITEMSTABLE")' /></option>
       <option><m:out expr='$$^%W1DICT("LUNCHSETSTABLE")' /></option>
      </select>
   </td>

   <td>&nbsp;</td>

   <td><select id="customers" onChange="ToCustomers()">
       <option><m:out expr='$$^%W1DICT("CHOICEOPTION")' /></option>
       <option><m:out expr='$$^%W1DICT("CREDITANDSERVISTABLE")' /></option>
      </select>
   </td>

   <td>&nbsp;</td>

   <td><select id="cities" onChange="ToCitiesTable()">
       <option><m:out expr='$$^%W1DICT("CHOICEOPTION")' /></option>
       <option><m:out expr='$$^%W1DICT("CITIESTABLE")' /></option>
       <option><m:out expr='$$^%W1DICT("CITYDISTRICTSTABLE")' /></option>
       <option><m:out expr='$$^%W1DICT("DISTRICTSTREETSTABLE")' /></option>
      </select>
   </td>

   <td>&nbsp;</td>

   <td><select id="misc" onChange="ToMiscTables()">
       <option><m:out expr='$$^%W1DICT("CHOICEOPTION")' /></option>
       <option><m:out expr='$$^%W1DICT("MESSAGESTABLE")' /></option>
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


