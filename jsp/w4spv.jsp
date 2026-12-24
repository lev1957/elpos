<html>
<head>
<title>Create & update table</title>
<!-- ---------------- W4SPV --------------- -->
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<m:exec expr='S EEFROM="W4SPV" D ^%W1ARG' />
<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("W4SPV")' />
</m:if>
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='S EEFROM="W4SPV" D ^W3CSS' />

<m:exec expr='K:$G(%ARG("FIRST")) @$$^W4MAIN("TMPARG") I $G(%ARG("MSD")) D PUT^%W1PRM("MSD",%ARG("MSD"))' />

<script>

<%@ include file="w1proc.jsp" %>

function Free(idto,glb,idfoc)
{
  idel=GetId(idto)
  if ( idel == null || idel == undefined) return

  var start=GetVl(idto)
  var prm="w4spv.Free;"+start+";"+glb
  //alert("prm="+prm+"  idfoc="+idfoc)
  var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$FREE^W4SPVIDK(PRM)' varName='PRM' varValue='prm' /> 
  a=Trim(a)
  idel.value=a

  OnChangedKey(idel)
  if ( GetId(idfoc) == null || GetId(idfoc) == undefined ) return

  GetId(idfoc).focus()
}

function Back()
{ 
  Exit()
}

function Exit()
{
  //alert("Exit")
  if ( BackHref("HRFSPV") ) return

  <m:if expr='$G(%ARG("SCR"))["W3COLOR"' >
  self.location.replace("w3colorbd.jsp?JB="+GetJB())
  return 
  </m:if>

  self.location.replace("w4tables.jsp?JB="+GetJB())
}

function Cancel()
{
 Init()
}

function Delete()
{
 var inp=document.getElementsByTagName("input")
 var key=inp[0].value
 //alert("key="+key)
 if ( key.length == 0 ) return;
 var yes=confirm("Are You shure")
 if ( !yes ) return
 var prm="w4spv.Delete;"+key
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$DEL^W4SPVIDK(PRM)' varName='PRM' varValue='prm' />
 //alert("a="+a)
 Init() 
}

function ChangeNumber()
{
 var inp=document.getElementsByTagName("input")
 var key=inp[0].value
 //alert("key="+key)
 if ( key.length == 0 ) return;
 
 var NewNumber=prompt(Txt4Msg("ENTERNEWNUMBER"))
 if ( NewNumber == null ) return
 if ( NewNumber == "" ) return

 if ( isNaN(NewNumber)  )
 {
   MsgA("NUMBERISWRONG")
   return
 }

 <m:if expr='$G(%ARG("SCR"))="W4LEVPR"' >
 if ( Len(NewNumber) >5 )
 {
   MsgA("NUMBERISWRONG")
   return
 }
 </m:if>

 var prm="w4spv.Delete;"+key+";"+NewNumber
 //alert("ChangeNumber.prm="+prm)

 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$CHANGE^W4SPVIDK(PRM)' varName='PRM' varValue='prm' />

 Init() 
}

function Print(short)
{
  var href=HrefWithoutPrm(self,"&FIRST=1")
  var hrf=self.location.href
  href=HrefWithoutPrmS(href,"&KEY")
  href=HrefWithoutPrmS(href,"&PRINT")
  href=HrefWithoutPrmS(href,"&SHORT")

  //href=href+"&PRINT=1"
  href=ParseTxt(href,"?",2,2)
  
  if ( short == '1')
  {
    href=href+"&SHORT=1"
  }

  PutHrf("REPBACK-S",hrf)
  self.location.replace("w4spvrep.jsp?"+href)
}

function Msg(Tx)
{
  MsgA(Tx)
  setTimeout(function() {
   GetId("SHEM").style.border=""
   GetId("OVED").select()
   GetId("OVED").focus()
  },400)
}

function OnChangedKey(el)
{
 if (el == undefined || el == null ) return
 var elv=el.value

 <m:if expr='$G(%ARG("GLOB"))="NAME"' >
 if ( isNaN(elv) || elv.length>5 )
 {
  Msg("INVALIDNUMBER")
  return
 }
  var elvln=5-elv.length
  for ( j=0; j< elvln ; j++ )
  {
     elv="0"+elv
  }
 var prm=elv
 var a=<m:serverExec expr='W $$RESERVED^W4LEVPR(PRM)' varName='PRM' varValue='prm' /> 
 if ( a == '1' )
 {
   Msg("NUMBERRESERVED") 
   return
 }
</m:if>

 var href=HrefWithoutPrm(self,"&FIRST=1")
 href=HrefWithoutPrmS(href,"&KEY")
 href=href+"&KEY="+elv
 //alert("OnChangedKey:href="+href)

 <m:if expr='$G(%ARG("SCR"))["W3COLOR"' >
   var prm="w4spv.OnChangedKey;"+elv
   var key=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D PUT^%W1PRM("COLOR",PRM) W 1' varName='PRM' varValue='prm' />
 </m:if>

 self.location.replace(href)

}

function Find(idel,idto,glb,k)
{
 //alert("idel="+idel)
 if ( typeof glb == 'undefined' ) { glb = "PAR" }
 noIfrHide=0;
 var elv=GetVl(idel)
 //if (elv == '' ) { return }

 var fr=document.getElementById("ifr")
 if ( glb == "PAR" )
  {
   var to="w4finditem.jsp?JB="+GetJB()+"&FIND="+U2L(elv)+"&ID="+idel
  }
 else
  {
   var to="w4spfind.jsp?JB="+GetJB()+"&FIND="+ClWeb(U2L(elv))+"&ID="+idel+"&IDTO="+idto+"&GLB="+glb+"&K="+k
  }
  
 //alert("to="+to)

 fr.src=to

 fr.style.left="20px"
 fr.style.width="280px"
 fr.style.height="440px"
 fr.style.top="100px"
 fr.style.backgroundColor="white"
 fr.style.visibility="visible"
}


