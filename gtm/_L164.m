%L164(str) ; [ 14.05.24 16:09 ] [ 
  new out,i,j,c,lookup
  set lookup="ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"
  set out=""
  for i=1:1:$L(str) do
  . set c=$A(str,i)
  . set j=(c#64)+1
  . set out=out_$E(lookup,j)
  if $L(str)#3 do
  . set out=out_$E("==",1,3-$L(str)#3)
  quit out
 
 
