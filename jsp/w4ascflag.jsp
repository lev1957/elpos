
function GetAscFlag()
{
 var a=getCookie('TOAI'+GetJB())
 return a
}

function ClearAscFlag()
{
 setCookie('TOAI'+GetJB(),"",0)
 var prm="w4hzord.ClearAscFlag"
 var a=<m:serverExec expr='D KILL^%W1PRM("TOAI") W 1' varName='PRM' varValue='prm' />
}

function SetAscFlag(i)
{
 setCookie('TOAI'+GetJB(),i,1)
 var prm="w4hzord.SetAscFlag;"+i
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D PUT^%W1PRM("TOAI",PRM) W 1' varName='PRM' varValue='prm' />
 GetId("LV0"+i).style.backgroundColor="yellow"
}




