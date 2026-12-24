
<!-- ----------------- w4pizza.jsp --------------- -->
function ClickPizza(idtd,nom,prz,Bga,Max,div)
{
  if ( typeof prz== 'undefined' ) {prz="";}
  if ( typeof nom== 'undefined' ) {nom=0;}
  if ( typeof Max == 'undefined' ) {Max=0;}
  if ( typeof Bga == 'undefined' ) {Bga=0;}
  if ( typeof div == 'undefined' ) {div=4;}

  Max=parseInt(Max)

  //alert ("w4pizza.ClickPizza: itdt="+idtd+" nom="+nom+" prz="+prz+" Bga="+Bga+" Max="+Max )

  var eltd=GetId(idtd)
  if (eltd == undefined || eltd == null ) return ;

  if ( Bga > 0 && prz== "" && parseInt(Max) >0 )
   {
    var prm="w4pizza.ClickPizza;"+Bga+";"+Max+";"+idtd+";"+div

    var toomuch=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$PIZZATOOMUCH^W3HZTSF(PRM)' varName='PRM' varValue='prm' />   

    //alert("w4pizza.ClickPizza: toomuch="+ toomuch )

    if ( toomuch == '1' )
     { 
      MsgA("QNTOOMUCH",Max);
      return
     }
   }

  if ( nom < (+div+2) && nom > 0 ) 
   {

    ClickPizza1(idtd,nom,prz,Bga,Max,div)

    prm="w4pizza.ClickPizza;"+idtd+";"+prz+";"+div+";<m:out expr='$S($$LVTXT^W3HZTSF=1:4,1:3)'/>"
    var qnt=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$SETPIZZA^W3HZTSF(PRM)' varName='PRM' varValue='prm' />   
    //alert("qnt="+qnt +" nom="+nom+" div="+div )
    if ( +nom ==  (+div+1) )
     {    
       var idtd1
       for ( var i=1; i< (+div+1) ; i++ )
        {
          idtd1=idtd.substr(0,idtd.length-1)+i
          //alert("idtd1="+idtd1+" prz="+prz )
          ClickPizza1(idtd1,i,prz,Bga,Max,div)
        }

       CheckSelPizza(idtd,qnt)
       //if ( Bga > 0 ) { SetTotPz(Bga) }
       return
     }

     var fullnom =+div+1

     if ( qnt == div ) // -- all choiced --> fullicon red
      { ClickPizza1(idtd.substr(0,idtd.length-1)+fullnom, fullnom,"",Bga,Max,div) }

     
     if ( qnt < div )  // not all choiced --> full icon blue
      {
       ClickPizza1(idtd.substr(0,idtd.length-1)+fullnom, fullnom,"c",Bga,Max,div)
      }

     CheckSelPizza(idtd,qnt)
     //if ( Bga > 0 ) { SetTotPz(Bga);}
   }
  
}

function ClickPizza1(idtd,nom,prz,Bga,Max,div)
{
    var prz1
    if ( prz == "" ) prz1="c"
    else prz1=""

    var eltd=GetId(idtd)
    if (eltd == undefined || eltd == null ) return ;

    //alert("img="+img+"  nom="+nom+"  prz="+prz+"  idtd="+idtd )

    var prm="w4pizza.ClickPizza1;"+idtd+";"+nom+";"+prz1+";"+div+";"+Bga+";"+Max
    //alert("prm="+prm)
    var img=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) S A=$$PIZZAIMG^W3HZTSF(PRM) S:A="" A="<PUSTO>" W A' varName='PRM' varValue='prm' />
    img=Trim(img)
    //alert("img="+img)
    if ( img == '<PUSTO>' ) img=""
    eltd.innerHTML=img+"&nbsp;"

    var ln=idtd.substr(5)
    ln=ParseTxt(ln,"img",1,1)
    var prm="w4pizza.ClickPizza1-1;"+ln
    //alert("idtd="+idtd+" ln="+ln+" prm="+prm)

    var qn=<m:serverExec expr='S PRM=+$$^W4PRMSRV(PRM) S A=$$QNPZ^W3HZTSF(PRM) S:A="" A="<PUSTO>" W A' varName='PRM' varValue='prm' />
    qn=Trim(qn)
    //alert("qn="+qn)
    if ( qn == "<PUSTO>" ) qn=0
 
    var elid="idad"+ln
    var el=GetId(elid)
    //alert("el="+el+" qn="+qn)
    if ( el !== null && el !== undefined && !isNaN(qn) )
    {
      if ( +qn >0 ) 
      {
        el.style.color="<m:out expr='$$^W4GETCLR("FGADDNMCH")' />"
        el.style.fontWeight="bold"
      }
      if ( +qn <1 ) 
      {
        el.style.color="<m:out expr='$$^W4GETCLR("FGADDNM")' />"
        el.style.fontWeight="bold" //normal"
      } 
    }
}


function CheckSelPizza(idtd,a)
{
  var line=ParseTxt(idtd,"pizza",2,2)
  line=ParseTxt(line,"img",1,1)
  //alert ("line="+line)

  var sel=document.getElementById("sel"+(+line+1));

  if (sel !==undefined && sel !== null )
   {
    if (a > 0 ) {sel.disabled=false}
    else {sel.selectedIndex=0 ; sel.disabled=true}
   }
}




