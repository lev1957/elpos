W4FAXSTA(PRM) ; [ 24.09.19 14:00 ] [ 23.09.19 10:38 ] [ 
 N (JB,%ARG,%REM,PRM)
 S DLM="~"
 S HZ=$P(PRM,DLM)
 S FAX=$P(PRM,DLM,2)
 S MSD=$P(PRM,DLM,3)
 S STA=$P(PRM,DLM,4),STA1=""
 ;
 F I=1:1 S T=$T(STAT+I) Q:T=""  Q:T[" Q  ;"  I STA=$P(T,";",2) S STA1=$P(T,";",3)
 ;
 S GL=$$^W4MAIN("W4FAXSTA")
 S D=$P($H,",")
 S T=$P($H,",",2)
 S @GL@(D,T)=HZ_"~"_FAX_"~"_MSD_"~"_STA_"~"_STA1
 S $P(@$$^W4ORD@(HZ,"FAXSTA",IND),"~",2)=STA
 S $P(@$$^W4ORD@(HZ,"FAXSTA",IND),"~",3)=STA1
 S $P(@$$^W4ORD@(HZ,"FAXSTA",IND),"~",4)=D
 S $P(@$$^W4ORD@(HZ,"FAXSTA",IND),"~",5)=T
 Q
 ;
STAT ;
 ;0;SENT;
 ;1;ERRCMD;
 ;2;ERROPN;
 ;3;ERRMOD;
 ;4;BUSY;
 ;5;NODIAL;
 ;10;NO CAR;
 ;12;PAGE ERR;
 ;15;INTRPT;
 Q  ;
 
 
 
 
