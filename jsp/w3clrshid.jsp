
<!-- ----------------- w3clrshid.jsp --------------- -->
function ClearSHID()
{
 prm="w3clrshid"
 var a=<m:serverExec expr='D KILL^%W1PRM("SHID"),KILL^%W1PRM("MVLN") W 1' varName='PRM' varValue='prm' />   
}

