<html>
<!-- --------------------- W3ORDSTHD.JSP ------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<m:exec expr='D ^W3CSS' />
<%@ include file="w3dhtml.jsp" %>
<script>

<%@ include file="w1proc.jsp" %>

function Back2Ent()
{
 parent.location.replace("w3guest.jsp?JB=<m:out expr='$G(%ARG("JB"))' />&MSD=<m:out expr='$G(%ARG("MSD"))' />&FULLWIN=1' />")
}


function ShowStat()
{
 //var ordnmb=document.getElementById("ordnmbid");
 //var ordv=ordnmb.value;
 var homenmb=document.getElementById("homenmbid");
 if (homenmb===null) {return;}
 if (homenmb===undefined) {return;}
 var homev=homenmb.value;
 var phone=document.getElementById("phonenmbid");
 if (phone===null) return;
 if (phone===undefined) return;
 var phonev=phone.value;
 if (phonev==='') {return;}
 if (homev==='') {return;}
 ;
 //alert("homev="+homev+"  phonev="+phonev)
 var a=<m:serverExec expr='W +$$D^W3L(NMB)' varName='NMB' varValue='phonev' />
 if (a>0)
  { MsgA("PHONEOFMEMBER"); return;}

 homev=homev+"";
 parent.ord.location.replace("w3rcvord.jsp?JB=<m:out expr='$G(%ARG("JB"))' />&PC=4&HOME="+homev+"&PHONE="+phonev);
}

function OrdFocus()
{
 var homenmb=document.getElementById("homenmbid");
 var phoneid=document.getElementById("phonenmbid")
 phoneid.value="<m:out expr='$G(%ARG("USER"))' />"
 homenmb.value="<m:out expr='$G(%ARG("HOME"))' />"
 if (phoneid !== null && phoneid !== undefined)
 { phoneid.focus() }
}
</script>
</head>

<body onLoad="OrdFocus()">
<m:exec expr='D ^%W1ARG S (PHONE,HOME)=""' />
<m:if expr='$G(USER)' >
 <m:exec expr="S PHONE=$$TELB^W3L(USER),HOME=$$BAIT^W3L(USER)" />
</m:if>
 <div align="center">
 <table dir="<m:out expr="$$^%W1DIR" />" border="0" width="60%" >
   <tr>
    <td><m:out expr='$$^%W1DICT("PHONE")' />&nbsp;<input type="text" name="phonenmb" id="phonenmbid" dir="LTR" size="11" maxlength="11" onKeyPress="if (event.keyCode==13) ShowStat()" />
    <td><m:out expr='$$^%W1DICT("HOME")'/>&nbsp;<input type="text" name="homenmb" id="homenmbid" dir="LTR" size="3" maxlength="3" /></td>
    <td>&nbsp;<input type="button" name="pswsbm" id="pswsbm" value="<m:out expr='$$^%W1DICT("SUBMIT")'/>" style="color:green" onClick="ShowStat()" /></td>
    <td>&nbsp;<input type="button" name="back" id="backid" value="<m:out expr='$$^%W1DICT("BACK")'/>" onClick="Back2Ent()" style="color:red" /></td>
   </tr>  
 </table>

<m:exec expr="D ^W3ORDLS($G(PC))" />
</div>
</m:session>
</body>
</html>









































































































