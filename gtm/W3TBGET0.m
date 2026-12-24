W3TBGET(UR,FUNC,PARAMS,MYMSD) ; [ 17.01.23 18:38 ] [ 14.08.13 12:37 ] [ 26.11.12 16:49 ] 
 N (UR,FUNC,PARAMS,NOMTB,MYMSD)
 ;
 S NOMTB=$O(^[$$^W3MAIN]TMPBISA(+$H,999999),-1)+1
 ;
 S PARAMS=$G(PARAMS)
 S HEADER="""Content-Type:Application/xml"""
 ;;S POST="@/pos/10bis"
 S POST="@"_^[$$^W3MAIN]W3MAIN("WEBL")_MYMSD_"/10bis/10bis"
 D ^%L1TS
 ;;S URL="https://www.10bis.co.il/services/testservice.svc/testxml/"
 S URL="https://www.10bis.co.il/services/resservice.svc/xml/"
 ;;S CMD="curl -m 15 -N  -s -H "_HEADER_" -d "_POST_" "_URL_FUNC_"/"_PARAMS
 S CMD="curl -s -H "_HEADER_" -d "_POST_" "_URL_FUNC_"/"_PARAMS
 S CMD=CMD_" | xmllint --format --encode cp862 - "
 S ^DIMA=CMD
 S CON="TBIS"
 D MYDVN^W3TB
 O CON:(COMMAND=CMD:READONLY)::"PIPE"
 K ^[$$^W3MAIN]TMPBISA($H-40)
 U CON S I=0
 I FUNC'="ChangeOrderStatus" D
 .S GL="^[$$^W3MAIN]TMPBIS(MYDVN,UR)"
 .K @GL
 .;;F  R A Q:$ZEOF  S I=I+1,@GL@(I)=$TR(A,TSS,TS0)
 .F  R A Q:$ZEOF  S I=I+1,@GL@(I)=A
 .I $G(NOMTB) M ^[$$^W3MAIN]TMPBISA(+$H,NOMTB)=^[$$^W3MAIN]TMPBIS(MYDVN) D COMP(+$H,NOMTB,UR)
 C CON
 Q
 ;
COMP(H,NOMTB,UR) ;
 Q:'$G(NOMTB)
 N GL,NOMPREV,I
 S GL="^[$$^W3MAIN]TMPBISA(H)"
 S NOMPREV=$O(@GL@(NOMTB),-1)
 I 'NOMPREV Q
 N OK S OK=1
 F I=1:1 Q:'$D(@GL@(NOMTB,UR,I))  D  Q:'OK
 .I $G(@GL@(NOMTB,UR,I))'=$G(@GL@(NOMPREV,UR,I)) D
 ..I $G(^(I))["<ResponseTime" Q
 ..S OK=0
 Q:'OK
 ;;U 0 W "K "_NOMTB_","_UR,!
 S ^W3TBKL(H,NOMTB,UR)=$H
 K @GL@(NOMTB,UR)
 Q
 
