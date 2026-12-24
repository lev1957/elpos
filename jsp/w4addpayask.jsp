<html>
<!-- -------------------- w4addpayask.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='D ^%W1ARG,^W3CSS D PUT^%W1PRM("REPNAME","ADDPAYMENTS")' />

<script>

<%@ include file="w1proc.jsp" %>


function ShowPsw()
{
 noIfrHide=0;
 var fr=document.getElementById("ifr")
 var to="w4chkpsw.jsp?JB="+GetJB()+"&LVL=3"
 fr.src=to
 //alert("src="+fr.src)
 fr.style.left="210px"
 fr.style.width="400px"
 fr.style.height="420px"
 fr.style.top="60px"
 fr.style.backgroundColor="white"
 fr.style.visibility="visible"
}

function Find(idel,glb)
{
 //alert("el="+el)
 noIfrHide=0;
 var elv=GetVl(idel)
 //if (elv == '' ) { return }

 var fr=document.getElementById("ifr")

 var to="w4find.jsp?JB="+GetJB()+"&FIND="+U2L(elv)+"&ID="+idel+"&GL="+glb

 //alert("to="+to)
 fr.src=to

 fr.style.left="210px"
 fr.style.width="300px"
 fr.style.height="380px"
 fr.style.top="250px"
 fr.style.backgroundColor="white"

 fr.style.visibility="visible"
 //alert("to="+to)
}

function Submit()
{
   if ( !DatVld("MEDAT"))
    {
     MsgA("INVALIDDATE")
     //document.getElementById("DAT1IDdd").focus()
     return
    }
   if ( !DatVld("ADDAT"))
    {
     MsgA("INVALIDDATE")
     //document.getElementById("DAT2IDdd").focus()
     return
    }
   var dat1=Dat("MEDAT")
   var dat2=Dat("ADDAT")
   dat1=ParseTxt(dat1,".",3,3)+ParseTxt(dat1,".",2,2)+ParseTxt(dat1,".",1,1)
   dat2=ParseTxt(dat2,".",3,3)+ParseTxt(dat2,".",2,2)+ParseTxt(dat2,".",1,1)
   //alert("DAT2="+dat2+"  DAT1="+dat1)
   if (dat2<dat1)
    {
      MsgA("RANGENOTVALID")
      FocSel(document.getElementById("DAT1IDdd"))
      return;
    }

   var kv1=GetVl("MESUG")
   var kv2=GetVl("ADSUG")

   if (kv2<kv1 )
    {
      MsgA("RANGENOTVALID")
      document.getElementById("MESUG").focus()
      return;
    }
   
   var flslr=GetId("FLSLR").checked
   //alert("flslr="+flslr)
   if ( flslr )
     { ShowPsw();
       return ;
     }
   

   GoRep()
 }

function GoRep()
 {
   var Tbl=GetId("TblPrm")
   var to=CrTblPrm(Tbl) 
   to="w4addpay.jsp?JB="+GetJB()+"&"+to.replace(/\;/g,"\&")
   var i,inner,idinner,vl,iddat,idtm
   PutHrf("HRFAP",HrefWithoutFirst(self))
   self.location.replace(to)
} 

function PswOk()
{
  GoRep()
}

function Back()
{
  if ( BackHref("HRFW") ) return
} 

function OnLoad()
{
  GetId("MEDATIDdd").select()
  GetId("MEDATIDdd").focus()
}

</script>
</head>

<body onLoad='OnLoad()' onMouseDown='ifrHide()' >

 <div align="center">
  <table class="hdvw" style="font-size:<m:out expr='$$^W3FSZ(16)' />" width="100%" border="1">
  <tr>
   <td dir="<m:out expr="$$^%W1DIR" />">

     <span style="color:white"><m:out expr='$$H2U^%L1FRM($$^W3MSDG($$GET^%W1PRM("MSD")))' /> : </span>

     <m:out expr='$$^%W1DICT("ADDPAYMENTS")' />

   </td>
  </tr>
  </table>

  <m:exec expr='D ^%W1FREPA("W4ADDPAY")' />
  <br />
  <table width="20%" dir="<m:out expr='$$^%W1DIR' />" >
    <tr>
      <td><m:exec expr='D ROUNDBUT^%W1JS("sbm",$$^%W1DICT("SUBMIT"),"Submit()","color:green","wh,22")' /></td>
      <td><m:exec expr='D ROUNDBUT^%W1JS("backid",$$^%W1DICT("BACK"),"Back()","color:red","wh,22")' /></td>
   </tr> 
  </table>
 </div>

 <iframe name="cwindow" id="ifr" class="ifr"></iframe>
</m:session>
</body>
</html>


















































































































































































