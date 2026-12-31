;
; HLPIDX.CMD -- lines for the system startup command file (doc/xhelp.md 5.5).
; HLPIDX.TSK is in LB:[1,1]. The clock queue is empty after a boot, so the
; index is built now and then every day at 03:00. Run as a privileged
; task: it writes LB:[1,2]HELP.IDX.
;
INS LB:[1,1]HLPIDX
RUN HLPIDX
RUN HLPIDX 03:00:00/RSI=24H
;
; After a manual edit of a help file, RUN HLPIDX again. Old index versions
; are removed with:  PIP LB:[1,2]HELP.IDX/PU
