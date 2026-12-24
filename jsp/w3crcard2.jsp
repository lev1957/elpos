 CredVis()

 var credcard=GetCredCard()
 var credcardv=credcard.value

 var bgl=0
 <m:if expr='$$DLVWEB^W4DLVCSR'>
   bgl=-1
 </m:if>

  if (credcardv.length>bgl && credcardv.length<7) { MsgA("TYPECARDNUMBER");credcard.select();credcard.focus() ; return; }
  if (credcardv.length>0 && isNaN(credcard.value)) { MsgA("WRONGCARDNUMBER");credcard.select();credcard.focus() ; return; }
  var yy=GetVl("yyid")
  //if (yy.length == 4 ) yy=yy.substr(2)
  var mmyy=GetVl("mmid")+yy
  var prm="w3crcard.SaveOrd;"+mmyy
  var mmyychk=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$CHKMMYY^W3ORDVW(PRM)' varName='PRM' varValue='prm' />
  mmyychk=Trim(mmyychk)
  //alert("mmyy="+mmyy+"  mmyychk="+mmyychk)
  if ( mmyychk == '0' )
  {
    MsgA("PAGTOKEF")
    return
  }

  var credcvv=GetId("cacvv")
  if ( credcvv !== null && credcvv !== undefined && credcardv.length > 0 )
  {
    var credcvl=credcvv.value
    if (credcvl.length>0 && +credcvl !== 2 && ( credcvl.length<3 || isNaN(credcvl) ) )
     { MsgA("WRONGCVVNUMBER");credcvv.select();credcvv.focus() ; return; }

       <m:if expr='$$MUSTCVV^W3PRM' >
       if (credcvl.length == 0 )
       { MsgA("TYPECVVNUMBER");credcvv.select();credcvv.focus() ; return; }
       </m:if>
     }

   var credtz=GetCredTz()
   var credtzvl=""
   if ( credtz !== null && credtz !== undefined ) credtzvl=credtz.value
   if ( credcvl == "" ) credcvl='2'
   if (credtzvl.length>0 && credtzvl.length<7) { MsgA("TYPEIDNUMBER");credtz.select();credtz.focus() ; return; }
   if (credtzvl.length>0 && isNaN(credtzvl)) { MsgA("WRONGIDNUMBER");credtz.select();credtz.focus() ; return; }

   <m:if expr='$G(%ARG("J5"))' >
    var tsh='<m:out expr='$$TSHL^W3HZMST(JB)' />' 
    var prm="w3ordvw.SaveOrd;"+credcardv+";"+credcvl+";"+credtzvl+";"+mmyy+";"+tsh
    //alert("prm="+prm)
    var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$CHKCA^W3ORDVW(PRM)' varName='PRM' varValue='prm' />
    a=Trim(a)
    var erv=ParseTxt(a,"~",1,1)
    //alert("a="+a+"  erv="+erv )
    if ( erv !== '000' && erv !== '999' && erv !== '003' )
    {
     var msg=ParseTxt(a,"~",2,2)
     //alert("msg="+msg) 
     MsgI("!"+erv + " " + msg)
     return
    } 
   </m:if> // -- J5
    
   if (credcardv.length>0)
   { 
    var prm=jb+";"+credcardv
    var encr=<m:serverExec expr='W $$^W3ENCR(PRM)' varName='PRM' varValue='prm' />
    var prm=jb+";"+credtz.value
    var encrtz=<m:serverExec expr='W $$^W3ENCR(PRM)' varName='PRM' varValue='prm' />
    //alert("encr="+encr)
    prm=encr+";"+GetCredMMV()+";"+GetCredYYV()+";"+encrtz+";"+credcvl
    var a=<m:serverExec expr="D SETCREDIT^W3ORDVW(PRM) W 1" varName="PRM" varValue="prm" />
   } 






