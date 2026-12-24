<html>
<!-- ------------------- w4tnbemvmsg.jsp --------------- -->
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
 var prm="w4tnbemvmsg.WaitAns"
 var er=<m:serverExec expr='N A S A=$$GET^%W1PRM("TNBEMVER") S:A="" A="<PUSTO>" W A' varName='PRM' varValue='prm' />
 //alert("w4tnbmsg.WaitAns.er="+er)

 if ( er == '<PUSTO>' ) er ='UNDEF'

 if ( er.indexOf("UNDEF") > -1 && shca > 90 ) er="-28*NOANSWER"

 if ( er.indexOf("UNDEF") > -1 )
 {
   shca=shca+1
   if ( shca%2 == 0 )
   {
    GetId("timetnb").innerHTML=(shca/2)+""
   }

   wa=setTimeout("WaitAns()",500)
 }
 else 
  {
    clearTimeout(wa)
    var tnbbg=parent.document.getElementById('tnbbg')
    if ( tnbbg !== null && tnbbg !== undefined )
    {
     tnbbg.style.visibility='hidden'
    } 
    //alert("w4tnbemv.er="+er)
    var msg=ParseTxt(er,"*",2,200)

    er=ParseTxt(er,"*",1,1)
    if ( er == "126" ) msg="ACTIONCANCELLED"
    if ( er == "0" ) msg="OK"
    if ( +er == -28 ) msg="NOANSWER"

    if ( !isNaN(er) && msg.length < 2)
    {
       msg="!ERROR "+er
    }

    msg=unescape(msg)
    //alert("msg0="+msg)
    if ( msg.substr(0,1) !== "!" )
    {
      msg=Txt4Msg(msg)
    }
    //alert("msg="+msg)
    var proc="parent.MsgTnbClose('<m:out expr='$S($G(%ARG("DEL")):1,1:0)' />')"

    var STYLE="<m:out expr='$$FONTFM^W4CSS1' />;font-size:<m:out expr='$$^W3FSZ(12)' />;font-weight:bold"
    msg='<br><br><br><br><span style="'+STYLE+'" >'+msg+'</span>'
    msg=msg+'<br><br><br>'
    msg=msg+'<input type="button" style="width:<m:out expr='$$^W4KF(70)' />px;height:<m:out expr='$$^W4KF(50)' />px;'+STYLE+'" value="Close" onClick="'+proc+'" />'
    //alert("msg="+msg)
    document.getElementById("divid").innerHTML=msg

    var dly=4000
    if ( msg == "OK" ) dly=2000
    setTimeout(proc,dly)
  }
}

function Cancel()
{
 parent.MsgTnbClose('<m:out expr='$S($G(%ARG("DEL")):"1",1:0)' />')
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
 <span style="font-size:<m:out expr='$$^W3FSZ(12)_";"_$$FONTFM^W3CSS' />;font-weight:bold" ><m:out expr='$$^%W1DICT("WAITCIBCARDTEST")' /></span> 
<br><br> 
 <span id="timetnb" style="font-size:<m:out expr='$$^W3FSZ(18)_";"_$$FONTFM^W3CSS' />;font-weight:bold;color:brown" ></span> 
</div>

</body>
</m:session>
</html>



























