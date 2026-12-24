%L1READY(%PORT) ; [ 16.06.10 09:53 ] [
  I $G(%PORT)="" Q "?"
  Q 250
  Q $&libserial.getdsr(%PORT)
