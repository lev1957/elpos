
function Sort()
{
 var hrf=self.location.href
 hrf=HrefWithoutPrmS(hrf,"&SORT")

 if ( GetId("Sort").checked )
 {
  hrf=hrf+"&SORT=1"
 } 

 MsgI("WAIT")

 setTimeout(function(){self.location.replace(hrf)},400)
}

