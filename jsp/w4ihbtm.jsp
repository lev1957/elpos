<html>
<!-- -------------------- w4ihbtm.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='D ^%W1ARG,^W3CSS' />

<script>

<%@ include file="w1proc.jsp" %>
<%@ include file="w4procl.jsp" %>

<m:exec expr='D FORMAT^%W1JS,PARSE^%W1JS' />

function Sign(el,i)
{
 Sum()
 if (!el.checked )
  {
   GetId("SignAll").checked=false
  }
 
 var doc=GetId("TblOrd").rows[i].cells[0].innerHTML
 doc=Trim(doc)
 //alert("doc="+doc)
 var a
 if ( el.checked ) { a='1' } 
 else { a='0' }

 var prm="w4lhbchc.Sign;"+doc+";"+a
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D CRVRM^W4IHBTM(PRM) W 1' varName='PRM' varValue='prm' />
}

function Sum()
{
 var tbl=GetId("TblOrd");
 var chkid,i;
 var chk;
 var prm="",suml=0,suma=0 ;
 var it=0
 var vll,vla

 for ( i=1; i <tbl.rows.length ; i++ )
 {
   chkid="chk"+i
   chk=GetId(chkid)

   if (chk !== null && chk !== undefined )
    {
      if (chk.checked ) 
       {
         vll=ClearNum(tbl.rows[i].cells[4].innerHTML)
         vla=ClearNum(tbl.rows[i].cells[5].innerHTML)
         //alert(" i="+i+" vl="+vl )
         suml=+suml+(+vll)
         suma=+suma+(+vla)
         it=it+1
       } 
    }
  }
  
  //alert("sum="+sum)
  GetId("lmam").innerHTML=Format(suml,2)
  GetId("amam").innerHTML=Format(suma,2)
  GetId("it").innerHTML='<m:out expr='$$^%W1DICT("TOTALDLVDOCS")' /> : <span style="color:black;font-size:<m:out expr='$$^W3FSZ(12)'/>" > '+it+'</span>'

}

function SignAll(how)
{
 var tbl=GetId("TblOrd");
 var chkid,i;
 var chk;
 var prm=""
 if ( typeof how == 'undefined' ) { how=true }

 for ( i=1; i <tbl.rows.length ; i++ )
 {
   chkid="chk"+i
   chk=GetId(chkid)
   //alert(chkid)
   if (chk !== null && chk !== undefined )
    {
      chk.checked = how
    }
  }

  var func='0'
  if (how) func=1
  var prm="w4ihbtm.SignAll;"+func
  //alert("prm="+prm)
  var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D CRALL^W4IHBTM(PRM) W 1' varName='PRM' varValue='prm' />

  Sum()

}

function SignOrDeleteAll(el)
{
 //alert("SDA:"+el.checked)
 SignAll(el.checked)
}

function Back()
{
  <m:if expr='$G(%ARG("WIN"))="IFR"'>
   parent.ifrHide("MUST")
   return
  </m:if>

  BackHref("HRFIHB")
  return
} 

function Submit()
{
 var tbl=GetId("TblOrd");
 var chkid,i;

 if (+GetNumHTML("lmam") == 0 )
  {
    MsgA("SIGNDOCUMENTS")
    return
  } 

  var spk="<m:out expr='$G(%ARG("SPK"))' />"
  var dat="<m:out expr='$G(%ARG("DAT"))' />"
  var prm="w4ihbtm.Submit;"+spk+";"+dat+";<m:out expr='$G(%ARG("VD"))' />"
  //alert("prm="+prm)
  var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$FRMTMP^W4IHBTM(PRM)' varName='PRM' varValue='prm' />
  a=Trim(a)
  if ( a !== '1' )
  {
   var er1=ParseTxt(a,";",2,2)
   MsgA(er1)
   return
  }

  PutHrf("HRFHBY",HrefWithoutFirst(self))
  var to="w4doc.jsp?JB="+GetJB()+"&SPK="+spk+"&NUMBER=<m:out expr='$G(%ARG("NUMBER"))' />"
  to=to+"&DAT=<m:out expr='$G(%ARG("DAT"))' />"
  <m:if expr='$G(%ARG("VD"))="IHBTM"' >
  to=to+"&DOC=IHB&IHBTM=1"
  </m:if> 
  <m:if expr='$G(%ARG("VD"))="IHBZTM"' >
  to=to+"&DOC=IHBZ&IHBTM=1"
  </m:if> 
  //alert("to="+to)
  self.location.replace(to)
}

function OnLoad()
{
 <m:if expr='$G(%ARG("FIRST"))&(+$G(%ARG("VIEWTM"))=0)' >
  SignAll(true)
 </m:if>
}

</script>
</head>

<body onLoad='OnLoad()' >

 <div align="center">
  <table class="hdvw" style="font-size:<m:out expr='$$^W3FSZ(16)' />" width="100%" border="1">
  <tr>
   <td dir="<m:out expr="$$^%W1DIR" />">

     <span style="color:white"><m:out expr='$$H2U^%L1FRM($$MYNAME^W4KOTHSB)' /></span>

   </td>
  </tr>
  </table>

  <m:exec expr='D ^W4IHBTM' />
  <br />
 </div>

 <iframe name="cwindow" id="ifr" class="ifr"></iframe>
</m:session>
</body>
</html>


















































































































































































