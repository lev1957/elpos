


function RcvIt4Web()
{
  var yes=confirm(Txt4Msg("AREYOUSURERCVIT4WEB"))
  if ( !yes ) return
  //alert(yes)
  MsgIfr(self,"ifrmsg","WAIT")
  setTimeout("RcvIt4Web1()",400)
}

function RcvIt4Web1()
{
  //alert("RcvItWeb1")
  var prm="RcvIt4Web1"
  var a=<m:serverExec expr='N A S %ARG("RCVMENU")=1 S A=$$^W3ASKIT S:A="" A="<PUSTO>" W A' varName='PRM' varValue='prm' />
  a=Trim(a)
  //alert("a="+a)
  if ( a=="<PUSTO>" ) a=""

  if ( a !== '1' )
  {
    prm=ParseTxt(a,"<>",2,2)
    a=ParseTxt(a,"<>",1,1)
    MsgIfr(self,"ifrmsg",a,prm)
    return
  }

  MsgIfr(self,"ifrmsg","DONE")
  //MsgA("DONE")
}

function RcvItProtocol()
{
 var hrf=HrefWithoutFirst(self)
 PutHrf("HRFIT",hrf)
 var to="w3askitprot.jsp?JB="+GetJB()+"&FIRST=1"
 self.location.replace(to)
}




