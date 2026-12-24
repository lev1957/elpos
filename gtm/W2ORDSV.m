W2ORDSV ; [ 25.04.07 10:35 ] [
 ;         1    2       3        4        5      6      7   8   9   10
 D STRUCT
 ;
 D ^%W2ARG
 ;
 I 'NORD S NORD=$O(^W2ORD(99999999),-1)+1
 ;          1          2          3            4
 N DT S DT=$$^%L1DC(DATEdd_"."_DATEmm_"."_DATEyy,3)
 N ST S ST=""
 ;
 F J=1:1:$L(STRUCT,"\") D
 .N NM S NM=$P(STRUCT,"\",J) Q:NM'?."%"1U.E
 .S ST=$G(@NM)_"\"
 ;
 S ^W2ORD(NORD)=ST
 ;
 D KILL^%W2ARG
 Q
STRUCT ;
 S STRUCT="DT\AIRLINE\FLIGHTNO\DEPARRTM\SURNAME\INITIAL\MR\MRS\MISS\MSTR\"
 ;                    11          12         13     14
 S STRUCT=STRUCT_"TIMEJOBDET\TIMEJOBCOMP\ONOFFJET\STANDNO\"
 ;                 15    16       17   18    19   20
 S STRUCT=STRUCT_"WCHR\TERMTRANS\WCHS\UNMIN\WCHC\MAAS\"
 ;                 21   22    23   24   25    26    27    28
 S STRUCT=STRUCT_"MSCP\UNGD\HTLBUS\BUS\TAXI\CARHIRE\HEX\LCTPBUS\"
 ;                  29           30        31      32       33
 S STRUCT=STRUCT_"ONWARDFLIGHT\COMMENTS\STAFFNO\STAFFNAME\AUTHOR"
 ;
 Q
