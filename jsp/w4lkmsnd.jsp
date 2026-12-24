
<html>
<!-- -------------------- w4lkmsnd.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='D ^%W1ARG I $G(%ARG("FIRST")) D KILL^%W1PRM("DLKMCUR")' />
<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("W4LKMSND")' />
</m:if>
<m:exec expr='D ^W3CSS' />

<head>
<script>
<%@ include file="w1proc.jsp" %>

function Find(idel,idel1)
{
 if ( typeof idel1 == 'undefined' ) idel1=""
 //alert("el="+el)
 noIfrHide=0;
 var elv=GetVl(idel)
 var prm="w4lkmsnd.Find;"+elv
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$NM^W4LKMSND(PRM)' varName='PRM' varValue='prm' />
 a=Trim(a)
 //alert("a="+unescape(a))
 if ( a !== 'PUSTO' )
 {
  GetId(idel1).value=Txt4Inp(unescape(a))
  return
 }

 //if (elv == '' ) { return }

 var fr=document.getElementById("ifr")

 var to="w4findtb.jsp?JB="+GetJB()+"&FIND="+U2L(elv)+"&ID="+idel+"&ID1="+idel1+"&GL=LKH"
 fr.src=to

 fr.style.left=(idel=="melkh"?"700px":"300px")
 fr.style.width="350px"
 fr.style.height="380px"
 fr.style.top="200px"
 fr.style.backgroundColor="white"
 fr.style.visibility="visible"
}

function ShowHistory()
{
  var to="w4lkmhist.jsp?JB="+GetJB()+"&FIRST=1"
  self.location.replace(to)
}

function Submit()
{

   if (+GetVl("ADKVZ")<+GetVl("MEKVZ") && +GetVl("ADKVZ")>0 )
    {
      MsgA("RANGENOTVALID")
      document.getElementById("MEKVZ").focus()
      return;
     }


   if (+GetVl("ADLKH")<+GetVl("MELKH") && +GetVl("ADLKH") > 0 )
    {
      MsgA("RANGENOTVALID")
      document.getElementById("MELKH").focus()
      document.getElementById("MELKH").select()
      return;
     }

   if ( GetVl("msg").length<4 )
    {
      MsgA("TEXTTOOSHORT")
      GetId("msg").focus()
      return
    }

    var msg=escape(GetVl("msg"))
    //alert("msg0="+msg)
    msg=msg.replace(/\%0A/g,"<BR>")
    msg=unescape(msg)
    //alert("msg="+msg) 

    to="w4lkmsnd.jsp?JB="+GetJB()+"&MEKVZ="+GetVl("MEKVZ")
    to=to+"&ADKVZ="+GetVl("ADKVZ")
    to=to+"&MELKH="+GetVl("MELKH")
    to=to+"&ADLKH="+GetVl("ADLKH")
    to=to+"&HDMSG="+U2L(GetVl("hdmsg"))
    to=to+"&MSG="+ClrRkv(msg)
    to=to+"&SEND=1"
    //alert("to="+to)

    self.location.replace(to)
}

function Back()
{
 BackHref("HRFB")
}

function OnLoad()
{
 <m:if expr='$G(%ARG("SEND"))' >
 var tbl=GetId("TblSnd")
 var rowid,lkh,a,prm,email

 if ( tbl == null || tbl == undefined ) return
 for ( var i=1 ; i< tbl.rows.length ; i++ )
 {
   rowid=tbl.rows[i].id
   lkh=rowid.substr(2)
   email=GetId("email"+lkh).innerHTML
   //alert("email="+email)
   if ( email !== "" )
   {
    prm="w4lkmsnd.OnLoad;"+lkh+";"+email
    a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$CMD^W4LKMSND(PRM)' varName='PRM' varValue='prm' />
    a=Trim(a) 
    //alert("a="+a)
    if ( a=='0' ) { GetId("status"+lkh).innerHTML='<span style="color:green">OK</span>' }
    else { GetId("status"+lkh).innerHTML='<span style="color:red">Error '+a+'</span>' }
   }
 }

 GetId("divbut").style.visibility="visible"
 </m:if>
}

</script>
</head>
<body onLoad="OnLoad()" >
 <div align="center">
  <table class="hdvw" style="font-size:<m:out expr='$$^W3FSZ(16)' />" width="100%" border="1">
  <tr>
   <td dir="<m:out expr="$$^%W1DIR" />">

     <span style="color:white"><m:out expr='$$H2U^%L1FRM($$^W3MSDG($$GET^%W1PRM("MSD")))' /> : </span>
     <m:out expr='$$^%W1DICT("SENDMAIL2CUST")' />

   </td>
  </tr>
  </table>
 <br>
 <m:exec expr='D ROUNDBUT^%W1JS("hist",$$^%W1DICT("SHOWHISTORY"),"ShowHistory()","color:blue","wh,22")' />
 </div>

 <m:exec expr='D ^W4LKMSND' />
 <br><br>

 <m:if expr='($G(%ARG("SEND"))=1)=0' >
  <div align="center" dir="<m:out expr='$$^%W1DIR' />" >
   <table width="20%" border="0" >
    <tr align="center" >
      <td><m:exec expr='D ROUNDBUT^%W1JS("sbm",$$^%W1DICT("SEND"),"Submit()","color:green","wh,22")' /></td>
      <td><m:exec expr='D ROUNDBUT^%W1JS("backid",$$^%W1DICT("BACK"),"Back()","color:red","wh,22")' /></td>
    </tr> 
   </table>
  </div>
 </m:if>

 <m:if expr='$G(%ARG("SEND"))' >
  <div id="divbut" align="center" dir="<m:out expr='$$^%W1DIR' />" style="visibility:hidden" >
   <m:exec expr='D ROUNDBUT^%W1JS("backid",$$^%W1DICT("BACK"),"Back()","color:red","wh,22")' />
  </div>
 </m:if>

 <iframe name="cwindow" id="ifr" class="ifr"></iframe>

</body>
</m:session>
</html>

