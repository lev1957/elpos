<html>
<!-- -------------------- w3rcvhdr.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='D ^%W1ARG,^W3CSS D PUT^%W1PRM("REM",$G(%REM,"UNKNOWN"))' />

<%@ include file="w3dhtml.jsp" %>
<script>

<%@ include file="w1proc.jsp" %>

var cnt=0
var sec=0 

function Exit()
{
 self.location.replace("w3stam.jsp?JB="+GetJB())
}

function AddCnt()
{
 cnt=cnt+1
 return cnt
}

function MsdR()
{
 return "<m:out expr='$G(%ARG("MSDR"))' />"
}

function Msd()
{
 return "<m:out expr='$G(%ARG("MSD"))' />"
}

function NoVib()
{
 if (noIfrHide===1) return;
 var cust=document.getElementById("custid")
 if (cust===null) return;
 if (cust===undefined) return;
 cust.value=""
 ifrHide("NoVib")
}

function FindCust(jb)
{
 var d=new Date();
 var cursec=d.getSeconds()
 if (cursec==sec) return;
 sec=cursec;
 var cust=document.getElementById("custid")
 if (cust===null) return;
 if (cust===undefined) return;
 if ( !isNaN(cust.value) ) return
 custv=U2L(cust.value)+""
 noIfrHide=0;
 var fr=document.getElementById("ifr")
 fr.src="w3cust.jsp?JB="+jb+"&LKH="+custv+"&CNT="+AddCnt()+"&MSDR="+MsdR()
 //alert("src="+fr.src)
 fr.style.left=0.4*InnerWidth()
 fr.style.width="350px"
 fr.style.height="120px"
 fr.style.top="2px"
 fr.style.backgroundColor="white"
 fr.style.visibility="visible"

}

function ShowHead()
{
 if ( CheckPassword() === 0) return ;
 if ( CheckPassword() <1 )
   { MsgA("PSWINVALID") ; PswFocus(); return ;}

 var to="w3rcvr.jsp?JB="+GetJB()+"&MSDR="+MsdR()+"&MSD="+Msd()+"&MKR=<m:out expr='$G(%ARG("MKR"))' />"
 //alert(to)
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
   <m:if expr='$G(%ARG("MKR"))=2' >
     pswsis='2050'
   </m:if>
   <m:if expr='$G(%ARG("MKR"))=3' >
     pswsis='3060'
   </m:if>
   //alert("psw="+psw+"  pswsis="+pswsis)
   if ( psw !== pswsis ) return 0.2
   var a=<m:serverExec expr='D PUT^%W1PRM("PSW",$P($H,",",2)) W 1' varName='PSW' varValue='psw' />
   return 1
}

function PswFocus()
{
 var p=document.getElementById("pswid")
 if (p===null) return ;
 if (p===undefined) return ;
 p.select(); p.focus();
}

function GetLkh()
{ 
 //var lkh=document.getElementById("selcust");
 //if (lkh==null || lkh == undefined) return ""; 
 //return lkh.options[lkh.selectedIndex].value
 var lkh=document.getElementById("custid");
 if (lkh==null || lkh == undefined) return ""; 
 return lkh.value
}

function GetMainLkh()
{ 
 var lkhr=document.getElementById("selmcust");
 if (lkhr==null || lkhr == undefined) return ""; 
 return lkhr.options[lkhr.selectedIndex].value
}

function GetMkr()
{ 
 <m:if expr='$G(%ARG("MKR"))' >
  return "<m:out expr='%ARG("MKR")' />"
 </m:if>

 var mkr=document.getElementById("selmkr");
 if (mkr==null || mkr == undefined) return ""; 
 return mkr.options[mkr.selectedIndex].value
}

function GetCity()
{ 
 return ClrVl("selcity")

 var city=document.getElementById("selcity");
 if (city==null || city == undefined) return ""; 
 return city.options[city.selectedIndex].value
}

function GetRest()
{ 
 return GetVl("nmid")
}

