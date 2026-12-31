.; Install the PTYCOM
.TESTPARTITION PTYCOM
.PARSE <EXSTRI> "," JUNK JUNK JUNK LOC JUNK
.IF LOC = "NSP" INS LB:[X11]PTYCOM/UIC=[1,54]/PRO=[RW,RW,,]
.; Install the X11RES supervisor-mode library (a region with code, in GEN)
.TESTPARTITION X11RES
.PARSE <EXSTRI> "," JUNK JUNK JUNK LOC JUNK
.IF LOC = "NSP" INS LB:[X11]X11RES/RON=YES
.; install the x11ctl client
.IFNINS ...X11 INS LB:[X11]X11CTL/TASK=...X11
.; install RSXTERM's Set-Up dialog worker (a prototype task, ...RTT)
.IFNINS ...RTT INS LB:[X11]RTSETW
.; install the help index builder
.IFNINS HLPIDX INS LB:[X11]HLPIDX