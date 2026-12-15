# ChoralRoot on the M-Vave SMK-37

ChoralRoot also builds for the M-Vave SMK-37, a 37-key controller with the same chip as the FM-1 (JieLi AC791N, 1 MiB
of flash). The FM-1 build is unchanged; everything for the SMK-37 is behind `BOARD_SMK37`. On the SMK-37 it is the
same ChoralRoot: the same sounds and engines (GRAIN among them), screens, boot and [manual](docs/MANUAL.md), with
velocity-sensitive keys, the chord block and the performance modes on the pads, and the SMK-37's extra controls.

**Status: 0.47-smk37: 0.39-smk37 was tested on SMK-37s by their owners; the resource region new in 0.40-smk37 has not yet run on one (below).** The port is genkigenki's (M. Geisler, genkigenki / makkuro:
[PR #14](https://github.com/Quixotic7/ChoralRootFM1/pull/14) and the porting guide
[fm1-to-smk37](https://github.com/genkigenki/fm1-to-smk37)), brought onto 0.24-beta2 here and built from the FM-1's
releases since (0.47 now). Several SMK-37 owners have run these builds and report that they work, so since 0.29.2-smk37
they are full releases, not pre-releases. The maintainer still has no SMK-37: the project has not tried anything on
this page on a unit itself, and new features reach it through the testers. What only a unit can answer is listed under
[What to test](#what-to-test). Report what you find in the project's issues.

## Supported models and packages

All of them are the same hardware; each package carries its model's name, so M-Vave's updater still takes the unit's
factory package afterwards. The test packages (`build/release-smk37/`, see [Build](#build)):

| Model | Package | Identity |
| --- | --- | --- |
| SMK-37 Pro (and the Starrykey 37 Play) | `choralroot-0.47-smk37.fwsc` | `SMK-37 Pro_920` |
| SMK-37 Elite | `choralroot-0.47-smk37-elite.fwsc` | `SMK-37 Elite_920` |
| MKE-P37 | `choralroot-0.47-smk37-mke.fwsc` | `MKE-P37_920` |

Each has a `-1core` twin (`choralroot-0.47-smk37-1core.fwsc`, ...): the same firmware on one processor core, for
a unit that crashes or freezes with the standard package (as the FM-1's, [docs/DUALCORE.md](docs/DUALCORE.md)). The
version a player sees (the splash, Options > Version, `fm1_install.py --info`) is `ChoralRoot 0.47-smk37`
(`... 1-core` for the twin). 0.47-smk37 is the FM-1's 0.47: a PERF tap or a Strum knob leaves the chord you hold ringing and plays the next chord the new way (Options > Perform Switch), the drums' Drive and Filter work again, and Bluetooth links to a CME WIDI hold at a distance ([docs/releases/0.47.md](docs/releases/0.47.md)). 0.46-smk37 was the FM-1's 0.46, which plays as 0.45 (its changes are ChoralRoot's on the Ableton Move, [docs/releases/0.46.md](docs/releases/0.46.md)). 0.45-smk37 was the FM-1's 0.45, fixes from flariut: steadier TRS MIDI in and clock, USB Host for a Digitone II, 48 kHz USB audio on the host's clock, no automatic save while a computer records it, editor requests no longer dropped, the popups' stripes ([docs/releases/0.45.md](docs/releases/0.45.md)). 0.44-smk37 was the FM-1's 0.44 with the SMK-37's first released **Bluetooth MIDI** ([Bluetooth MIDI](#bluetooth-midi); the beta was v0.41-beta.ble1-smk37) and its second resource region, which the installer writes with the firmware: the Full keyboard names the chord its notes make (issue 61) and the Keyboard view lights every held note ([docs/releases/0.44.md](docs/releases/0.44.md)). 0.43-smk37 was the FM-1's 0.43, which plays exactly as 0.42 on the keyboard: what 0.43 added was ChoralRoot on the Ableton Move in RemoteFM1 ([docs/releases/0.43.md](docs/releases/0.43.md)). 0.42-smk37 was the FM-1's 0.42: progressions the Ripchord way, a key playing a whole stored chord, on the SMK-37's 37 keys from C3 with the pads as the chord keys, KEY's tap switching between the progression and the chord pads, and the device manager importing Ripchord presets ([Progressions](#progressions), [docs/releases/0.42.md](docs/releases/0.42.md)). 0.41-smk37.1 was 0.41-smk37 with Options > System > Calibrate Wheels, which teaches the pitch and mod wheels their rest, their ends and which way is up ([The wheels](#the-wheels)); the FM-1's 0.41 is unchanged. 0.41-smk37 was the FM-1's 0.41: each drum's own Chorus, Delay and Reverb sends, Level, Drive and Filter on the Kick, Snare and Hats Mix pages, and the drums on the second core ([docs/releases/0.41.md](docs/releases/0.41.md)). 0.40-smk37 was the FM-1's 0.40: the drums on the metronome's keys (a Grids beat, six CoralFlower kits, the SEQ menu's pages and FX sends), the click following MASTER and the beat off at power-on ([docs/releases/0.40.md](docs/releases/0.40.md)). **New on the SMK-37 and not yet run on one: its own resource region** (flash 0x9D000..0xA8FFF: the fonts M, CRX and CRB, the drums' kits and Grids' map; 35 KB of app space freed), which the installer now writes with the firmware: a new install path. Please report how the first install, the splash, the fonts and the drums look, and anything odd, in the project's issues. 0.39-smk37 was the FM-1's 0.39 without MIDI Roots and MIDI Keys (the FM-1's only): the Options in groups (Play, Chords, Keys, MIDI, Screen, Audio, System, then Reset Settings; SELECT picks a group, OCT+ opens it, OCT- goes back) that reopen where you left them ([docs/releases/0.39.md](docs/releases/0.39.md)). 0.38-smk37 was the FM-1's 0.38: chords that glide into each other in POLY, a Glide of up to 30 s that shows the time it really takes (issue 46), and two notes that could keep sounding after LATCH off with Snap or under Free fixed ([docs/releases/0.38.md](docs/releases/0.38.md)). 0.37-smk37 was the FM-1's 0.37: MIDI note names explained (the screen's C4 is note 60; a DAW that calls 60 C3 reads every note an octave lower), Bass Solo following the octave you play (issues 40 and 43), loops that stay locked to MIDI Clock In however the pulses arrive (issue 39) and the PERF knobs in the same places across modes (issue 26) ([docs/releases/0.37.md](docs/releases/0.37.md)). 0.36-smk37 was the FM-1's 0.36: Key Mode's 21 more scales (the modes, pentatonics, blues, bebop, whole tone, diminished, eastern scales and Barry Harris's 6th-diminished), KNOB 2 in the KEY layer going through all 23 and the MIN / MAJ pads, tapped again, stepping to the next scale of their kind ([docs/releases/0.36.md](docs/releases/0.36.md)). 0.35-smk37 was the FM-1's 0.35: the Bass PERF layer's Follow (the bass performs the chords' mode and parameters, step for step) and ARP held in either PERF layer switching to the other ([docs/releases/0.35.md](docs/releases/0.35.md)). 0.34-smk37 was the FM-1's 0.34: Chord and Bass Perform, the chords and the bass each with their own performance mode (CHORD held + ARP: the bass's), and the BASS layer's keys play until GLO turns them into its shortcuts ([docs/releases/0.34.md](docs/releases/0.34.md)). 0.33-smk37 was the FM-1's 0.33: Options > MIDI CC (In by default) lets a CC set a parameter of the chord or the bass sound, and with Out a knob or a fader turned on one sends its CC; the master filter can work on the chords or the bass alone; the audio starts right after power-on, as on the FM-1, where that took away a pop ([docs/releases/0.33.md](docs/releases/0.33.md)). 0.32-smk37 was the FM-1's 0.32: the flash driver waits out an erase or a write that takes longer than expected instead of cutting it short ([docs/releases/0.32.md](docs/releases/0.32.md)). 0.31-smk37 was the FM-1's 0.31 without its USB Host (the FM-1's only): when the
computer goes with notes held (a cable pulled, a computer asleep), the keyboard lets go of the notes MIDI was holding
([docs/releases/0.31.md](docs/releases/0.31.md)). 0.30-smk37 was the FM-1's 0.30 on the SMK-37 without its Bluetooth (the FM-1's only):
incoming MIDI start, continue and stop work as the PLAY button with MIDI Clock Out too, and a start restarts the Arp
([docs/releases/0.30.md](docs/releases/0.30.md)); the crash screen reads CHORALROOT CRASH; the sounds of 0.21's
format are no longer moved into the pool (below). 0.29.2-smk37 added [the TRS jack's MIDI out](#the-trs-jack) (issue 42) and the FM-1's
0.29.1 and 0.29.2 (the flash chip of newer units, 0xB36014; a loop that follows MIDI Clock In keeps time with the
pulses: [docs/releases/0.29.2.md](docs/releases/0.29.2.md)) to 0.29-smk37, the FM-1's 0.29 on the SMK-37 ([docs/releases/0.29.md](docs/releases/0.29.md):
FIZZ's engine in FM TONE, the Digitone II's filter types picked by holding SCALE, the SMK's SEL; FM TONE's chords
on both cores), with everything of 0.27-smk37.1 (the pedal jack, K1's volume) and 0.27-smk37, the FM-1's 0.27 ([docs/releases/0.27.md](docs/releases/0.27.md):
with Dual Core On, VA and FM6 chords shared between the two cores and the VA's code in RAM, the same sound bit for bit;
the screen's background pure black), with everything of 0.25-smk37 (GRAIN's MORPH a blend of the two sources,
[docs/releases/0.25.md](docs/releases/0.25.md)) and of 0.24-beta3-smk37.1, genkigenki's fix for the stock firmware's
mapping among it (below, "If every key sends the same note after going back"). The FM-1's chord layout options
(Chord Keys, SUS Window, Full K Shorts, MIDI Keys) are hidden on the SMK-37: its chord block is on the pads and every
key is a root.

## Controls

The manual still applies, with one change: the chord block's keys (DIM MIN MAJ SUS, 6 m7 M7 9, LOCK) are on the pads,
so the whole keybed plays roots. The SMK-37's buttons and knobs map onto the FM-1's. The screen keeps the FM-1's names
(SELECT, SEL, ENV, GLO, HOME, OCT-, ...); the table translates them.

| SMK-37 | ChoralRoot |
| --- | --- |
| Keys C3..C6 (all 37) | roots, with velocity: a chord with a chord pad held (or latched by LOCK), a note on the Full keyboard (notes held together there are named as the chord they make, GitHub issue 61); with the octave shift. Where the root keys pick (a layer's map, naming), D4..G5 pick as on the FM-1 |
| Pads 1-4 (top row) | DIM, MIN, MAJ, SUS: the chord types (white) |
| Pads 9-12 (bottom row) | 6, m7, M7, 9: the extensions (orange) |
| Pad 13 | LOCK (blue; as B3: tap to switch it, hold for the LOCK layer) |
| The chord pads and LOCK | they are the FM-1's chord keys: a pad holds its function while it is held, pads combine as the keys do, LOCK latches them as on the FM-1, MIN / MAJ pick the scale in the KEY layer (tapped again, the next scale of their kind: new in 0.36, [MANUAL.md](docs/MANUAL.md) "Scales"). Bright while held or latched (LOCK: while on), dim otherwise |
| Pads 5-8 (top row) | the free-timing performance modes: Strum, Strum 2 Octaves, Slop, Harp (cyan) |
| Pads 14-16 (bottom row) | the tempo-synced performance modes: Arpeggiate, Arp 2 Octaves, Pattern (green) |
| The mode pads | the chord part's modes: a tap picks that mode and switches the performance on; the playing mode's pad again switches it off, as a PERF tap. Bright: the mode playing; dim: the others (none while the chord part is on Off). PERF (ARP) and the PERF layer show the same state |
| CHORD held + ARP | the Bass PERF layer (new in 0.34, GitHub issue 41): the bass's own performance mode and parameters, Off first, then Follow (the chords' mode and parameters, new in 0.35), as on the FM-1 with BASS (ENV) held + ARP ([MANUAL.md](docs/MANUAL.md) "Chord and Bass Perform"). The PERF tap is the one switch for both parts; ARP held in either PERF layer switches to the other |
| K1 | MASTER (volume): a turn shows the level; it is remembered across power-off |
| K2 / K3 / K4 | SELECT / ALGORITHM / PRESETS |
| K5..K8 | KNOB 1..4 (the SAVE menu and the naming help say K5..K8) |
| SCALE / CHORD / NOTE REPEAT | KEY (printed SEL) / BASS (ENV) / LATCH (LFO) |
| PARA / GLOBE | EDIT / OPT (GLO) |
| PATCH / BT | HOME / SAVE |
| FX / ARP / SEQ | FX / PERF (ARP) / SEQ |
| SEQ PLAY / SEQ REC | LOOP (PLAY; its light red with a loop in the slot, green while it plays) / REC |
| OCTAVE- / OCTAVE+ | OCT- / OCT+ |
| KNOB BANK | the view menu (as HOME held); again: closed. Lit while it is open |
| < / > | where SELECT picks or pages (a layer, a menu, the Options, the sound editor, the save dialog): its step back / forward, never the tempo; on the view: the view before / after. Lit where they page |
| FADER BANK | what the faders set: A the chord part's sends, B the bass part's (lit on B) |
| Faders 1..4 | the sends into Drive, Chorus, Delay and Reverb (the order of the FX layer's Sends page), shown as they move; a fader takes over only once it moves, also after FADER BANK |
| Pitch wheel | bends the chord and the bass part (their channels' bend range: 2 semitones unless set over MIDI); also sent on the CHORD and BASS MIDI channels ([The wheels](#the-wheels)) |
| Mod wheel | vibrato on both parts (5.5 Hz, up to half a semitone at the top) and the sounds' mod wheel source; also sent as CC 1 |
| Options > System > Calibrate Wheels | OCT+ teaches the pitch and mod wheels their rest, their ends and which way is up ([The wheels](#the-wheels)) |
| Pedal jack | Options > Pedal: `Sustain` (the default), a switch pedal holds the notes of both parts, sent as CC 64; `Expression`, an expression pedal sets both parts' expression, sent as CC 11 ([The pedal jack](#the-pedal-jack)) |
| TRS jack | MIDI out: everything USB MIDI sends, with or without a computer. Options > TRS MIDI Out: `On` (the default) or `Off` ([The TRS jack](#the-trs-jack)) |
| Options > Key Touch | `Dynamic` (the SMK-37's default): every key as played, its two contacts through the unit's factory curve; `Fixed`: every key at Options > Velocity (1..127). Velocity Sens shapes how much the velocity changes the level, as on the FM-1 |
| OCTAVE- held at power-on | update mode (OCTAVE-'s light flashes three times; install a package, or switch off and on) |
| OCTAVE- + OCTAVE+ held at power-on | HARDWARE CALIBRATION (the screen asks for the FM-1's names, the table above) |
| OCTAVE- + OCTAVE+ + PATCH held 5 s | update mode |

The SMK-37's button lights are on or off: the FM-1's dim glow of idle buttons does not show.

### The pedal jack

The 1/4" pedal jack works in one of two ways, set in Options > Pedal (kept by the global save, SAVE held). Nobody on
the project has an SMK-37, so it has not been tried with a real pedal: it learns what the pedal reads instead of
assuming it.

- **Sustain** (the default): a switch pedal, of either polarity. The reading at rest is learnt a moment after power-on
  and again whenever Options > Pedal is changed; the pedal is down when the reading moves far from it. While it is down,
  the keys' and pads' notes let go keep sounding on both parts (and the parts' notes from MIDI in, as their channel's
  own CC 64 does), until the pedal comes up; a note struck again under the pedal starts again. CC 64 goes out on the
  CHORD and BASS MIDI channels, and the notes' MIDI note-offs go out as you let go. Plug the pedal in before switching
  on: a normally-closed pedal plugged in later reads as held until you switch off and on or change the option.
- **Expression**: an expression pedal sets both parts' expression (CC 11: full at 127) and sends CC 11 on the CHORD and
  BASS channels. Toe down (a lower reading, as the stock firmware reads the jack) is more. The range is learnt as you
  move the pedal: after plugging it in, sweep it once heel to toe. Nothing is sent until the pedal moves, so an empty
  jack leaves the parts at full expression; pulling the pedal out puts them back at full.

### The wheels

Without a calibration the wheels learn as you play: the pitch wheel's rest is where it sits at power-on, and each
wheel's range grows to the farthest it has been moved since. A unit whose wheels read differently from the one this
was written on (another range, the mod wheel resting high, a wheel that reads the other way round) can play oddly
until then: the mod wheel full at rest, a bend that goes the wrong way or tops out early.

**Options > System > Calibrate Wheels**, OCT+, teaches them instead (no SAVE needed: it is kept at once, beside the
button calibration, and survives Reset Settings):

1. `let go`: take your hand off the pitch wheel, put the mod wheel all the way down, press OCT+.
2. `PITCH UP`: push the pitch wheel up to its end and let it spring back.
3. `PITCH DOWN`: the same, down.
4. `MOD UP`: the mod wheel up to its end, then back down.
5. `done`: OCT+ keeps it, OCT- throws it away. OCT- at any step cancels, and so do thirty seconds without input.

The wheels play nothing while it runs. Afterwards the bend is full a few steps short of each end, there is a dead band
round the rest as wide as the wheel's spring needed to come back (at least 12 readings), and the mod wheel is 0 at its
bottom and 127 at its top. A move too short to use (under 40 readings either way) shows `let go` again in orange: start
from step 1. Calibrate Wheels' line reads `pitch and mod: calibrated` once it has one. To go back to self-learning,
there is no button: a calibration is only replaced by the next one.

### The TRS jack

The SMK-37's 3.5 mm TRS jack is a MIDI output (there is no TRS MIDI IN). Everything ChoralRoot sends over USB MIDI also
goes out of it, with or without a computer on USB: the parts' notes on their MIDI channels (Options > MIDI Perform,
MIDI Bass, MIDI Raw Chord), the wheels, the pedal, and the clock when Options > MIDI Clock is `OUT` (Start, 24 pulses a
beat, Stop). Backups and sound dumps (SysEx) stay on USB, and nothing that comes in over USB is passed through. A TRS
Type A to DIN adapter connects a synth's MIDI IN; the SMK-37's jack was seen working with one into a Behringer TD-3
(issue 42).

Options > TRS MIDI Out turns it `Off` (kept by the global save, SAVE held): the jack then sends only what releases
notes it already played (note-offs, the sustain pedal up, all notes off, the pitch bend back to the centre), so
nothing it started is left on. The jack carries about 2,500 bytes a second (a note in about 1.2 ms). A burst bigger
than its 128-byte buffer drops whole note-ons and wheel steps, never note-offs; the clock goes ahead of waiting notes.

The driver is Skiff's (illuminus5, [Skiff](https://github.com/illuminus5/skiff), GPL-3.0), brought to ChoralRoot by
finlaysteven1-netizen ([issue 42](https://github.com/Quixotic7/ChoralRootFM1/issues/42)), after genkigenki's hardware
notes (UART1 TX on PC7, 31250 baud).

### Note names and octaves

The screen names notes with middle C (MIDI note 60) as C4, and the keys, the chords and MIDI out (USB and the TRS jack)
agree with it: the SMK-37's C4 goes out as note 60. A program that follows Yamaha's naming (Ableton Live, Logic, Cubase
and others) calls note 60 C3, so it shows every note an octave lower than the screen; nothing is sent wrong (issue 40).
The bass with Behaviour Solo now plays the chord's root in the octave you play it, the Register moving it by octaves,
so the three octaves of keys play three octaves of bass (issue 43, new in 0.37; until 0.36 Solo played the bass register's octave
from every key, two octaves under the keys at Register 0).

### Bluetooth MIDI

Since HISTORY 3y309 the SMK-37 has the FM-1's Bluetooth MIDI ([the manual](docs/MANUAL.md#bluetooth-midi)): Options >
MIDI > Bluetooth `On`, then switch the keyboard off and on (the radio starts only at power-on); it shows up as
`ChoralRoot XXXX`. Off by default. It carries the same MIDI as USB. The radio measures its own calibration at every
start, so it does not need the stock firmware's trims, which ChoralRoot's store replaced. Its record (the address, the
pairing) is at 0xF2000 / 0xF3000 ([Storage](#storage)); Forget Bluetooth clears the pairing, Flash Data the whole record.
The SMK-37 Pro and Elite have the radio; RemoteFM1's SMK build has run Bluetooth on them.

### Progressions

KEY layer page 2, Keyboard: Prog (new in 0.42, GitHub issue 64; MANUAL.md "Key Mode") works on all 37 keys: C3 plays
the progression's first key, C6 its 37th, and OCT- / OCT+ slide 12 keys along a longer one (a progression holds 48 keys
at most). The progressions are kept in their own flash object (Storage, below) and edited in the device manager. MIDI
Keys is not on the SMK-37, so only the keys play them here.

### What the FM-1 has and the SMK-37 does not

These came to ChoralRoot after the port was made and have no SMK-37 counterpart; they are left out rather than given
an invented meaning:

- **Aftertouch from the keys** (Key Touch `Vel + Aftertouch`, `Vel + Poly AT`): the SMK-37's keys have two contacts
  and no pressure, so Key Touch stops at `Dynamic`. (The pads sense pressure, but they are the chord block here.)
- **Velocity Curve** and **Aftertouch Sens**: they shape the FM-1's analog key sensing (`firmware/src/cr_sense.c`,
  [docs/VELOCITY.md](docs/VELOCITY.md)); their rows read `FM-1 only`. The SMK-37's velocity follows each unit's own
  factory curves instead.
- **The FM-1's key-sensing hardware** (the analog rows PA7 / PA8 and the velocity probe on PA10): on the SMK-37 PA8 and
  PA10 are the pads' and faders' analog inputs, so none of it is built in. The FM-1-only pins (the PA2 rail, the PH8 MIDI
  IN, the PB1 battery input) are never driven by the SMK build (genkigenki's board layer, `hal/smk_input.h`,
  `hal/fm1_lcd_hw.h`, the boot stub).

## Try it in the browser

ChoralRoot runs in the browser on RemoteFM1: <https://remotefm1.com/?fw=choralroot> (the SMK-37 installer links it too).
It is the FM-1 build, with the FM-1's panel: the chords, the sounds and the screens are the same firmware's, the
SMK-37's own controls (its pads, K1..K8, faders, wheels) are not there.

## Install

Have [M-Flasher](https://github.com/jvitkauskas/m-flasher) and M-Vave's stock package for your model ready first (see [Going back](#going-back-to-the-stock-firmware)).

**From the browser** (Chrome or Edge on a computer): the SMK-37 installer at
<https://quixotic7.github.io/ChoralRootFM1/webapp/smk37/>, linked from the project's site and README. Tick that you
accept the risk, connect the keyboard and
press Install: it picks your model's package (a Starrykey 37 Play gets the Pro's), checks its checksum before writing,
backs up a keyboard that already runs ChoralRoot to a file first, and finishes an interrupted install. It refuses an
FM-1 and other firmwares' update modes. The Single core choice above the button is for a keyboard that crashes or
freezes with the standard package.

**From the command line**: connect the keyboard by USB and run, with the package for your model:

```sh
python3 tools/fm1_install.py choralroot-0.47-smk37.fwsc
```

`fm1_install.py` needs `python-rtmidi` (`pip3 install python-rtmidi`). It checks that the package is for the connected
keyboard: an SMK-37 package is refused on an FM-1 and an FM-1 package on an SMK-37, on every path (the install, and
the resume of an interrupted one, which checks the update loader's model too). Any SMK-37 model's package may go on any
SMK-37 model (one hardware); install your own model's, so M-Vave's updater still knows the unit. As on the FM-1, an
install that was interrupted resumes: switch the keyboard on (or hold OCTAVE- while switching on) and run the install
again. The project's main web installer offers FM-1 releases only.

**The first start** clears any other firmware's data in ChoralRoot's flash areas (the store's owner tag,
[Storage](#storage)); this takes a few seconds once. The stock firmware's key, knob and fader mapping in USRFLASH is
kept until ChoralRoot first writes there; just before that write ChoralRoot erases the stock firmware's end marker
(the sector 0xEA000), so after a return to the stock firmware it rebuilds its factory mapping. A unit that ran genkigenki's earlier ChoralRoot
build for the SMK-37 keeps its settings, and a Velocity of `keys` becomes Key Touch `Dynamic`; its sounds were moved
into the sound pool by 0.24-beta2-smk37 .. 0.29.2-smk37 but are no longer by 0.30-smk37 and later (as on an FM-1 coming from 0.21):
to keep them, install 0.29.2-smk37 first, switch the keyboard on once, then install the newest.

## Going back to the stock firmware

**To switch to another firmware** (or from one to ChoralRoot): [M-Flasher](https://github.com/jvitkauskas/m-flasher) with the [M-Bootloader](https://github.com/jvitkauskas/m-bootloader), both for the SMK-37 Pro and
Elite. M-Flasher works through the chip's USB download mode whatever runs on the keyboard, backs up the whole flash
first and installs any firmware's `.fwsc` package; the M-Bootloader adds download mode from the keys (SEQ REC while
switching on) and a recovery menu. Back up ChoralRoot's data in its installer first.

**To restore the stock firmware completely:** install M-Vave's firmware package for your model with M-Vave's updater, M-UPGRADE. It works directly, because the
installed package keeps the keyboard's model name. The keyboard's calibration (USRTRIM, the factory key, pad and wheel
curves), Bluetooth pairing and key areas are never written by ChoralRoot, so they are as they were. The key, knob
and fader mapping is the one the stock firmware had, or its factory one once ChoralRoot has stored something in
USRFLASH (the stock firmware rebuilds it at its first start).

Going back to genkigenki's earlier ChoralRoot build (0.22) works too: it finds the sounds it had, but not the ones saved
on 0.24 (they are in the sound pool, which it does not know).

### If every key sends the same note after going back

The stock firmware keeps its key, knob and fader mapping in USRFLASH and trusts it as long as its end marker
(`usrdata` at 0xEAFF8) is there. Builds before the fix in 0.24-beta3-smk37.1 could leave that marker standing over
ChoralRoot's own data, and the stock firmware then reads ChoralRoot's data as its mapping: every key sends one note.
From the code, the units that can be affected are those that ran genkigenki's earlier ChoralRoot build for the SMK-37
(0.22, from his web installer) at any point: its first start cleared USRFLASH only up to 0xE5FFF, so the marker
stayed, and a later 0.24-beta2-smk37 or 0.24-beta3-smk37 kept it too (the same data family: no clearing). A unit that
went from the stock firmware straight to 0.24-beta2-smk37 or 0.24-beta3-smk37 had the marker erased at that first
start (their clearing reached 0xF0FFF), so its stock firmware rebuilds the factory mapping; if such a unit does show
one-note keys, please report it, because then the cause is something else.

**What recovers it:** install 0.24-beta3-smk37.1 or later, switch the keyboard on once (the first start finds the
marker over data that is not the stock mapping and erases it; nothing else of the stock firmware's is touched), then
go back to the stock firmware with M-UPGRADE as above. At its next start the stock firmware finds no marker and builds
its factory mapping again: every key its own note. A custom stock mapping you made before ChoralRoot is not brought
back (ChoralRoot's data had already replaced it). The stock firmware's own reset may also rebuild the mapping, but that
is not documented in the porting guide and has not been tried; the way above follows from the code.

## Storage

ChoralRoot writes only inside its own windows of the SMK-37's flash (`firmware/hal/fm1_flash_map.h`), and the flash
driver checks every erase and write against them and against the protected ranges a second time. What 0.22 stored keeps
the places of genkigenki's port; 0.24's favourites and sound pool take what was free, and the pool needs 7 sectors past
the port's USRFLASH window: the unlisted flash after the stock USRFLASH. The stock USRFLASH's last sector (0xEA000)
holds the stock firmware's end marker (`usrdata` at 0xEAFF8): ChoralRoot only ever erases that sector, once, before
its first write into USRFLASH, or at a start that finds the marker over anything but the intact stock mapping. A
pool sector that 0.24-beta2-smk37 or 0.24-beta3-smk37 kept there (their pool began at 0xEA000) moves to 0xF1000 at
the first start.

| Flash | What | Window |
| --- | --- | --- |
| 0x00000-0x03FFF | head (SPL, boot config) | never |
| 0x04000-0x9CFFF | the app area: the boot stub, the app, the commit marker | the update loader only |
| 0x9D000-0xA8FFF | the resource region (since HISTORY 3y295): the glyph data of the fonts M, CRX and CRB; 0.21's sound stores' place before (free since 3y231) | the update loader only (FL_RES) |
| 0xA9000-0xAAFFF | the FM6 bank (FL_DATA starts here since 3y295) | FL_DATA |
| 0xAB000-0xACFFF | the settings | FL_DATA |
| 0xAD000-0xAEFFF | the session | FL_DATA |
| 0xAF000 | the store owner tag (`SMK37DATACHORAL`) | FL_DATA |
| 0xB0000-0xB2FFF | the second resource region (since HISTORY 3y309): the kerning of M and CRB, the factory presets' lists, FM6's factory voices; 0.21's CZ-1 and FM TONE stores' place before (free since 3y231) | the update loader only (FL_RES2) |
| 0xB3000-0xB3FFF | the progressions, copy A (`cr_prog.c`, docs/PROGRESSIONS.md; a 0.21 record left there names another object and is refused: the factory progressions until the first one is sent) | FL_DATA |
| 0xB4000-0xB5FFF | the favourites | FL_DATA |
| 0xB6000-0xBAFFF | the sound pool, sectors 0..4 | FL_DATA |
| 0xBB000-0xBFFFF | the update's staging (M-UPGRADE's loader and its record) | FL_OTA |
| 0xC0000-0xC1FFF | BTIF (Bluetooth pairing), USRTRIM (calibration) | never |
| 0xC2000-0xD1FFF | the eight CZ-1 banks | FL_SMP |
| 0xD2000-0xE5FFF | the ten loop slots | FL_SMP |
| 0xE6000-0xE9FFF | the sound pool, sectors 5..8 | FL_SMP |
| 0xEA000-0xEAFFF | the stock firmware's end marker | erased only (FL_STOCKTAG) |
| 0xEB000-0xF1FFF | the sound pool, sectors 9..15 | FL_TAIL |
| 0xF2000-0xF3FFF | Bluetooth: the address, the pairing, the radio's trims (since 3y309) | FL_TAIL |
| 0xF4000-0xFDFFF | USR (the stock resources) | never |
| 0xFE000-0xFEFFF | the progressions, copy B (free and never written before them) | FL_SPARE |
| 0xFF000-0xFFFFF | key_mac | never |

Each object has two copies (A / B); the pool's 16 sectors float (each save goes to a free one). Options > Flash Data (in
SAFE MODE) and a change of the store's owner erase exactly the data rows above, never the tag, the resource regions, the
staging or anything else. `tests/smk_flash_test.c` checks every object's copies and every pool sector against the windows and the
protected ranges, and that no two share a sector.

**The resource region (HISTORY 3y295).** As on the FM-1 (docs/BOOT-SAFETY.md "The resource region"), the three big
fonts' glyph data (M, CRX, CRB: 36 024 B) lives outside the app slot, which frees about 35 KB of it for new features.
The package's `flash.bin` runs on past the app area (0x9D000) to 0xA9000: a 64-byte header at 0x9D000, the data from
0x9D040, plain, read through the plain XIP window that starts there. The update loader writes those 12 sectors with the
app, before the commit marker, so an interrupted install stays rescuable as before; the firmware checks the region at
power-on (this build's, whole) and otherwise shows **FONTS MISSING / INSTALL CHORALROOT AGAIN** for 3 s and draws its
screens without the big type until the next install. An older package (0.39-smk37 and before) leaves the sectors as they
are, and so does that firmware.

**The second resource region (HISTORY 3y309, 3y317).** As the FM-1's (3y296), at 0xB0000..0xB2FFF (12 KB; 0xB3000 is
the progressions'): the kerning of the fonts M and CRB, the FM6, CZ-1 and PROPHET factory presets' lists and FM6's
factory voices (11 940 B), to make room for Bluetooth; the VA's, QUAD's, GRAIN's and WHEEL's lists are in the first
region. The package
carries it as its own entry (`res2.bin`), the loader writes it with the app and the first region, before the commit
marker. When it is not this build's the splash says **PRESETS MISSING** and the factory presets read as the engines'
defaults until the next install. 0.41-smk37.1 and before do not write it; their owner change and Flash Data can erase it
(they knew those sectors as free), and the next install of this firmware writes it again.

## Safety

- Have [M-Flasher](https://github.com/jvitkauskas/m-flasher) and M-Vave's stock package for your model ready before you install (M-UPGRADE restores the stock
  firmware completely).
- Keep the USB cable connected until the install has finished and the keyboard has restarted.
- ChoralRoot keeps its data apart from other firmwares' (its own data family): the first start clears any other
  firmware's data in ChoralRoot's areas, including 0xEB000-0xF1FFF, flash that the stock firmware's region table does
  not list (nothing protected). An intact stock mapping in USRFLASH is kept; the stock firmware's end marker at
  0xEA000 is erased before ChoralRoot's first write there, so the stock firmware rebuilds its factory mapping.
- The firmware never writes the keyboard's calibration, Bluetooth pairing or key areas; the flash map refuses them at
  compile time and again in the flash driver.
- This is a test build that the maintainer has not run on an SMK-37. Installing other firmware is at your own risk.

## Build

See [BUILDING.md](BUILDING.md) for the toolchain.

```sh
BOARD=smk37 ./build.sh                 # build/choralroot-smk37.fwsc (SMK-37 Pro, Starrykey 37 Play)
BOARD=smk37 MODEL=elite ./build.sh     # build/choralroot-smk37-elite.fwsc
BOARD=smk37 MODEL=mke ./build.sh       # build/choralroot-smk37-mke.fwsc
./build.sh                             # the FM-1 build again before tests/run_tests.sh (the tests use its files)
```

A release names the board in its version (`--release X.Y-smk37`; one without it is refused) and collects the three
models in `build/release-smk37/`, with the `-1core` twins, `SHA256SUMS`, this file and the licences (publishing it:
[BUILDING.md](BUILDING.md) "An SMK-37 test release"):

```sh
BOARD=smk37 ./build.sh --release 0.47-smk37
BOARD=smk37 MODEL=elite ./build.sh --release 0.47-smk37
BOARD=smk37 MODEL=mke ./build.sh --release 0.47-smk37
```

## What to test

What no test here can answer, in the order to try it. Note the model, the package and what you saw.

1. **First boot and the owner change.** From the stock firmware: the first start takes a few seconds longer (the
   areas cleared, once), then the splash shows `ChoralRoot 0.47-smk37`. A second start is quick. `fm1_install.py
   --info` names the firmware. From genkigenki's earlier build through 0.29.2-smk37: your sounds are there (moved into the pool).
2. **The pads.** Pads 1-4, 9-12 hold the chord types and extensions, pad 13 is LOCK (tap and hold), pads 5-8 and 14-16
   pick and stop the performance modes; their colours as in [Controls](#controls).
3. **Velocity.** Options > Key Touch reads `Dynamic`: soft and hard strokes sound different on all 37 keys (the ten
   outer keys too); `Fixed` plays every key at Options > Velocity.
4. **A save into a pool slot and a power cycle.** SAVE a sound as new (it lands in a user slot), switch off and on: it
   is there and sounds the same. Save over it, delete it; save a handful more. `fm1_install.py --sounds` lists them.
5. **A loop save.** Record a loop, save it to a slot, power-cycle: the slot is lit and plays.
6. **Favourites.** Mark a few sounds (SAVE > Favorite), switch the filter on, power-cycle: the marks and the filter
   stay. `fm1_install.py --favorites` lists them.
7. **GRAIN.** Pick GRAIN (OPT + PRESETS), play its presets, turn its knobs (K5..K8), save a GRAIN sound and load it
   again after a power cycle. Turn a source's TONE or SEED while a chord holds: the sound changes as you turn, never
   silent.
8. **Dual core.** Options > Dual Core `On` (the default), the Geek Out 2 view shows two cores' loads; play dense chords
   with the bass on for a few minutes. A crash or freeze: say so, then try the `-1core` package.
9. **An install's resume.** Pull the USB cable in the middle of an install (with the stock package and M-UPGRADE at
   hand), switch the keyboard on again (OCTAVE- held if it does not come up in update mode) and run the install again:
   it finishes. The installer refuses an FM-1 package at the keyboard in update mode.
10. **Going back with M-UPGRADE.** Install your model's stock package with M-UPGRADE: the stock firmware starts, and the
    keys', pads' and wheels' feel (the calibration) is as before ChoralRoot. Every key sends its own note, the pads,
    knobs and faders their factory messages (the mapping kept, or rebuilt after ChoralRoot wrote into USRFLASH).
11. **FX routing (0.27).** Hold FX, SELECT to the last page, Routing. On the keybed hold C#4, D#4, F#4 or G#4 (the
    black keys above the chord pads' octave: the SMK's keys 5..31 are the FM-1's note keys, C4 the eighth of them) and
    turn KNOB 1: the block moves; A#4 taps between Parallel and Chain; the white keys keep playing. In Chain the
    effects run one into the next; in Parallel, G#4 held and KNOB 1 anticlockwise puts the Filter before the buses.
    Say whether the boxes draw and slide cleanly on the SMK's screen and whether the black keys land where the
    footer says.
12. **The volume (issue 30).** Turn K1 while a chord plays: a popup reads `volume` and the level in per cent, and the
    sound follows. Turn it down, hold SAVE (BT) for the global save, switch off and on: the level is where you left
    it, not back at the default.

13. **The pedal jack.** With a switch pedal plugged in before power-on, Options > Pedal `Sustain`: hold a chord, press
    the pedal, let go of the keys: the chord rings until the pedal comes up. Say whether your pedal is normally open or
    normally closed (or has a polarity switch) and whether both settings of it work. Then an expression pedal with
    Options > Pedal `Expression`: sweep it heel to toe once, then hold a chord and move it: the level follows, toe down
    louder. Say which end is louder, whether it reaches silence and full, whether it jitters at rest, and whether a TRS
    and a TS cable (or pedal) behave differently. A MIDI monitor shows CC 64 / CC 11 on the CHORD and BASS channels.

14. **FM TONE's new filters (0.29).** Pick an FM TONE sound, EDIT, go to the filter pages and **hold SCALE** (the
    FM-1's SEL): a list of the eight filter types comes up; turn any knob or SELECT, let go of SCALE to keep it. Try
    MULTI (the third knob is Morph), COMB+ / COMB- (turn Feedback up to hear the ring) and EQ (turn Gain up). Say
    whether the hold opens the list, whether a tap of SCALE still goes to the next filter screen, and whether the
    filter picture names each type. Then play dense FM TONE chords with Dual Core On for a few minutes: any crash or
    click, say which sound.

15. **The TRS jack (issue 42).** A TRS Type A to DIN adapter into a synth's MIDI IN, Options > MIDI Perform / MIDI
    Bass on its channel: play chords and the bass, with and without a computer on USB. Seen working on an SMK-37 Pro;
    an **Elite** or **MKE-P37** report, a `-1core` package's, and a long session's (an hour of playing, the loop
    running with Options > MIDI Clock `OUT`: notes stuck, the synth's tempo drifting) are what is missing. Then
    Options > TRS MIDI Out `Off` with a chord held: let go, the synth's notes end and nothing new plays. If your
    adapter is Type B, say so (a Type B synth stays silent on a Type A jack).

16. **The resource region (3y295, the first build with it).** Install it over the build before (from the web
    installer and from `fm1_install.py`): the splash is normal, never **FONTS MISSING**, and every screen's big type
    (the chord name, the key, the values) is drawn, no blank or garbled text. Power-cycle twice. Then pull the USB cable
    in the middle of that install as in 9: after the resume the fonts are there. Install 0.39-smk37 over it and this
    build again: both start normally. If you use M-Flasher, say whether its install of this package starts with the
    fonts (it must write flash.bin to 0xA9000). Options > Flash Data (SAFE MODE), then a restart: the fonts stay.

17. **Calibrate Wheels.** Before it, note how the wheels feel after a fresh power-on (the mod wheel at rest, the bend's
    direction, where each tops out). Run Options > System > Calibrate Wheels, then check: no bend and no vibrato with
    both wheels at rest, the pitch wheel up raises the pitch, full bend just before each end, the mod wheel from none
    at the bottom to full at the top. Power-cycle: the same without calibrating again.
18. **Progressions.** KEY layer page 2, KNOB 2 to `Prog`; page 3 picks Pop Four. C3 to G3 play its eight chords,
    the keys after them are silent and dark, the eight glow. Send a longer progression from the device manager's
    Progressions page: all 37 keys play, OCT+ moves on 12 keys. Power-cycle: Prog and the progression are still set.

19. **Bluetooth (3y309, the first build with it).** Options > MIDI > Bluetooth `On`, switch off and on: the splash
    is normal and `ChoralRoot XXXX` shows up on a computer or phone (macOS: Audio MIDI Setup > Bluetooth; iOS: an app
    with Bluetooth MIDI). Pair, play: the notes, the knobs' CCs and MIDI Clock Out arrive as over USB; notes and clock
    from the computer play the keyboard. Say how far away it holds and whether notes stutter or drop over a few minutes
    of dense playing with Dual Core On, then with the `-1core` package. Bluetooth `Off` with a chord held: the peer's
    notes end. Forget Bluetooth, pair again. Also: the factory presets (FM6's F1..F24, VA's, CZ-1's, PROPHET's) load
    and the type is kerned, never **PRESETS MISSING** (the second region, new in the same build).

Also worth a line: whether `fm1_install.py --info` shows a unit ID (`unit ID: XXXXXXXX`) and whether two SMK-37s show
different ones (it is read from the flash chip, whose maker differs from the FM-1's).

## Credits

The SMK-37 port, its board layer, flash map, installers' SMK support and this page's first version are genkigenki's
(M. Geisler, genkigenki / makkuro), from the porting guide [fm1-to-smk37](https://github.com/genkigenki/fm1-to-smk37).
The TRS jack's MIDI out is Skiff's driver (illuminus5, [Skiff](https://github.com/illuminus5/skiff), GPL-3.0-only),
brought over and tested on an SMK-37 Pro by finlaysteven1-netizen
([issue 42](https://github.com/Quixotic7/ChoralRootFM1/issues/42)).