function GetOrder()
{ 
 var ord=document.getElementById("orderid");
 if (ord==null || ord == undefined) return ""; 
 return ord.value
}

function GetSugT()
{ 
 var sugt=document.getElementById("selsugt");
 if (sugt==null || sugt == undefined) return ""; 
 return sugt.options[sugt.selectedIndex].value
}

function CurDate()
{
 var prm="w3rcvhdr.CurDate"
 var dat=<m:serverExec expr='W +$$GET^%W1PRM("W3ORDLSCURDATE")' varName='PRM' varValue='prm' />
 var tot=<m:serverExec expr='W +$$GET^%W1PRM("TOTALSONLY")' varName='PRM' varValue='prm' />
 //alert("dat="+dat) 
 var el=GetId("curdate")
 if ( el ) el.innerHTML=dat 

 var eltot=GetId("totalsonly")
 if ( eltot )
 {
   if ( +tot>0 ) eltot.checked=true
   else eltot.checked=false
 }
}

var tOut 
function ShowList()
{
 setInterval(CurDate,2000)
 clearTimeout(tOut)


 parent.ord.document.writeln("<div dir='<m:out expr='$$^%W1DIR' />' style='text-align:center;font-size:16pt;<m:out expr='$$FONTFM^W3CSS' />' ><m:out expr='$$^%W1DICT("WAIT")' /><\/div>")

 setTimeout(function(){SbmRadio()},500)

 var medat=GetVl("MEDAT:D")
 var rzn=<m:serverExec expr='W $$^%L1DC(MEDAT,3)-$H' varName='MEDAT' varValue='medat' />
 //console.log("rzn="+rzn) 
 if ( +rzn < -1 ) return
 
 <m:if expr='+$G(%ARG("NET"))=0'>
 tOut=setTimeout(function(){ShowList()},180000)
 </m:if>
}

var tmload,a,to
tmload=0
delay=60000

function SbmRadio()
{
   tmload1=<m:out expr='$P($H,",",2)' />

   a="ok"; if (tmload1-tmload>29) {tmload=tmload1}

   if ( DatVld("MEDAT")===false ) return ; 
   if ( DatVld("ADDAT")===false ) return ; 

   var prm="&MSDR="+MsdR()
   prm=prm+"&LKH="+GetLkh()+"&SUGT="+GetSugT()+"&ORDER="+GetOrder()
   prm=prm+"&LKHR="+GetMainLkh()+"&IR="+GetCity()+"&REST="+GetRest()
   prm=prm+"&MKR="+GetMkr()
   prm=prm+"&DLVFND=<m:out expr='$G(%ARG("DLVFND"))' />"
   prm=prm+"&MESUM="+GetVl("mesum")
   prm=prm+"&ADSUM="+GetVl("adsum")

   var pc=GetVl("sbm")
   var Sort=GetVl("sort")

   to="w3rcvord.jsp?JB=<m:out expr='$G(%ARG("JB"))' />&PC="+pc
   to=to+"&SORT="+Sort
   to=to+"&MEDAT="+Dt("MEDAT")+"&ADDAT="+Dt("ADDAT")+prm
   //alert("to="+to)
   if ( typeof parent.ord.Msgi== 'function' )
{
    parent.ord.MsgI("WAIT")
   }

   setTimeout(function(){parent.ord.location.replace(to)},500)
   return
} 

function SetAuto(el)
{
 var a
 if (el.checked) { a=1 }
 else {a=0 }
 setCookie("AUTOPRINT",a,30)
}

function SetTotals(el)
{
 var prm
 if (el.checked) { prm=1 }
 else {prm=0 }
 prm="w3rcvrhd.SetTotals;"+prm
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D PUT^%W1PRM("TOTALSONLY",PRM) W 1' varName='PRM' varValue='prm' />
}

function Back()
{
 if ( !BackHref("HREFLS",parent) )
 {
  var stam="w3stam.jsp?JB="+GetJB()
  parent.location.replace(stam)
 } 
}

