%L1IND(GLOB,NI) ; (NI -  IND NUMBER) [ 27.07.26 18:41 ] [ 14.04.22 17:52 ] [ 01.04.20 04:56 ] 
  N I,I2,FLGRS,NIND,IND
  I $E(GLOB,1,2)="^[" S GLOB=$P(GLOB,"]",2,200)
  I $E(GLOB,1,2)="^|" S GLOB=$P(GLOB,"|",3,200)
  S IND="",FLGRS=0,NIND=1
  F I=1:1:$L(GLOB) Q:$E(GLOB,I)="("
  S I2=I
IND2 S I2=I2+1 I I2>$L(GLOB) Q $S(NIND=NI:IND,1:"")
  I $E(GLOB,I2)="""" S FLGRS=1-FLGRS G IND2
  I $E(GLOB,I2)=",",'FLGRS S NIND=NIND+1 Q:NIND>NI IND  S IND="" G IND2
  I $E(GLOB,I2)=")",'FLGRS Q $S(NIND=NI:IND,1:"")
  S IND=IND_$E(GLOB,I2) G IND2
  Q ""
 ;
GL(REF,NI) ;
 N GL,LEN
 S LEN=$L(REF,",")
 S GL=$P(REF,"(")
 I LEN<3 Q GL
 S GL=GL_"("
 N I F I=1:1:NI I I'>LEN D
 .N IND S IND=$$%L1IND(REF,I) Q:IND=""
 .S GL=GL_""""_IND_""","
 I $E(GL,$L(GL))="," S GL=$E(GL,1,$L(GL)-1)
 S GL=GL_")"
 Q GL
 
 
 
 
 
 
 
 
 
