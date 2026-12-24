function CreateLink2Mail(idto,namedoc,nom,email)
{
  if ( typeof email == 'undefined' ) email=""
  if ( typeof namedoc == 'undefined' ) namedoc = ''
  if ( typeof nom == 'undefined' ) nom = ''

  var prm=self.location.href

  //if ( true )
  //if ( prm.indexOf("192.168.") > -1 )
  if ( true )
  {
    var prog=ParseTxt(prm,"?",1,1)
    var lendlm=LenDelim(prog,"/")
    prog=ParseTxt(prog,"/",lendlm,lendlm)
    //alert("prog="+prog)
    prm='<m:out expr='$$WEB^W3MAIN' />'+prog+"?"+ParseTxt(prm,"?",2,2)
  }
 
  if ( prm.indexOf("&NOBACK=") == -1 ) prm=prm+"&NOBACK=1"
  if ( prm.indexOf("&SEND2MAIL=") == -1 ) prm=prm+"&SEND2MAIL=1"
  //alert("prm="+prm) // - prm - link to this site

  var prm1=ParseTxt(prm,"?",1,1)
  prm1=ParseTxt(prm1,"/",1,LenDelim(prm1,"/")-1)

  if ( prm.indexOf("http:") < 0 ) prm="http://"+prm
  prm=escape(prm)
  //alert("prm="+prm)
  var hrf=<m:serverExec expr='W $$^%W1ENCRL(PRM)' varName='PRM' varValue='prm' />
  hrf=Trim(hrf)

  //alert("prm1="+prm1)
  //if ( prm1.indexOf("http:") < 0 ) prm1="http:&sol;&sol;"+prm1
  var hrf1=prm1+"/w4showdoc.jsp?LINK="+escape(hrf)
  //alert("hrf1="+hrf1)

  var aref='<a class="email" title="email" href="mailto:'
  if ( email == "" ) email=GetHTML("email") 
  aref=aref+email
  var Subject='Link%20to%20'+namedoc
  if ( nom !== "" )
  { 
   Subject=Subject+'%20number%20'+nom
  }

  if ( nom.indexOf("HZMH") > -1 )
  {
    //alert("nom="+nom)
    Subject='Bid%20'+ParseTxt(nom,"HZMH",1,1)
  } 
  aref=aref+'?subject='+Subject
  aref=aref+'&amp;body=http:&sol;&sol;'+escape(hrf1)
  aref=aref+'%0d%0a%0d%0a" >'+Txt4Msg("SEND2MAIL")+'</a>' 
  
  var toel= self.document.getElementById(idto)
  if ( toel !== null && toel !== undefined )
  {
   toel.innerHTML=aref
  }
}

function SendReport2Mail()
{
 <m:if expr='$$VWHZMH^W4THN'>
  SendReport2Mgr()
  return
</m:if>

 var hrf=parent.rep.location.href

 //alert("hrf="+hrf)
 var sbj="Elpos%20Report"
 var bd="%0aClick the link%0a%0a"+escape(hrf)
 var to=prompt("To:")

 if ( to == "" ) return
 if ( to !== "" )
 {
  var prm="=TO="+to+"=HD="+sbj+"=BD="+bd
  var a=<m:serverExec expr='W $$CMD^W4MAIL(PRM)' varName='PRM' varValue='prm' />
 }
 //alert("a='"+a)

 if ( a == '0' ) { MsgA("DONE") }
 else { MsgA("Error :"+a ) }
 return

}

function SendReport2Mgr()
{
 var to="w4maillist.jsp?JB="+GetJB()+"&GL=W4TBMNL"
 CallIfr(to,"ifr",parent.rep,100,"50%","80%","25%","10%")
}

function AddMail()
{
  GetId("addmail").style.visibility="hidden"
  GetId("delmail").style.visibility="hidden"

  GetId("tblnewmail").style.visibility="visible"
  GetId("newmail").focus()
}

function DelMail(lkh,idmail)
{
 var Email=GetVl(idmail)
 var yes=confirm(Txt4Msg("AREYOUSUREDELMAIL"))
 if ( !yes ) return
 var prm="w4pchbp.DelMail;"+Email+";"+lkh
 //alert("prm="+prm)
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$DELMAIL^W4EMAIL(PRM)' varName='PRM' varValue='prm' />
 a=Trim(a)
 if ( a !== '1')
 {
   MsgA(a)
   return
 }

 self.location.reload()
}

function Comment2Mail()
{
  var how=GetVl("howsend")
  
  if ( how == '1' )
  {
    var txar=GetId("trcmnt2mail")
    if ( txar !== null && txar !== undefined )
    {
     txar.style.visibility="collapse"
    }
    return
  }

  if ( how == '2' || how == '3' )
  {
    var txar=GetId("trcmnt2mail")
    if ( txar !== null && txar !== undefined )
    {
     txar.style.visibility="visible"
    }
    return
  }
}

function SendMail(namedoc,nom,vdoc,Self,whatsapp)
{ 
 setTimeout(function(){SendMail1(namedoc,nom,vdoc,Self,whatsapp)},500)
 MsgI("WAIT")
}