function KeySize()
{
 return "<m:out expr='$G(@$$^W4MAIN("TMPARG")@("KEYSIZE"),5)' />"
}


function Len(j)
{
 var prm="w4spidk.Len;"+j
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W +$$LEN^W4SPVIDK(PRM)' varName='PRM' varValue='prm' />
 return a
}

function Tbl()
{
 return GetId("Tbl")
}

function Save()
{
 var Dlm=";"
 var prm="w4spv.Save"
 var Str=<m:serverExec expr='W $$GETIDS^W4SPVIDK' varName='PRM' varValue='prm' />
 //alert("STR="+Str)
 var arr=new Array(80);
 arr=Str.split(Dlm);
 var j,ID,el,elv;
 var sv="";

 for ( j=0 ; j<arr.length; j++ )
 {
  ID=arr[j]
  vl=""
  if (ID !== '' )
  {
   el=GetId(ID)
   if ( el == undefined || el == null )
    {
      el1=GetId(ID+"IDdd")
      if ( el1 !== undefined && el1 !== null )
       { vl= Dat(ID) }
      else
       {
         el1=GetId(ID+"hr")
         if ( el1 !== undefined && el1 !== null )
          { vl = Time(ID) }
       }
     }
    else if (el.type == 'checkbox' )
     { if ( el.checked ) { vl=1 }
       else { vl=0 }
     }
    else { vl= el.value }
  }
  if (isNaN(vl)) {vl=ClWeb(U2L(vl)) }
  sv=sv+vl+";"
 } 

 var prm="w4spv.Save;"+sv
 //alert("prm="+prm)
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$SAVE^W4SPVIDK(PRM)' varName='PRM' varValue='prm' />
 //alert("w4spv.Save: a="+a)
 if (+a !== 1 ) 
  {
    ID=ParseTxt(a,";",1,1)
    var ER=ParseTxt(a,";",2,2)
    var msger=ParseTxt(ER,"::",1,1)
    var msgprm=ParseTxt(ER,"::",2,2)
    if ( msger =='') { msger="ERROR"; msgprm="" }
    //alert("msger="+msger)
    MsgA(msger,msgprm)

    var href=HrefWithoutPrm(self,"&FIRST=1")
    href=HrefWithoutPrmS(href,"&FOCUS")
    self.location.replace(href+"&FOCUS="+ID)
    return;
  }

 <m:if expr='$G(%ARG("SCR"))["W3COLOR"' >
  ShowSite(GetVl("CL"))
  return
 </m:if>

 Init()
}

function Init()
{
  var href=HrefWithoutPrm(self,"&FIRST=1")
  href=HrefWithoutPrmS(href,"&FOCUS")
  href=HrefWithoutPrmS(href,"&KEY")
  self.location.replace(href)
}

function Upload(cd,ev)
{
 SaveScrollY(self,"SYIS")
 
 var a

 a='<form name="uploadForm" action="w3upload.jsp?JB='+GetJB()+'&CD='+cd+'&MSD=<m:out expr='$$GET^%W1PRM("MSD")' />" enctype="multipart/form-data" method="post">'
 a=a+' <div align="center"> <br /><br />'
 a=a+' &nbsp;&nbsp;<input type="file" name="file" size="80" /><br/><br />'
 a=a+' <input type="button" name="Upload" Value="Upload" onClick="uploadForm.Upload.value=\'Uploading...\';document.uploadForm.action=\'w3upload.jsp?JB='+GetJB()+'&CD='+cd+'&MSD=<m:out expr='$$GET^%W1PRM("MSD")' />\';document.uploadForm.submit()">&nbsp;&nbsp'
 a=a+' <input type="button" name="Close" Value="Close" onClick="hideddrivetip()" />'
 a=a+' </div></form>'
 //alert(a)
 ddrivetip(a,"#eaeaea",800,"gray");
 positiontip(ev)
}

function Details()
{
  var hrf=parent.location.href
  PutHrf("HREF-S",hrf)

  var to="w4detnotes.jsp?JB="+GetJB()+"&ORD=W<m:out expr='$G(%ARG("KEY"))' />"
  self.location.replace(to)
}


function OnLoad()
{
 <m:if expr='+$L($G(%ARG("FOCUS")))' >
  var ID="<m:out expr='$G(%ARG("FOCUS"))' />"
  var el=GetId(ID)
  if (el == undefined || el ==  null ) return ;
  el.focus()
  el.select()
  return
 </m:if> 

 var mel=document.getElementsByTagName("input")
 if ( mel.length >1 )
  {
    if ( mel[0].value.length == 0 )
     { mel[0].focus() }
    else
     { 
      if ( GetId("free") == null || GetId("free") == undefined )
      {
       mel[0].focus()
      }
      else
      {
       mel[2].focus()
      }
     }
  } 
 
  GetId("ifrwin").style.visibility="visible"
}

function ShowSite(CL)
{
 if ( typeof CL === 'undefined' ) return ;
 if ( CL == '' ) return

 var fr=document.getElementById("ifrwin")
 fr.src="w3menu.jsp?JB="+GetJB()+"&MSD=99999&COLOR="+CL+"&DLVCSR=WEB&NEWPAGE=1"
 
}
</script>
</head>

<body onLoad="OnLoad()">
<script>
 var nomovetip=true
</script>
<%@ include file="w1toltip.jsp" %>

<m:exec expr='D ^W4SPVIDK' />

 <iframe name="cwindow" id="ifr" class="ifr"></iframe>
 <iframe name="cwindow" id="ifrwin" class="ifr" ></iframe>
</m:session>
</body>
</html>





