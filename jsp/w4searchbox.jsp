<html>
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<style>
div {
  position:absolute;
  top:0px;
  left:0px;
  width:100%;
  height:100%;
  font-family: Verdana, Arial, Helvetica, sans-serif;
  font-size: 11pt;
}

</style>

<script>
<%@ include file="w1prcg.jsp" %>

function ResetPos()
{
 parent.getSelection().empty()
 /*
  var a=true
  while ( a )
  {
    var txtreset="<m:out expr='$$GETP^%W1PRM("RESETPOSTXT")' />" 

    if ( txtreset == "" ) txtreset = "       "
    a= parent.find(txtreset,false,true)
  }
*/
}

function OnKeyPress(ev)
{
  if (ev.keyCode == 13 || ev.which == 13 )
  {
    var el=GetId("findfrw")
    if ( el !== null && el !== undefined )
    {
      setTimeout("GetId('findfrw').click()",100)
    }
  } 
}

function OnLoad()
{
  ResetPos()
  GetId("findtxt").focus()
}
</script>

</head>
<body onLoad="OnLoad()" >
   <div dir="RTL" align="center" style="background-color:lightgrey;"
       <br><br>
       <m:out expr='$$^%W1DICT("SEARCH")' />&nbsp;
       <input id="findtxt" type="text" style="font-size:<m:out expr='$$^W3FSZ(12)' />" size="25" onClick="this.select()" onChange="ResetPos()" onKeyPress="OnKeyPress(event)" />&nbsp;
       <input type="button" id="findfrw" value=">" onClick="FindText('findtxt',false,parent)" style="text-align:center;width:<m:out expr='$S($$1024^W4WDSCR:25,1:25)' />px;height:<m:out expr='$S($$1024^W4WDSCR:25,1:25)' />px;background-color:lightgree;padding:3px" />
       <input type="button" id="findbck" value="<" onClick="FindText('findtxt',true,parent)"   style="text-align:center;width:<m:out expr='$S($$1024^W4WDSCR:25,1:25)' />px;height:<m:out expr='$S($$1024^W4WDSCR:25,1:25)' />px;background-color:lightgree;padding:3px" />
    </div>
</body>
</m:session>
</html>








