<html>
<!-- -------------------- w4sphby.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='D INIT^W4SPHBY' />

<script>

<%@ include file="w1proc.jsp" %>

function OnChangeSum(pr)
{
 var noIfrHide=0;

  var bftid="sumbft"
  var aftid="sumaft"

  var bftvl=GetVl(bftid)
  var aftvl=GetVl(aftid)

  var dathb=GetVl("DAT")

  var prm="w4sphby.OnChangeSum;"+dathb
  var ahmam=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $J($$MAMD^W4L($$^%L1DC(PRM,3)),2,2)' varName='PRM' varValue='prm' />

  GetId("ahmam").value=ahmam

  ahmam=+ahmam

  if ( pr == '1' ) // field = before tax
  {
   if (isNaN(bftvl) && (bftvl !=="-" || i == 1 )) { FocSelID(bftid); return }

   aftvl=+(bftvl)*(100+ahmam)*.01
   //alert("bftvl="+bftvl+"  ahmam="+ahmam+"  aftvl="+aftvl )
   GetId(aftid).value=Fmt(aftvl,2)
  }

  if ( pr == '2' ) // field = after tax
  {
   //if (isNaN(aftvl)) { FocSelID(aftid); return }
   bftvl=+aftvl*100/(100+ahmam)
   GetId(bftid).value=Fmt(bftvl,2)
  }

  GetId("tax").value=Fmt(+aftvl-bftvl,2)
  var itrael=GetId("itra")
  if ( itrael !== null && itrael !== undefined )
  {
   itrael.innerHTML=Fmt(+aftvl-GetNumHTML("paid"),2)
  }
}

function ChangeDat()
{
 var dat=GetVl("DAT")
 var prm="w4sphby.ChangeDat;"+dat
 //alert("prm="+prm)
 var a=<m:serverExec expr='N DAT S DAT=$$^W4PRMSRV(PRM) W $$MAMD^W4L($$^%L1DC(DAT,3))' varName='PRM' varValue='prm' />
 GetId("ahmam").innerHTML=a
 OnChangeSum('1')
}

function Upload(ev)
{
 var vd="<m:out expr='$G(%ARG("VD"))' />"
 if ( !SaveInvoice(vd) ) return ;

 var Nom=GetVl("invoicenmb")
 if ( Nom =="" || +Nom == 0 )
  {
   MsgA("INVALIDINVOICENUMBER")
   GetId("invoicenmb").focus()
   return
  }

 var hrf=HrefWithoutFirst(self)
 hrf=HrefWithoutPrmS(hrf,"&NOM")
 hrf=hrf+"&NOM="+Nom

 PutHrf("HRFBPIC",hrf) 

 var a

 a='<form name="uploadForm" action="w3upload.jsp?JB="+GetJB()+"&PRE="+vd+"&CD='+Nom+'&MSD=<m:out expr='$G(%ARG("MSD"))' />" enctype="multipart/form-data" method="post">'
 a=a+' <div align="center"> <br /><br />'
 a=a+' &nbsp;&nbsp;<input type="file" name="file" size="70" /><br/><br />'
 a=a+' <input type="button" name="Upload" Value="Upload" onClick="uploadForm.Upload.value=\'Uploading...\';document.uploadForm.action=\'w3upload.jsp?JB='+GetJB()+'&CD='+Nom+'&MSD=<m:out expr='$$GET^%W1PRM("MSD")' />&PRE='+vd+'\';document.uploadForm.submit()">&nbsp;&nbsp'
 a=a+' <input type="button" name="Close" Value="Close" onClick="hideddrivetip()" />'
 a=a+' </div></form>'
 ddrivetip(a,"#eaeaea",650,"gray");
 positiontip(ev)

}

function Back()
{
  var prm='w4sphby.Back';
  <m:if expr='$G(%ARG("WIN"))="IFR"'>
   var ID='<m:out expr='$G(%ARG("MYID"))' />'
   parent.ifrHide('MUST',ID)
   return
  </m:if>

  BackHref("HRFIHB")
  return;
} 


function Comment()
{
 return GetVl("comment")
}

function Descr()
{
 return GetVl("descr")
}

function ShowDoc(Nom)
{
 if ( Nom == "" || +Nom == 0)
 { 
  Nom=GetVl("invoicenmb")
 }

 if (Nom == "" ) 
 {
  MsgA("DOCNUMBERISWRONG")
  GetId("invoicenmb").focus()
  return
 }

 var to="w4showpic.jsp?JB="+GetJB()+"&NOM="+Nom
 PutHrf("HRFDOC",HrefWithoutFirst(self))
 self.location.replace(to)
}

function Submit(vd,suppl,nom)
{
 if ( SaveInvoice(vd,suppl,nom) ) { Back() }
}

function Hb(txt)
{
 return ClWeb(U2L(txt))
}

function DocNumberIsWrong()
{
  MsgA("DOCNUMBERISWRONG") ;
  FocSelID("invoicenmb");
}

