# X11 for RSX-11M-Plus

**NOTICE: This project uses agentic-generated code. Use at your own risk. If this isn't for you, look somewhere else.**

Native X11 clients for RSX-11M-Plus, written in MACRO-11 for a PDP-11 with split I/D space. They speak the X11 core protocol over TCP/IP to an X server on another machine (developed against XQuartz) and share one supervisor-mode library, so each client is small.

| Program | What it is |
|---|---|
| [RSXTERM](#rsxterm) and RSXVT | VT300-class terminal windows with their own MCR session |
| [XFB](#xfb-file-browser) | Files-11 file browser |
| [XFV](#xfv-file-viewer) | read-only file viewer (text and dumps) |
| [XHELP](#xhelp-help-viewer) | viewer for RSX `.HLP` help files |
| [XRMD](#xrmd-system-monitor) | live memory map and resource monitor |
| [XCLOCK](#xclock) | analog and LED clocks |
| [XCALC](#xcalc) | four-function calculator |
| [X11CTL](#x11ctl) | display, client, font and resource inspector |

<!-- toc -->

- [Requirements](#requirements)
- [RSXTERM](#rsxterm)
- [XFB: file browser](#xfb-file-browser)
- [XFV: file viewer](#xfv-file-viewer)
- [XHELP: help viewer](#xhelp-help-viewer)
- [XRMD: system monitor](#xrmd-system-monitor)
- [XCLOCK](#xclock)
- [XCALC](#xcalc)
- [X11CTL](#x11ctl)
- [Libraries](#libraries)
- [Build](#build)
- [Packages](#packages)
- [Start](#start)
- [License](#license)

<!-- /toc -->

## Requirements

- RSX-11M-Plus V4.6 on a PDP-11 with EIS and split I/D space (PDP-11/70 class), with TCP/IP.
- An X server that accepts TCP connections from the PDP-11 (XQuartz on macOS, or any X.Org server listening on TCP), with an `xhost` entry or a proxy that lets the PDP-11 connect.
- The package builds natively on the target, or on a host with the [rsx11m-tools](https://github.com/jbrezak/rsx11m-tools) cross tools (MACRO-11, linker, library tool, package builder).

## RSXTERM

RSXTERM opens an X11 terminal window on a real TT line with its own MCR session. It uses the invoking terminal's login UIC and prompts for that account's password. It is a VT300-class terminal: VT100 to VT300 levels, the VT340 keyboard and keypad, color, double-size rows, national character sets and a ReGIS graphics subset. Scrollback has an optional scrollbar. `HELP/RSXTERM` describes keys and switches.

![Color attributes](doc/images/rsxterm-color.png)
![Double-height and double-width rows](doc/images/rsxterm-doublesize.png)
![A login session](doc/images/rsxterm-session.png)
![ReGIS graphics](doc/images/rsxterm-regis.png)

A ReGIS program in the window: Stacklight, the falling-block game of [rsx11m-powertoys](https://github.com/jbrezak/rsx11m-powertoys), running with `STACKPP /REGIS`.

![Stacklight in RSXTERM](doc/images/stackpp-regis.png)

RSXTERM takes a TT unit from the pseudo-terminal pool (PTYCOM, initialized once per boot as described under [Start](#start)). Start the default 80×24 window, or give a geometry and a scrollbar side:

```text
RUN RSXTERM
RUN RSXTERM/CMD="RSXTERM /G=72X20 /SB=RIGHT"
```

`RUN RSXVT` selects the VT-driver backend. The switches are `/G=geometry`, `/SB=NONE|RIGHT|LEFT`, `/FG`, `/BG`, `/FN`, `/BF` and `/NA`; the X server's resource database can supply the defaults.

## XFB: file browser

XFB lists the Files-11 volumes mounted on the system in a tree on the left and the files of the selected directory on the right, in the style of a desktop file manager. A double click (or Return) enters a directory or opens a file in XFV; the right button opens a context menu, and Properties shows the name, dates, size, protection and attributes of a file.

![XFB](doc/images/xfb.png)
![XFB file properties](doc/images/xfb-properties.png)

```text
RUN LB:[X11]XFB/TASK=XFB
```

## XFV: file viewer

XFV shows one file, read only. Text files appear as text; every other file appears as a dump in octal words, hexadecimal bytes or RAD-50, chosen from the View menu. It reads with FCS only what the current view needs, so the size of the file does not affect its memory use. XFB starts it when you open a file.

![XFV hex dump](doc/images/xfv-hex.png)
![XFV text view](doc/images/xfv-text.png)

```text
RUN LB:[X11]XFV/TASK=XFV/CMD="XFV dev:[ufd]name.typ"
```

## XHELP: help viewer

XHELP shows RSX-11M help files (`.HLP`) as a tree of topics with the text of the selected topic beside it. Topics link to each other from the text, and Back, Forward, Up and Home move through the history.

![XHELP](doc/images/xhelp.png)

```text
RUN LB:[X11]XHELP/TASK=XHELP/CMD="XHELP DCL SET DEFAULT"
```

## XRMD: system monitor

XRMD displays the live system memory map in an X11 window: memory, pool and checkpoint use, the task summary, disk activity, mounted and offline devices, and a map of the tasks, commons and drivers in memory. The dark palette is the default; `/TH=LIGHT` selects the light one.

![XRMD](doc/images/xrmd.png)

```text
RUN XRMD
RUN XRMD/CMD="XRMD /TH=LIGHT"
```

## XCLOCK

XCLOCK displays a clock. The resource `xclock*face` chooses the face (`basic`, `maynard`, `led12` or `led24`), and button 3 opens a menu that changes it while the clock runs. Foreground and background colors come from the X server's resources.

![Basic face](doc/images/xclock-basic.png)
![LED face](doc/images/xclock-led12.png)

```text
RUN XCLOCK
```

## XCALC

XCALC is a four-function calculator with a Motif-style keypad. Use the keys with the mouse, or type digits and operators.

![XCALC](doc/images/xcalc.png)

```text
RUN XCALC
```

## X11CTL

X11CTL connects to the configured X server and reports on it. It has no window.

```text
RUN X11CTL
X11CTL> SET DISPLAY host:0
X11CTL> SHOW DISPLAY /FULL
X11CTL> SHOW CLIENTS
X11CTL> SHOW FONTS pattern
X11CTL> SHOW RESOURCES
X11CTL> SET RESOURCES /MERGE file
```

`SET DISPLAY` names the X server the other clients use. `SET RESOURCES` loads a resource file into the server (for example the colors and the clock face).

## Libraries

| Library | Role |
|---|---|
| X11RES | the supervisor-mode resident library that holds the protocol code; every client links to it |
| X11LIB | request encoders, events, fonts, keyboard mapping and ICCCM hints for the clients (`X11LIB.OLB`, `X11.MLB`) |
| XWLIB | the Motif-style widget set: main window, frame, buttons, scrollbars, menus, icon grid, tree, tooltips and message dialogs (`XWLIB.OLB`) |
| PTYCOM | the pseudo-terminal pool that gives each RSXTERM window a TT unit |

## Build

The build model is `rsx11m.build.json`. With the rsx11m-tools cross tools on the path, `rsx11m-build rsx11m.build.json` assembles and links every task and library on the host. The native MKE makefiles (`makefile.x11`, `makefile.pty`, `tests.mke`) build in `[X11]` on the target with `MKE/MAKEFILE:MAKEFILE.X11`.

## Packages

The release is split into RPM packages (`tools/*.rpm`, built with `mkpkg` from rsx11m-tools); each depends on X11:

| Package | Contents |
|---|---|
| X11 | `X11RES`, `X11CTL`, `X11LIB.OLB`, `XWLIB.OLB`, `X11.MLB`, help |
| XTERM | RSXTERM, RSXVT, RTSETW (the Set-Up dialog), PTYCOM, PTYINI, PTYINP (pool diagnostic) |
| XFILE | XFB and XFV |
| XHELP | XHELP |
| XRMD | XRMD |
| XCLOCK | XCLOCK |
| XCALC | XCALC |

Installing X11 installs the `X11RES` library on boot; installing XTERM installs PTYCOM.

## Start

The XTERM package installs PTYCOM and runs PTYINI at boot, which brings the pseudo-terminal pool online. Without the RPM boot, run PTYINI yourself once per boot. Then point the clients at the X server and start a client:

```text
RUN SY:[X11]PTYINI
RUN X11CTL
X11CTL> SET DISPLAY host:0
RUN RSXTERM
```

PTYINP is a read-only diagnostic. It prints the state of the pseudo-terminal pool (the PTYCOM slot directory and the status of each unit) without changing anything; run it when an RSXTERM window does not start.

After any rebuild of the X11RES library, remove and reinstall it and the tasks that link to it.

## License

BSD 2-Clause. See [LICENSE](LICENSE).
