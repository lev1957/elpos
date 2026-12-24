<html>
<!-- -------------------- w3rcvhd.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='I $P($H,",",2)-$P($G(^[$$^W3MAIN]TMPPSW(JB)),";",2)>10 K ^[$$^W3MAIN]TMPPSW(JB)' />
<m:exec expr='D ^%W1ARG,^W3CSS D PUT^%W1PRM("REM",$G(%REM,"UNKNOWN"))' />
<m:if expr='$L($G(MSD))' > 
 <m:exec expr='D PUT^%W1PRM("MSD",MSD)' />
</m:if>

<%@ include file="w3dhtml.jsp" %>
<script>

<%@ include file="w1proc.jsp" %>

var cnt=0
var cnt1=0 
var sec=0 

function AddCnt()
{
 cnt=cnt+1
 return cnt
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
 custv=U2L(cust.value)+""
 noIfrHide=0;
 var fr=document.getElementById("ifr")
 fr.src="w3cust.jsp?JB="+jb+"&LKH="+custv+"&CNT="+AddCnt()
 //alert("src="+fr.src)
 fr.style.left=200
 fr.style.width="350px"
 fr.style.height="120px"
 fr.style.top="2px"
 fr.style.backgroundColor="white"
 fr.style.visibility="visible"

}

function Back2Psw()
{
 parent.location.replace("w3menu.jsp?JB=<m:out expr='$G(%ARG("JB"))' />&MSD=<m:out expr='$$GET^%W1PRM("MSD")' />&FULLWIN=1&PR800=<m:out expr='+$$GET^%W1PRM("PR800")' />&CODE=<m:out expr='$G(%ARG("CODE"))' />")
}

