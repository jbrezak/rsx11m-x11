run lb:[x11]ptyini
.; build the help index now and every day at 03:00 (no command line:
.; HLPIDX then uses LB:[1,2]HELP.IDX=LB:[1,2])
RUN HLPIDX
RUN HLPIDX 03:00:00/RSI=24H
