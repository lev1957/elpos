<html>
<!-- ------------------- w4cshemvmsg.jsp --------------- -->
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='D ^%W1ARG' />
<head>
<script>

<%@ include file="w1procg.jsp" %>

var wa
var shca=0

function WaitAns()
{
 var prm="w4cshemvmsg.WaitAns"
 var er=<m:serverExec expr='N A S A=$$GETP^%W1PRM("KCER") S:A="" A="<PUSTO>" W A' varName='PRM' varValue='prm' />
 //console.log("w4cshemvmsg.WaitAns.er="+er)

 if ( er == '<PUSTO>' ) er ='UNDEF'

 if ( er.indexOf("UNDEF") > -1 && shca > 180 ) er="-28*NOANSWER"

 if ( er.indexOf("UNDEF") > -1 )
 {
   shca=shca+1
   if ( shca%2 == 0 )
   {
    GetId("timecsh").innerHTML=(shca/2)+"" // -- seconds
   }

   wa=setTimeout("WaitAns()",500)
 }

 else // ------------------ final message
 {
    clearTimeout(wa)
    var cshbg=parent.document.getElementById('cshbg')
    if ( cshbg !== null && cshbg !== undefined )
    {
     cshbg.style.visibility='hidden'
    } 

    //console.log("w4cshemvmsg.er0="+er)
    var msg=ParseTxt(er,"*",2,200)

    er=ParseTxt(er,"*",1,1)
    //alert("er="+er+" msg="+msg)

    if ( er == "126" ) msg="ACTIONCANCELLED"
    if ( er == "0" ) msg="OK"
    if ( +er == -28 ) msg="NOANSWER"

    if ( !isNaN(er) && er !== "KCCD" && er !== "KCQR" && msg.length<2 )
    {
       msg="!ERROR "+er
    }

    msg=unescape(msg)
    //alert("w4cshemvmsg.msg0="+msg)
    if ( msg.substr(0,1) !== "!" && er !== "KCCD" && er !== "KCQR" )
    {
      msg=Txt4Msg(msg,er)
    }
   
    //var proc="parent.MsgCshClose(\'<m:out expr='$S($G(%ARG("CNC")):1,1:0)' />\')"

    var proc="parent.MsgCshClose(\'1\')"

    if ( er == "KCCD" || er == "KCQR" ) // -- Tell code to Buyer
    {
      msg=msg.substr(0,5)
      msg=Txt4Msg(er+"MSG",msg)
      //proc="parent.Wait4EnterCshCode('"+er+"')"
      parent.Wait4EnterCshCode(er,"",msg)
    }

    //alert("msg="+msg)

    var STYLE="<m:out expr='$$FONTFM^W4CSS1' />;font-size:<m:out expr='$$^W3FSZ(12)' />;font-weight:bold"

    <m:if expr='$G(%ARG("CNC"))' >
     STYLE=STYLE+";color:red"
    </m:if>

    msg='<br><br><br><br><span style="'+STYLE+'" >'+msg+'</span>'
    msg=msg+'<br><br><br>'

    msg=msg+'<input type="button" style="width:<m:out expr='$$^W4KF(70)' />px;height:<m:out expr='$$^W4KF(50)' />px;" '
     msg=msg+' value="Close" onClick="'+proc+'"'
    msg=msg+' >'

    //alert("msg="+msg)
    document.getElementById("divid").innerHTML=msg

    var prm="w4cshemvmsg.WaitAns"
    var a=<m:serverExec expr='D KILL^%W1PRM("KCER") W 1' varName='PRM' varValue='prm' />

    if ( er == "KCCD" )
    {
      var el=GetId("paykbmsg",parent.parent.kb)
      if (el) el.innerHTML="<m:out expr='$$^%W1DICT("WAIT4ENTERCODE")' />"
      setTimeout('WaitAns()',500)
      return 
    }

    if ( er == "KCQR" )
    {
      var el=GetId("paykbmsg",parent.parent.kb)
      if (el) el.innerHTML="<m:out expr='$$^%W1DICT("WAIT4ENTERQRCODE")' />"
      setTimeout('WaitAns()',500)
      return 
    }

    var dly=4000
    if ( msg == "OK" ) dly=2000
    setTimeout(proc,dly)
  }
}

function Cancel()
{
 parent.MsgCshClose('<m:out expr='$S($G(%ARG("CNC")):"1",1:0)' />')
}

function OnLoad()
{
 WaitAns() 
}
</script>
</head>

<body bgcolor="yellow" onLoad="OnLoad()">

<div id="divid" dir="<m:out expr='$$^%W1DIR' />" align="center">
<br /><br /><br />
<span style="color:red;font-size:<m:out expr='$$^W3FSZ(12)_";"_$$FONTFM^W3CSS' />;font-weight:bold" ><m:out expr='$$^%W1DICT("WAIT")' /></span> 
<br><br> 
<m:if expr='$L($G(%ARG("TXT")))'>
 <span style="font-size:<m:out expr='$$^W3FSZ(12)_";"_$$FONTFM^W3CSS' />;font-weight:bold" ><m:out expr='$$^%W1DICT(%ARG("TXT"))' /></span>
</m:if>
<br><br> 
 <span id="timecsh" style="font-size:<m:out expr='$$^W3FSZ(18)_";"_$$FONTFM^W3CSS' />;font-weight:bold;color:brown" ></span> 

 <br><br><br><br> 
 <button style="color:red;font-size:<m:out expr='$$^W3FSZ(14)' />;width:<m:out expr='$$^W4KF(70)' />px;height:<m:out expr='$$^W4KF(50)' />px;"
     onClick="parent.MsgCshClose('1')"
 > 
     <m:out expr='$$^%W1DICT("CANCEL")' />   
 </button>

</div>

</body>
</m:session>
</html>



























