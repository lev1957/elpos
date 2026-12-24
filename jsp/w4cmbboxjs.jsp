var mouseDown = 0;

var cmbboxtt

function ShowComb(Id,down,param)
{
 if (typeof down == 'undefined' ) down='1'
 if ( down !== '1' ) down='0'
 if (typeof param == 'undefined' ) param=''

 //alert("down="+down)
 var prm="w4cmbbox.ShowCmbBox;"+Id+";"+down+";"+param
 //alert("prm="+prm)
 var st=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$CONT^W4CMBBOX(PRM)' varName='PRM' varValue='prm' />
 //alert("st="+st)
 self.document.getElementById('divcmbbox'+Id).innerHTML=st
}

function MouseDownComb(Id,down)
{
 mouseDown=mouseDown+1
 if (typeof down == 'undefined' ) down='1'
 if ( down !== '1' ) down='0'
 var proc="ScrollComb('"+Id+"','"+down+"')"
 //alert("MouseDownComb.proc="+proc)
 cmbboxtt=setTimeout(proc,200)
}

function ScrollComb(Id,down)
{
 //alert("ScrollComb.down="+down+" mouseDown="+mouseDown)
 if (!mouseDown) { clearTimeout(cmbboxtt) ; return }
 if (typeof down == 'undefined' ) down='1'
 if ( down !== '1' ) down='0'
 if ( down == "1" ) prm="down"
 else prm="up"
 var IdCmb=Id+"cmb"+prm
 
 var el=self.document.getElementById(IdCmb)
 //alert("ScrollComb.Id="+Id+" prm="+prm+"  el="+el)

 if ( el == null)  { clearTimeout(cmbboxtt) ; return }
 //alert("ShowComb")
 ShowComb(Id,down)
 cmbboxtt=setTimeout("ScrollComb('"+Id+"','"+down+"')",200)
}

function ClickCmbBox(el,to,ind,proc)
{ 
 if ( typeof proc =='undefined' ) proc=""
 //alert("ClickCmbBox.proc="+proc+" to="+to+" ind="+ind)
 var idelto="td"+to
 var elto=GetId(idelto)
 var tbto=GetId("tb"+to)

 var tbel=GetId("divcmbbox"+to)

 if ( tbto == null || tbto == undefined ) return
 if ( tbel == null || tbel == undefined ) return

 //alert('idelto='+idelto +' elto='+elto+' elid='+el.id )
 if ( elto == null || elto == undefined ) return
 var prm="w4cmbbox.ClickCmbBox;"+to+";"+ind 
 //alert("prm="+prm)
 var vl=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) N A S A=$$SETCUR^W4CMBBOX(PRM) S:A="" A="<PUSTO>" W A' varName='PRM' varValue='prm' />
 //alert("vl="+vl)
 if ( vl.substr(0,1) == "<" )
 {
   MsgA(vl.substr(1))
   return
 }

 if ( proc !== "" )
 {
   //alert("proc="+proc)
   eval(proc)
   return
 }

 elto.innerHTML=unescape(vl)
 tbel.style.display="none"
} 


function CmbHdClick(Id)
{

 var el=GetId("tb"+Id)
 if ( el == null || el == undefined ) return ; 
 var cel=el.getBoundingClientRect()

 var wd=cel.width

 var cmb=GetId("divcmbbox"+Id)
 CloseAllCmbBox("divcmbbox"+Id)

 if ( cmb.style.display == "block" )
 {
   cmb.style.display="none"
   return
 }

 if ( cmb == null || cmb == undefined ) return ;

 var prm="CmbHdClick;"+Id+";WIDTH="+wd
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$UPDPRM^W4CMBBOX(PRM)' varName='PRM' varValue='prm' /> 
 //alert("prm="+prm+" a="+a)
 a=Trim(a)

 if ( a.substr(0,1) == "<" )
 {
   MsgA(a.substr(1))
   return
 }

 ShowComb(Id,'0')

 cmb.style.top=cel.top+(+cel.height)-1
 cmb.style.left=cel.left
 cmb.style.width=wd
 cmb.style.display="block" 
}

function CloseAllCmbBox(ThisId)
{
 if ( typeof ThisId == 'undefined' ) ThisId = ""
 //alert("ThisId="+ThisId+" ThisId.length="+ThisId.length)

 var i,idel
 var arr=document.querySelectorAll('*')

 for ( i=0 ; i<arr.length ; i++ )
 {
  idel=arr[i].id
  if ( ThisId == "" || idel !== ThisId )
  {
   if ( idel.indexOf("divcmbbox") > -1 )
   {
    //alert(idel+" idel.length="+idel.length)
    arr[i].style.display = "none"
   }
  }
}
}