function Back2Memb()
{
 Back2Psw()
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
   <m:if expr='$L($G(%ARG("CODE")))>0' >
       return 1
   </m:if>
   var psw=Password()
   if ( psw === null || psw === undefined) { return 0;}
   if ( psw === '') return 0.1
   var pswsis='<m:out expr='$$PSW^W3PRM' />'
   //alert("psw="+psw+"  pswsis="+pswsis)
   if ( psw !== pswsis ) return 0.2
   var a=<m:serverExec expr='S ^[$$^W3MAIN]TMPPSW(JB)=PSW_";"_$P($H,",",2) W 1' varName='PSW' varValue='psw' />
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

function GetCity()
{ 
 var city=document.getElementById("selcity");
 if (city==null || city == undefined) return ""; 
 return city.options[city.selectedIndex].value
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

var tOut 
function ShowList()
{
 cnt1=cnt1+1
 clearTimeout(tOut)
 SbmRadio()
 tOut=setTimeout(function(){ShowList()},120000)
}

var tmload,a,to
tmload=0
delay=60000

function SbmRadio()
{
   tmload1=<m:out expr='$P($H,",",2)' />

   a="ok"; if (tmload1-tmload>29) {tmload=tmload1}
   if ( CheckPassword() === 0) return ;
   if ( CheckPassword() <1 )
    { MsgA("PSWINVALID") ; PswFocus(); return ;}

   if ( DatVld("MEDAT")===false ) return ; 
   if ( DatVld("ADDAT")===false ) return ; 
   radio=document.getElementsByName("sbm");
   var kindord
   for (var i=0; i<radio.length ; i++ ) 
   {
     if (radio[i].checked)
     {
      //alert("i="+i+"  MEDAT="+Dt("MEDAT")+"  ADDAT="+Dt("ADDAT"))
      var prm="";
      <m:if expr="$$NOCODE^W3ORDLS" > 
         if (i==0) { kindord=1}
         if (i==1) { kindord=4}
      </m:if>
      <m:if expr="'$$NOCODE^W3ORDLS" > 
         kindord=+i+1
      </m:if>
      //alert("kindord="+kindord)
      to="w3rcvord.jsp?JB=<m:out expr='$G(%ARG("JB"))' />&PC="+kindord+"&MEDAT="+Dt("MEDAT")+"&ADDAT="+Dt("ADDAT")+"&CODE=<m:out expr='$G(%ARG("CODE"))' />&SUGT=<m:out expr='$G(%ARG("SUGT"))' />"+prm
      //alert("to="+to)
      parent.ord.location.replace(to)
      return
     }
   }  
   // a=setTimeout("SbmRadio()",delay)
} 

function SetAuto(el)
{
 var a
 if (el.checked) { a=1 }
 else {a=0 }
 setCookie("AUTOPRINT",a,30)
}

function OnLoad()
{
 <m:if expr='$$NOCODE^W3ORDLS' >
  var ap=getCookie("AUTOPRINT")
  if (ap==null || ap == undefined) ap=0
  //alert("ap="+ap)
  var apel=parent.hd.document.getElementById("autoprint")
  if (apel) 
  {
   if (ap ==="1") apel.checked=true
   else apel.checked=false
  }
 </m:if>
 
 //alert("JB=<m:out expr='$G(JB)' />")
 <m:if expr='$$NOCODE^W3ORDLS=0' >
  ShowList() ; return;
 </m:if>

 PswFocus()
}

</script>
</head>

<body onLoad='OnLoad()' onClick='NoVib()'>

 <div align="center">

 <m:if expr='$L($G(MSD))' >
  <table class="hdvw" style="font-size:<m:out expr='$$^W3FSZ(16)' />" width="100%" border="1">
  <tr>
   <td dir="<m:out expr="$$^%W1DIR" />">

    <m:exec expr='D PUT^%W3DEB("W3RCVHD","MSD=MSD")' />
    <m:if expr='$$NOCODE^W3ORDLS&(+$$GET^%W1PRM("PR800")=0)' >
     <span style="color:white"><m:out expr='$$H2U^%L1FRM($$^W3MSDG(MSD))' /> : </span>
     <m:out expr='$$^%W1DICT("ORDERRECEIVE")' />
    </m:if> 

    <m:if expr="'$$NOCODE^W3ORDLS" >
     <m:if expr='$G(CODE)' >
      <span style="color:white"><m:out expr='$$H2U^%L1FRM($$LKH^W3L(CODE))' /> : </span>
     </m:if>
     <m:out expr='$$^%W1DICT("ORDERLIST")' />
    </m:if> 

   </td>
  </tr>
  </table>
 </m:if>

 <table dir="<m:out expr="$$^%W1DIR" />" border="0" width="100%" style="font-size:<m:out expr='$$^W3FSZ(12)' />">
   <tr>

     <m:if expr="'$$NOCODE^W3ORDLS" > 

       <m:if expr='$$^%W1LNG="H"' >
        <td dir="LTR"><m:exec expr='S %W1DAT("ALIGN")="left" D ^%W1DAT("MEDAT",$H-100,$$^%W1DICT("FROMDATE"))' /> </td>
        <td dir="LTR"><m:exec expr='S %W1DAT("ALIGN")="left" D ^%W1DAT("ADDAT",+$H+30,$$^%W1DICT("UNTILDATE"))' /> </td>
       </m:if>

       <m:if expr='($$^%W1LNG="H")=0' >
        <td dir="LTR" width="180px" ><m:exec expr='S %W1DAT("ALIGN")="left" W $$^%W1DICT("FROMDATE")_"&nbsp;" D ^%W1DAT("MEDAT",+$H-100,"")' /> </td>
        <td dir="LTR" width="160px" ><m:exec expr='S %W1DAT("ALIGN")="left" W $$^%W1DICT("UNTILDATE")_"&nbsp;" D ^%W1DAT("ADDAT",+$H+30,"")' /> </td>
        <td dir="LTR" width="100px" >&nbsp; </td>
       </m:if>

     </m:if>

     <m:if expr="$$NOCODE^W3ORDLS" > 
      <td width="15%"><m:out expr='$$^%W1DICT("PASSWORD")' />&nbsp;<input type="password" id="pswid" name="psw" size="8" onKeyPress="if (event.keyCode ===13 ) {ShowList()}" value="<m:out expr='$P($G(^[$$^W3MAIN]TMPPSW(JB)),";")' />"</td>
      <td><m:exec expr='D ROUNDBUT^%W1JS("pswsbm",$$^%W1DICT("SUBMIT"),"clearTimeout(tOut);ShowList()","color:green","wh,22")' /></td>
     </m:if>

     <td><m:out expr='$$^%W1DICT("WAITING")' /><input type="radio" id="waiting" name="sbm" onClick="clearTimeout(tOut);ShowList()" class="radiorcv"></td>

     <m:if expr="'$$NOCODE^W3ORDLS" > 
      <td><m:out expr='$$^%W1DICT("SBM")' /><input type="radio" id="sbm" name="sbm" onClick="clearTimeout(tOut);ShowList()" class="radiorcv"></td>
      <td><m:out expr='$$^%W1DICT("SBMNO")' /><input type="radio" id="nosbm" name="sbm" onClick="clearTimeout(tOut);ShowList()" class="radiorcv"></td>
     </m:if>

     <td><m:out expr='$$^%W1DICT("SBMALL")' /><input type="radio" id="all" name="sbm" onClick="clearTimeout(tOut);ShowList()" class="radiorcv" ></td>

   <m:if expr="$$NOCODE^W3ORDLS" > 
      <td><m:out expr='$$^%W1DICT("AUTOPRINT")' /><input type="checkbox" id="autoprint" onClick="SetAuto(this)" /> </td>
      <td dir="LTR""><m:exec expr='D ^%W1DAT("MEDAT",+$H,$$^%W1DICT("FROMDATE"))' /> </td>
      <td dir="LTR"><m:exec expr='D ^%W1DAT("ADDAT",+$H+1,$$^%W1DICT("UNTILDATE"))' /> </td>
   </m:if>

   <m:if expr="'$$NOCODE^W3ORDLS" > 
    <td><m:exec expr='D ROUNDBUT^%W1JS("pswsbm",$$^%W1DICT("SUBMIT"),"ShowList()","color:green","wh,22")' /></td>
    <td><m:exec expr='D ROUNDBUT^%W1JS("backid",$$^%W1DICT("BACK"),"Back2Memb()","color:red","wh,22")' /></td>
   </m:if>
   </tr> 

  </table>
 </div>
 <iframe name="cwindow" id="ifr" class="ifr"></iframe>
 <script>
  var rd=document.getElementById("all").checked=true;
 <m:if expr='$G(%ARG("SUGT"))=""' >
  DatDisable("MEDAT"); DatDisable("ADDAT");
 </m:if>
 </script>
</m:session>
</body>
</html>