function CheckClick()
{
 var sbm=GetId("subm")
 if ( sbm !== null && sbm !== undefined ) 
 {
  sbm.style.backgroundColor="red"
  sbm.style.color="yellow"
  sbm.style.fontWeight="bold"
 }
}

function OnLoad()
{
 InputClickListener("CLICK"+GetJB(),GetId("TblPrm1"),"CheckClick()") 
 InputClickListener("CLICK"+GetJB(),GetId("TblPrm2"),"CheckClick()") 

 <m:if expr='$$DLVWEB^W4DLVCSR!$$^W4MM!($G(%ARG("SHOW"))=2)!($G(%ARG("SHOW"))=3)' >
  <m:exec expr='D PUT^%W1PRM("PSW",1),PUT^%W1PRM("TOTALSONLY","")' />
  ShowList()
  return
 </m:if>

 <m:if expr='$$GET^%W1PRM("PSW")' >
  //alert("PSWOK")
  var ap=getCookie("AUTOPRINT")
  if (ap==null || ap == undefined) ap=0
  var apel=parent.hd.document.getElementById("autoprint")
  if (apel)
  {
  //alert("ap="+ap)
  if (ap ==="1") apel.checked=true
  else apel.checked=false
  } 
 </m:if>

 <m:if expr='+$$GET^%W1PRM("PSW")=0' >
  PswFocus()
 </m:if>
}

</script>
</head>

