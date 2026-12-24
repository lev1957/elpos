<html>
<!-- -------------------- wcsetup.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='D ^%W1ARG,^W3CSS' />

<script>

<%@ include file="w1proc.jsp" %>

function Save()
{
   var Tbl=GetId("TblPrm")
   var prm="wcsetup.Submit;"+CrTblPrm(Tbl)
   var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D PUT^WCSETUP(PRM) W 1' varName='PRM' varValue='prm' />  
}

function Submit()
{
   Save()
   Back()
} 

function Setup()
{
  if ( GetPrm("prm") )
   {
    if ( GetPrm("msg"))
     {
      if ( GetPrm("rep"))
      {
       if ( GetPrm("cmp")) {}
      }
     }
   }

  Back()
}

function GetPrm(ind)
{
   var Tbl=GetId("TblPrm")
   var prm="wcsetup.GetPrm;"+ind
   
   var hd=<m:serverExec expr='S PRM=$$FUNC^%UCASE($$^W4PRMSRV(PRM)) W $$CLWEB^%L1FRM($$^%W1DICT("RCV"_PRM_"FILE"))' varName='PRM' varValue='prm' />
   //alert("hd="+hd)

   GetId("msg"+ind).innerHTML=unescape(hd)

   var prm="wcsetup.Setup2;"+ind
   var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$GETPRM^WCSETUP(PRM)' varName='PRM' varValue='prm' />  
   //alert("ind="+ind+"  a="+a)
   if ( +a == 2 )
    {
     GetId("er"+ind).innerHTML='<m:out expr='$$^%W1DICT("FILERCVSUCCESS")' />'
     GetId("er"+ind).style.color="green"
     return true
    }
   else
    {
     var txt=ParseTxt(a,"::",2,20)
     txt=unescape(txt)
     GetId("res"+ind).innerHTML=txt
     GetId("res"+ind).style.color="darkblue"
     GetId("er"+ind).style.color="red"
     GetId("er"+ind).innerHTML='<m:out expr='$$^%W1DICT("FILERCVERROR")' />'
     return false
    }
} 

function Back()
{
 BackHref("HRFB",self)
} 

function Find(idel,glb)
{
 //alert("el="+el)
 noIfrHide=0;
 var elv=ClrVl(idel)

 var fr=document.getElementById("ifr")

 var to="w4find.jsp?JB="+GetJB()+"&FIND="+elv+"&ID="+idel+"&GL=LKH"
 //alert("to="+to) 
 fr.src=to

 fr.style.left="210px"
 fr.style.width="300px"
 fr.style.height="280px"
 fr.style.top="280px"

 fr.style.backgroundColor="white"
 fr.style.visibility="visible"
}

function OnLoad()
{
}

</script>
</head>

<body onLoad='OnLoad()' >

 <div align="center">
  <m:exec expr='D ^%W1HD("CIBUSPARAMETERS")' />

  <m:exec expr='D ^%W1FREPA("WCSETUP")' />
  <br />
  <table width="20%" dir="<m:out expr='$$^%W1DIR' />" >
    <tr>
      <td><m:exec expr='D ROUNDBUT^%W1JS("sbm",$$^%W1DICT("SUBMIT"),"Submit()","color:green","wh,22")' /></td>
      <td><m:exec expr='D ROUNDBUT^%W1JS("setup",$$^%W1DICT("SETUP"),"Setup()","color:blue","wh,22")' /></td>
      <td><m:exec expr='D ROUNDBUT^%W1JS("backid",$$^%W1DICT("BACK"),"Back()","color:red","wh,22")' /></td>
   </tr> 
  </table>
 </div>

 <br >
 <br >

 <div align="center" >
  <table id="tblmsg" dir="<m:out expr='$$^%W1DIR' />" style="text-align:center;font-weight:bold;font-size:12pt" > 

   <tr>
    <td id="msgprm" >
    </td>
   </tr>

   <tr>
    <td id="resprm">
    </td>
   </tr>

   <tr>
    <td id="erprm">
    </td>
   </tr>

   <tr>
    <td> &nbsp;
    </td>
   </tr>

   <tr>
    <td id="msgmsg" >
    </td>
   </tr>

   <tr>
    <td id="resmsg">
    </td>
   </tr>

   <tr>
    <td id="ermsg">
    </td>
   </tr>

   <tr>
    <td> &nbsp;
    </td>
   </tr>


   <tr>
    <td id="msgrep" >
    </td>
   </tr>

   <tr>
    <td id="resrep">
    </td>
   </tr>

   <tr>
    <td id="errep">
    </td>
   </tr>

   <tr>
    <td> &nbsp;
    </td>
   </tr>


   <tr>
    <td id="msgcmp">
    </td>
   </tr>

   <tr>
    <td id="rescmp">
    </td>
   </tr>

   <tr>
    <td id="ercmp">
    </td>
   </tr>
  </table>
 </div>

 <iframe name="cwindow" id="ifr" class="ifr"></iframe>
</m:session>
</body>
</html>


















































































































































