function SendMail1(namedoc,nom,vdoc,Self,whatsapp)
{
  if ( typeof namedoc == 'undefined' ) namedoc = ''
  //alert("namedoc="+namedoc)
  if ( typeof nom == 'undefined' ) nom = ''
  if ( typeof vdoc == 'undefined' ) vdoc = ''
  if ( typeof Self == 'undefined' ) Self = ''
  if ( typeof whatsapp == 'undefined' ) whatsapp = ''

  var whatsappnmb="" 
  //alert("whatsapp="+whatsapp)
  if ( whatsapp == "1")
  {
    whatsappnmb=GetVl("whatsappnmb")
    if (whatsappnmb == "" || whatsappnmb.length<10 )
    {
      MsgA("WHATSAPPNUMBERWRONG")
      return
    }
  }

  var howsend=GetVl("howsend")
  if ( +howsend !== 3 )
  {
   //alert('-1')
   ChangeFontSize(-1)
  }

  var lmam=0
  <m:if expr='$$GETP^%W1PRM("ELPOS")' >
   var lmam='<m:out expr='$S($G(%ARG("LMAM"))="":$$LMAM^W4PRM,1:$G(%ARG("LMAM")))' />'
  </m:if>

  var Email=GetVl("Email") 
  if ( Email.indexOf("@") < 0 )
  {
    Email='<m:out expr='$$EMAIL^W4L($G(%ARG("LKH")))' />'
  }
  if ( Self =='1'  )
  {
    Email='<m:out expr='$$MYMAIL^W4PRM' />'
  }

  var cmnt=ClrVl("cmnt2mail") 

  var howsend=GetVl("howsend") 
  var ordcont=GetVl("ordcont") 

  var det='<m:out expr='+$G(%ARG("COMPRADD"))' />'
  <m:exec expr='I $$^W4HZMH(+$G(%ARG("ORD")))!$$DELIS^W4PRM,$$PICIT^W4PRM,$G(%ARG("SHOWPIC"))="" S %ARG("SHOWPIC")=1' />

  var showpic='<m:out expr='+$G(%ARG("SHOWPIC"))' />'
  var nocmnt='<m:out expr='+$G(%ARG("NOCMNT"))' />'
  var nocd='<m:out expr='+$G(%ARG("NOCD"))' />'
  var noprc='<m:out expr='+$G(%ARG("NOPRC"))' />'

  var prm="w1proc.SendMail;"+nom+";"+namedoc+";"+Email+";"+vdoc+";"+det+";"+lmam+";"+howsend+";"+ordcont+";"+GetVl("descr")+";"+showpic+";"+nocmnt+";"+nocd+";"+noprc+";"+whatsappnmb+";"+cmnt
  //alert("prm="+prm)
  var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$EMAILCONT^W4EMAIL(PRM)' varName='PRM' varValue='prm' />
  a=Trim(a)
  //alert("w1proc.SendMail.a="+a+" whatsapp="+whatsapp)
  var MSGOK=(whatsapp == '1') ? "WHATSAPPSENDED":"MAILSENDED" 
  var MSGER=(whatsapp == '1') ? "WHATSAPPERROR":"MAILERROR" 

  if ( a == '0' || a == 'Accepted0' || a.indexOf("successfully") > -1 )
  {
     MsgI(MSGOK)

     if ( whatsappnmb !== "" ) 
     { 
       <m:if expr='$$DELIS^W4PRM'> // --> TOMYSELF
        setTimeout(function(){SendMail("WhatsAppWeb:"+namedoc,nom,vdoc,"1")},3000)
        return a
       </m:if>
     }
  }
  else
  {
     MsgI(MSGER)
  }

  if ( +howsend !== 3 )
  {
   ChangeFontSize(1)
  }

  return a 
}

function SubmitNewMail(lkh,selid)
{
 var newmail=GetVl("newmail")
 var prm="w4pchbp.SubmitNewMail;"+newmail+";"+lkh
 //alert("prm="+prm)
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$NEWMAIL^W4EMAIL(PRM)' varName='PRM' varValue='prm' />
 a=Trim(a)
 if ( a !== '1')
 {
   MsgA(a)
   return
 }
 /* 
 var hrf=self.location.href
 hrf=HrefWithoutPrmS(hrf,"&NEWMAIL")
 hrf=hrf+"&NEWMAIL="+newmail
 //alert("hrf="+hrf)
 self.location.replace(hrf)
 */
 
 var prm="w4mail.SubmitNewMail;"+lkh+";"+selid+";"+escape(newmail)
 //alert("prm1="+prm)
 var a=<m:serverExec expr='N %ARG,ID S PRM=$$^W4PRMSRV(PRM) S ID=$P(PRM,";",2),%ARG("NEWMAIL")=$$CNWEB^%L1FRM($P(PRM,";",3)),PRM=$P(PRM,";") W $$SELMAIL^W4EMAIL(PRM,ID)' varName='PRM' varValue='prm' />
 a=Trim(a)
 //alert("a="+a)
 GetId("selmail").innerHTML=a
 CancelNewMail()
}

function CancelNewMail()
{
  GetId("tblnewmail").style.visibility="hidden"
  GetId("addmail").style.visibility="visible"
  GetId("delmail").style.visibility="visible"
}

function OpenMail()
{
 var mail=GetVl("EMAIL")
 if ( mail.indexOf("@") < 0 ) return
 if ( mail.indexOf(".") < 0 ) return
 window.open("mailto:"+mail)
}

function ChangeMail(selid)
{
 var divop=GetId("divopenmail")
 if ( divop == null || divop == undefined ) return
 var selmail=GetId(selid)
 if ( selmail == null || selmail == undefined ) return

 var a="<a href='mailto:"+GetVl(selid)+"'><m:out expr='$$^%W1DICT("OPENMAIL")' /><a>"
 //alert("ChangeMail.a="+a)
 divop.innerHTML=a
}

function Send2WhatsApp()
{
 var to="w4whatsapp.jsp?JB="+GetJB()+"&FIRST=1"
 CallIfr(to,"ifr",self,10,"30%","30%","35%","35%",1)
}