<body onLoad='OnLoad()' onClick='NoVib()'>

 <div align="center">

 <m:if expr='$L($G(MSDR))&(+$$GET^%W1PRM("PR800")=0)' >
 <table class="hdvw" style="font-size:<m:out expr='$$^W3FSZ(16)' />" width="100%" border="1">
 <tr>
  <td dir="<m:out expr="$$^%W1DIR" />">

     <m:exec expr='D PUT^%W3DEB("W3RCVHDR","MSDR=MSDR")' />
     <span style="color:<m:out expr='$$FRHD^W3CSS($$COLOR^W3CSS)' />" > <m:out expr='$$H2U^%L1FRM($$NAME^W3MSDR(MSDR))' /> : </span>
     <m:out expr='$$^%W1DICT("ORDERRECEIVE")' />

  </td>
 </tr>
 </table>
 </m:if>

 <table id="TblPrm1" dir="<m:out expr="$$^%W1DIR" />" border="0" width="100%" style="font-size:<m:out expr='$$^W3FSZ(12)' />">
  <m:exec expr='D PUT^%W1PRM("PSW",$P($H,",",2))' />
  <m:if expr='+$$GET^%W1PRM("PSW")=0' >
  <tr> 
   <td width="20%"><m:out expr='$$^%W1DICT("PASSWORD")' />&nbsp;<input type="password" id="pswid" name="psw" size="8" onKeyPress="if (event.keyCode ===13 ) {ShowList()}" ></td>
   <td><m:exec expr='D ROUNDBUT^%W1JS("pswsbm",$$^%W1DICT("SUBMIT"),"ShowHead()","color:green","wh,22")' /></td>
   <td><m:exec expr='D ROUNDBUT^%W1JS("exit",$$^%W1DICT("BACK"),"Exit()","color:red","wh,22")' /></td>
   <td width="60%">&nbsp;</td>
  </tr> 
  </m:if>

  <m:if expr='$$GET^%W1PRM("PSW")' >
   <tr>
     <td><m:exec expr='D SELNAME^W3ORDLS(+$G(%ARG("MSDR")))' /></td>
     <td><select id="sbm" onChange="clearTimeout(tOut);ShowList()" >
         <m:if expr='($$SHOW^W3ORDLS=2)=0'>
          <option value="4"><m:out expr='$$^%W1DICT("SBMALL")' /></option>
         </m:if>
          <option value="1"><m:out expr='$$^%W1DICT("WAITING")' /></option>
          <option value="2"><m:out expr='$$^%W1DICT("SBM")' /></option>
          <option value="3"><m:out expr='$$^%W1DICT("SBMNO")' /></option>
         <m:if expr='$$SHOW^W3ORDLS=2'>
          <option value="4"><m:out expr='$$^%W1DICT("SBMALL")' /></option>
         </m:if>
         </select>
     </td>
     <td><m:out expr='$$^%W1DICT("SORTBY")' />
         <select id="sort" onChange="clearTimeout(tOut);ShowList()" >
          <option value="0"><m:out expr='$$^%W1DICT("ORDSTATUS")' /></option>
          <option value="1"><m:out expr='$$^%W1DICT("ORDERNUMBER")' /></option>
         </select>
     </td>

     <td><m:out expr='$$^%W1DICT("FROMSUM")' />&nbsp;<input type="text" id="mesum" size="7"/></td>
     <td><m:out expr='$$^%W1DICT("UNTILSUM")' />&nbsp;<input type="text" id="adsum" size="7"/></td>

     <td dir="LTR" width="<m:out expr='$S($$1024^W4WDSCR:14,1:14)'/>%"><m:exec expr='S:$$1024^W4WDSCR %W1DAT("OLDDAT")=1 D ^%W1DAT("MEDAT",+$H,$$^%W1DICT("FROMDATE"))' /> </td>
     <td dir="LTR" width="<m:out expr='$S($$1024^W4WDSCR:14,1:16)'/>%"><m:exec expr='S:$$1024^W4WDSCR %W1DAT("OLDDAT")=1,%W1DAT("NOEQ")=1 D ^%W1DAT("ADDAT",+$H+30,$$^%W1DICT("ADDAT"))' /> </td>
   </tr> 
  </table>

  <table id="TblPrm2" dir="<m:out expr='$$^%W1DIR' />" width="100%" style="font-size:<m:out expr='$$^W3FSZ(12)' />"><tr>
   <tr>
      <td>&nbsp;&nbsp;<m:out expr='$$^%W1DICT("ORDER")' />&nbsp;<br /><input type="text" id="orderid" size="9" maxlength="10" /></td>
      <td>&nbsp;&nbsp;<m:out expr='$$^%W1DICT("CUSTOMER")' />&nbsp;<br /><input type="text" id="custid" size="20" maxlength="20" onKeyUp="FindCust(<m:out expr='JB' />)"/>
      <td>&nbsp;&nbsp;<m:out expr='$$^%W1DICT("MAKOR")' />&nbsp;<br /><m:exec expr='D MKR^W3ORDLKH($G(%ARG("MKR")))' /> </td>

      <td>&nbsp;&nbsp;<m:out expr='$$^%W1DICT("KINDOFPAYMENT")' />&nbsp;<br /><m:exec expr='D SUGT^W3ORDLKH' /> </td>
      <td>&nbsp;&nbsp;<m:out expr='$$^%W1DICT("CITY")' />&nbsp;<br /><input type="text" id="selcity" > </td>
     
      <td id="curdate"></td>
     
      <td><m:out expr='$$^%W1DICT("TOTALSONLY")' />
        <br/><input type="checkbox" id="totalsonly"
             <m:if expr='$$GETP^%W1PRM("TOTALSONLY")'>
               checked="checked'
             </m:if>
             onClick="SetTotals(this)" />
      </td>

      <td><br /><m:exec expr='D ROUNDBUT^%W1JS("subm",$$^%W1DICT("GO"),"ShowList()","color:green","wh,22")' /></td>
      <m:if expr='$$^W4DLVCSR>1!$$^W4MM!($G(%ARG("SHOW"))=3)' >

       <td><br /><m:exec expr='D ROUNDBUT^%W1JS("back",$$^%W1DICT("BACK"),"Back()","color:red","wh,22")' /></td>
      </m:if>
   </tr>
  </m:if> <!-- PSW -->
 </table>
 </div>

 <iframe name="cwindow" id="ifr" class="ifr"></iframe>
 <m:if expr='$$GET^%W1PRM("PSW")' >
 </m:if> 
</m:session>
</body>
</html>


















































































































































































