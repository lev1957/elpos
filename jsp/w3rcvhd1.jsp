<html>
<!-- -------------------- w3rcvhd.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<m:exec expr="D ^W3CSS" />

<%@ include file="w3dhtml.jsp" %>
<script>

<%@ include file="w1proc.jsp" %>

function Back2Psw()
{
 // parent.location.replace("w3psw.jsp?MSD=<m:out expr='$$GET^%W1PRM("MSD")' />&FULLWIN=1' />")
 parent.location.replace("w3enter.jsp?MSD=<m:out expr='$$GET^%W1PRM("MSD")' />&FULLWIN=1' />")
}

function Back2Memb()
{
 var prm="<m:out expr='$$GET^%W1PRM("PRM")' />" 
 if (prm==="") { Back2Psw();return;}
 if (prm.indexOf("UNDEF")>-1) { Back2Psw();return;}

 //parent.location.replace("w3submit.jsp?JB=<m:out expr='$G(%ARG("JB"))' />&PRM="+prm+"&FULLWIN=1' />")
 parent.location.replace("w3member.jsp?JB=<m:out expr='$G(%ARG("JB"))' />&FULLWIN=1' />")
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
   if ( psw !== pswsis ) return 0.2
   return 1
}

function PswFocus()
{
 var p=document.getElementById("pswid")
 if (p===null) return ;
 if (p===undefined) return ;
 p.select(); p.focus();
}

var tOut 
function ShowList()
{
 SbmRadio()
 clearTimeout(tOut)
 tOut=setTimeout(function(){ShowList()},180000)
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

   for (var i=0; i<radio.length ; i++ ) 
   {
     if (radio[i].checked)
     {
      //alert("i="+i+"  MEDAT="+Dt("MEDAT")+"  ADDAT="+Dt("ADDAT"))
      <m:if expr='$L($G(%ARG("CODE")))=0' >
        if (i===0)
         { if (+Dt("MEDAT") !== <m:out expr="+$H" /> )
            {
              // Msg("NOTTODAY")
            }
           if (+Dt("ADDAT") !== <m:out expr="+$H" /> )
            {
              // Msg("NOTTODAY")
            }
         }
      </m:if>
      to="w3rcvord.jsp?JB=<m:out expr='$G(%ARG("JB"))' />&PC="+(+i+1)+"&MEDAT="+Dt("MEDAT")+"&ADDAT="+Dt("ADDAT")+"&CODE=<m:out expr='$G(%ARG("CODE"))' />"
      parent.ord.location.replace(to)
      return
     }
   }  
   //a=setTimeout("SbmRadio()",delay)
} 

function Dt(DatId)
{
 var dat=Dat(DatId)+"";
 //alert("Dt: dat="+dat+" jb=<m:out expr='$G(JB)' />")
 var a=<m:serverExec expr="W $$^%L1DC(DAT,3)" varName="DAT" varValue="dat" />
 //alert("a="+a)
 return a
}


function OnLoad()
{
 PswFocus()
}

</script>
</head>

<body onLoad='OnLoad()'>

 <m:exec expr="D ^%W1ARG" />

 <div align="center">
 <table class="hdvw" width="100%" border="1">
 <tr>
  <td dir="<m:out expr="$$^%W1DIR" />">

   <m:if expr='$G(MSD)' >

    <m:exec expr='D PUT^%W3DEB("W3RCVHD","MSD=MSD")' />
    <m:if expr="$$NOCODE^W3ORDLS" >
     <span style="color:white"><m:out expr='$$H2U^%L1FRM($$^W3MSDG(MSD))' /> : </span>
     <m:out expr='$$^%W1DICT("ORDERRECEIVE")' />
    </m:if> 

    <m:if expr="'$$NOCODE^W3ORDLS" >
     <span style="color:white"><m:out expr='$$H2U^%L1FRM($$LKH^W4L(CODE))' /> : </span>
     <m:out expr='$$^%W1DICT("ORDERLIST")' />
    </m:if> 

   </m:if>

  </td>
 </tr>
 </table>

 <table dir="<m:out expr="$$^%W1DIR" />" border=0 width="100%" >
   <tr>

     <m:if expr="'$$NOCODE^W3ORDLS" > 
       <m:if expr='$$^%W1LNG="H"' >
        <td dir="LTR"><m:exec expr='S %W1DAT("ALIGN")="left" D ^%W1DAT("MEDAT",+$H,$$^%W1DICT("FROMDATE"))' /> </td>
        <td dir="LTR"><m:exec expr='S %W1DAT("ALIGN")="left" D ^%W1DAT("ADDAT",+$H,$$^%W1DICT("UNTILDATE"))' /> </td>
       </m:if>
       <m:if expr='($$^%W1LNG="H")=0' >
        <td dir="LTR"><m:exec expr='S %W1DAT("ALIGN")="left" W $$^%W1DICT("FROMDATE")_"&nbsp;" D ^%W1DAT("MEDAT",+$H,"")' /> </td>
        <td dir="LTR"><m:exec expr='S %W1DAT("ALIGN")="left" W $$^%W1DICT("UNTILDATE")_"&nbsp;" D ^%W1DAT("ADDAT",+$H,"")' /> </td>
       </m:if>
     </m:if>

     <m:if expr="$$NOCODE^W3ORDLS" > 
      <td><m:out expr='$$^%W1DICT("PASSWORD")' />&nbsp;<input type="password" id="pswid" name="psw" style="width:100" onKeyPress="if (event.keyCode ===13 ) {ShowList()}" >
      <input type="button" id="pswsbm" name="pswsbm" value="<m:out expr='$$^%W1DICT("SUBM")' />" style="color:green" onClick="clearTimeout(tOut);ShowList()" /></td>
     </m:if>

     <td><m:out expr='$$^%W1DICT("WAITING")' /><input type="radio" id="waiting" name="sbm" onClick="clearTimeout(tOut);ShowList()" class="radiorcv"></td>
     <td><m:out expr='$$^%W1DICT("SBM")' /><input type="radio" id="sbm" name="sbm" onClick="clearTimeout(tOut);ShowList()" class="radiorcv"></td>
     <td><m:out expr='$$^%W1DICT("SBMNO")' /><input type="radio" id="nosbm" name="sbm" onClick="clearTimeout(tOut);ShowList()" class="radiorcv"></td>
     <td><m:out expr='$$^%W1DICT("SBMALL")' /><input type="radio" id="all" name="sbm" onClick="clearTimeout(tOut);ShowList()" class="radiorcv" ></td>

     <m:if expr="$$NOCODE^W3ORDLS" > 
      <td dir="LTR"><m:exec expr='D ^%W1DAT("MEDAT",+$H,$$^%W1DICT("FROMDATE"))' /> </td>
      <td dir="LTR"><m:exec expr='D ^%W1DAT("ADDAT",+$H+30,$$^%W1DICT("UNTILDATE"))' /> </td>
     </m:if>
     <m:if expr="'$$NOCODE^W3ORDLS" > 
       <td><input type="button" id="pswsbm" name="pswsbm" value="<m:out expr='$$^%W1DICT("SUBM")' />" style="color:green" onClick="ShowList()" /></td>
       <td><input type="button" id="backid" name="back" value="<m:out expr='$$^%W1DICT("BACK")' />" style="color:red" onClick="Back2Memb()" /></td>
     </m:if>
   </tr> 
 </table>
 </div>
 <script>
  var rd=document.getElementById("all").checked=true;
  //DatDisable("MEDAT"); DatDisable("ADDAT");
 </script>
</m:session>
</body>
</html>


















































































































































































