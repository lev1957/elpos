<html>
<!-- ------------------- w4paycamsg.jsp --------------- -->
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
 var prm="w4paycamsg.WaitAns"
 var er=<m:serverExec expr='N A S A=$$GET^%W1PRM("ER") S:A="" A="<PUSTO>" W A' varName='PRM' varValue='prm' />
 //alert("w4paycamsg.WaitAns.er="+er)

 if ( er == '<PUSTO>' ) er =' '

 if ( er.indexOf("UNDEF") > -1 && shca > 180 ) er="NOANSWER;999"

 if ( er.indexOf("UNDEF") > -1 )
 {
   shca=shca+1
   if ( shca%2 == 0 )
   {
    GetId("timeca").innerHTML=(shca/2)+""
   }

   wa=setTimeout("WaitAns()",500)
 }
 else 
  {
    clearTimeout(wa)
    parent.document.getElementById('cabg').style.visibility='hidden'

    var sta=ParseTxt(er,";",2,2)
    prm="w4paycamsg.WaitAns1;"+er
    //alert("prm="+prm)
    msg=<m:serverExec expr='N ER S ER=$$^W4PRMSRV(PRM) N A S A=$$MSG^W4PAYC(ER) S:A="" A="ERROR" W A' varName='PRM' varValue='prm' />
    msg=Trim(msg)
    if ( msg.indexOf("~") > -1 )
    {
     sta=ParseTxt(msg,"~",1,1)
     msg=ParseTxt(msg,"~",2,20)
    }
 
    msg=unescape(msg)
    //alert("sta="+sta+"  msg="+msg+"<BR><BR>")

    if ( sta == '987')  // DOUBLE
    {
     var to="w4yesno.jsp?JB="+GetJB()+"&ASK=DBLCARD&NO=parent.procDialNo()&YES=parent.procDialYes('<m:out expr='$S($G(%ARG("DEL")):"1",1:"0")' />')&TXTYES=SUBMIT&TXTNO=CANCEL"
     self.location.replace(to)
     return
    } // -- end 987 ( double) )

    if (msg == 'Z')
     {
      if (+sta > 0 )
      {
       prm="w4paycamsg.WaitAns2;"+sta
       var a=<m:serverExec expr='N STA S STA=$$^W4PRMSRV(PRM) D CREATE^W4PAY(3,"DOP",+STA) W 1' varName='PRM' varValue='prm' />
       parent.location.replace("w4payvw.jsp?JB="+GetJB()+"&VT=3&VZ=DOP&PRMC="+sta+"&TEL="+ParseTxt(er,";",4,4))
       parent.parent.fn.location.replace("w4paykb.jsp?JB="+GetJB()+"&VT=3&VZ=DOP&PRMC="+sta)
       return
      }
     }

     msg='<br /><span style="font-size:<m:out expr='$$^W3FSZ(12)_";"_$$FONTFM^W3CSS' />;font-weight:bold" >'+msg+'</span> '
     msg=msg+'<br /><br />'

     if ( er !== "DBLCARD" ) 
     {
      msg=msg+'<input type="button" style="width:<m:out expr='$$^W4KF(70)' />px;height:<m:out expr='$$^W4KF(50)' />px" value="Close" onClick="parent.MsgCaClose('+<m:out expr='$S($G(%ARG("DEL")):"1",1:0)' />+')" />'
     }
     else
     {
      msg=msg+'<input type="button" style="width:<m:out expr='$$^W4KF(70)' />px;height:<m:out expr='$$^W4KF(50)' />px;font-weight:bold;color:green" value="<m:out expr='$$^%W1DICT("SUBMIT")' />" onClick="Submit()" />'
      msg=msg+'&nbsp;&nbsp;&nbsp;'
      msg=msg+'<input type="button" style="width:<m:out expr='$$^W4KF(70)' />px;height:<m:out expr='$$^W4KF(50)' />px;font-weight:bold;color:red" value="<m:out expr='$$^%W1DICT("CANCEL")' />" onClick="Cancel()" />'
     }
     //alert("msg="+msg)
     document.getElementById("divid").innerHTML=msg

     if ( er.substr(0,6) =="OK;000" )
     {
      parent.MsgCaClose('<m:out expr='$S($G(%ARG("DEL")):"1",1:0)' />')
     }
     return

  }
}

function CancelCA()
{
 var prm="w4paycamsg.CancelCA"
 var a=<m:serverExec expr='N A S A=$$BITLAST^W4PAYCA S:A="" A="<PUSTO>" W A' varName='PRM' varValue='prm' />
 //alert("w4paycamsg.CancelCA.a="+a)
 var res=ParseTxt(a,";",2,2)
 var res1=ParseTxt(a,";",3,3)
 if ( res == "000" ) return true
 return false  
}

function Submit()
{
 var prm="w4paycamsg.Submit"
 <m:serverExec expr='D SBM^W4PAYC W 1' varName='PRM' varValue='prm' />
 self.location.reload()
}

function Cancel()
{
 parent.MsgCaClose('<m:out expr='$S($G(%ARG("DEL")):"1",1:0)' />')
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
 <span style="font-size:<m:out expr='$$^W3FSZ(12)_";"_$$FONTFM^W3CSS' />;font-weight:bold" ><m:out expr='$$^%W1DICT("WAITCRCARDTEST")' /></span> 
<br><br> 
 <span id="timeca" style="font-size:<m:out expr='$$^W3FSZ(18)_";"_$$FONTFM^W3CSS' />;font-weight:bold;color:brown" ></span> 
</div>

</body>
</m:session>
</html>



