function DocSumIsWrong()
{
 MsgA("DOCSUMISWRONG") ;
 FocSelID("sumbft")
}

function Edit()
{ 
 var ed="<m:out expr='+$$EDIT^W4SPHBY($G(%ARG("SPK"))_";"_$G(%ARG("VD"))_";"_$G(%ARG("NOM")))' />"
 return ed
} 

function SaveInvoice(vd,spk,nom)
{
 var sum=ClrVlN("sumaft")

 //if ( isNaN(nom)) { DocNumberIsWrong(); return false}
 if ( nom == '' || isNaN(nom) ) { DocNumberIsWrong() ; return false}
 //if (+nom <1 ) { DocNumberIsWrong() ; return false}

 if ( isNaN(sum)) { DocSumIsWrong() ; return false}
 if ( sum == '' ) { DocSumIsWrong() ; return false}
 if (+sum == 0 ) { DocSumIsWrong() ; return false}

 var descr=GetVl("descr")
 if ( descr.length == 0 )
 {
  MsgA("NODOCDESCRIPTION")
  GetId("descr").focus()
  return false
 }

 var prm="w4sphby.SaveInvoice;"+Edit()+";"+vd+";"+spk+";"
 prm=prm+nom+";"
 prm=prm+GetVl("DAT:D")+";"+GetVl("PDAT:D")+";"
 prm=prm+ClrVl("descr")+";"
 prm=prm+sum+";"+GetVl("mam")
 ;
 //alert("prm="+prm) 
 ;
 var Nom=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$PUT^W4SPHBY(PRM)' varName='PRM' varValue='prm' />
 //alert("Nom="+Nom)

 var cder,txter

 cder=ParseTxt(Nom,";",1,1)
 txter=ParseTxt(Nom,";",2,2)

 if ( +cder <0 && txter.length > 0 )
 {
   MsgA(txter);
   return false ;
 }

 var divbut=GetId("divbut")
 return true;
}



function Print(VD,Spk,Nom)
{
 var to="w4sphby.jsp?JB="+GetJB()+"&VD="+VD+"&SPK="+Spk+"&NOM="+Nom+"&PRINT=1"
 self.location.replace(to)
}

function Update(VD,Spk,Nom)
{
 var href=HrefWithoutFirst(self)
 href=HrefWithoutPrmS(href,"&EDIT")
 href=HrefWithoutPrmS(href,"&PRINT")
 PutHrf("HRFIHBED",href)
 var prm="w4sphby.Update;"+VD+";"+Spk+";"+Nom
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$GETTMP^W4SPHBY(PRM)' varName='PRM' varValue='prm' />
 if ( a !== '1' )
 {
  MsgA(a)
  return
 }

 var to="w4sphby.jsp?JB="+GetJB()+"&VD="+VD+"&SPK="+Spk+"&NOM="+Nom+"&EDIT="+Nom
 //alert("to="+to)
 self.location.replace(to)
}

function Delete(vd,spk,nom)
{
 PutHrf("HRFHBY",HrefWithoutFirst())
 var jb=GetJB()
 setCookie("DEL"+jb,vd+";"+spk+";"+nom,1)
 var to="w4chkpsw.jsp?JB="+jb+"&LVL=2"
 //alert("Delete.to="+to)
 CallIfr(to,"ifr")
}

function PswOk()
{
 var prmdel=getCookie("DEL"+GetJB())
 if (prmdel == null || prmdel == undefined ) return
 //alert("prmdel="+prmdel)
 setCookie("DEL"+GetJB(),"",0)
 var prm="w4sphby.PswOk;"+prmdel
 //alert("prm="+prm)
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$DELETE^W4SPHBY(PRM)' varName='PRM' varValue='prm' />
 //alert("a="+a)
 if ( isNaN(a) )
  {
   MsgA(a); return;
  }
  
  MsgA("INVOICEDELETED",a)
  //alert(2)

  Back()
}

function OnLoad()
{
 <m:if expr='$G(%ARG("PRINT"))' >
  GetId("divbut").style.visibility="hidden"
  self.print()

  setTimeout(function(){Back()},PRINTDELAY)
  return 
 </m:if>

}

</script>
</head>

<body onLoad='OnLoad()' >
<script>
 var nomovetip=true
</script>

<%@ include file="w1toltip.jsp" %>

 <div align="center">
  <table class="hdvw" style="font-size:<m:out expr='$$^W3FSZ(16)' />" width="100%" border="1">
  <tr>
   <td dir="<m:out expr="$$^%W1DIR" />">

     <span style="color:white"><m:out expr='$$H2U^%L1FRM($$MYNAME^W4KOTHSB)' /></span>

   </td>
  </tr>
  </table>

  <m:exec expr='D ^W4SPHBY' />
  <br />
 </div>

 <iframe name="cwindow" id="ifr" class="ifr"></iframe>
</m:session>
</body>
</html>


















































































































































































