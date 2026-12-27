# Pipó Sentinel · v1.0

A screw-mounted ultrasonic head for a Keyestudio 4WD V2 moving bracket. The cable visor bolts to a compatible roof, **not** to the servo. The picture includes a reference robot shell; only the head and visor are in this kit.

**[Download the complete v1.0 kit](https://github.com/Simao-Lopes/pipo-sentinel/releases/download/v1.0/Pipo-Sentinel-v1.0.zip)** · [PDF](Assembly.pdf) · [Offline HTML](https://github.com/Simao-Lopes/pipo-sentinel/releases/download/v1.0/Assembly.html) · [Assembly animation](https://github.com/Simao-Lopes/pipo-sentinel/releases/download/v1.0/Assembly.mp4) · [Exploded view](Images/Exploded-1.png) · [H2D project](Sentinel_H2D.3mf)

![Pipó Sentinel assembled geometry](Preview.png)

[Parts gallery](Images/Parts/) · [MakerWorld listing text](MakerWorld/Description.txt) · [Description + manual](MakerWorld/Pipo-Sentinel-Description-and-Manual.pdf)

## Start here

1. Check a 45 × 21 × 1.5 mm board with Ø16 mm cans, 26 mm pitch and 12 mm projection. The bracket needs two 3 mm ears with a 30 mm gap, a transverse Ø7 hole and an opposite outward pin about Ø5. The jaw axis is 15 mm behind the face and 19.5 mm above the eye centres. Print the first plate before cutting ties. The optional fixed visor requires a roof with 88 mm mounting centres and the matching profile.
2. Open `Assembly.html` locally in a browser. Use the page picker, search, arrow keys and zoom. Mark a page done to track your build (saved locally if your browser permits). For a paper copy use `Assembly.pdf`.
3. Print the **3MF or the [individual STLs](STL/)**, not both. Print each of the 9 files once at 100%, in millimetres. Keep the supplied bed orientation. Do not mirror.

## Plates and hardware

| Plate | Material / task | Objects |
|---|---|---|
| 1 | Graphite · fit the bracket first | `pin`, `bolt`, `gauge`, `bush` |
| 2 | 02 Graphite shield | `visor`, `shield`, `tray`, `spacer` |
| 3 | 03 Yellow crest | `crest` |

Bambu Lab H2D · 0.4 mm nozzle · textured PEI · Generic PLA · 0.20 mm. Estimated **35 g · 1 h 20 min**. One colour per plate, no supports or prime tower. Select each physical spool before printing. Some Bambu CLI summaries show the first spool for later plates; verify the active colour in Preview. Normal startup purge still applies. For other printers, use the STLs and slice with your own profile.

Two M3 × 10 for the board, four M3 × 12 for the crest, one M3 × 16 with a thin washer and low locknut, plus two M3 × 12 for the optional visor. Use button heads and an M3 × 0.5 hand tap. No adhesive. The two 4 mm retainers differ: the relieved tray takes threads; the spacer does not.

## Edit and rebuild

Open [Scout.scad](Scout.scad) in OpenSCAD (tested with 2021.01). Use the Customizer **part** menu, render with F6 and export STL. The assembly is a preview, not one printable object. Install Liberation Sans for any lettering. Alternatively use Python 3.9+ with OpenSCAD on PATH:

```sh
python export.py tray
python export.py --all
```

Exports go to `build/`, never over the supplied meshes. Replace the changed objects in a copy of the slicer project and recheck all clearances. The 3MF is not linked to the source.

Local X runs across the eyes, Y up, Z forward. The rear of the shield is Z = 0. `gap`, `ear`, `pinD` and `holeD` describe the bracket; `setback` and `axisHeight` place its pivot. `pad` sets front spacer depth. The shield contour, the tray relief windows, the mounting holes and some PCB coordinates are fixed: changing `board` alone will not scale them. If you change can pitch or diameter, update the spacer reliefs and check rim clearance. Verify screw lengths again. `assembly` previews the head; select `visor` or `gauge` separately.

## Before power

Unplug USB and remove both cells for assembly. Check free movement, cable slack, retention and sharp edges before use. Secure the chassis with the wheels clear for the first powered test. Adult supervision required; this is not a certified toy. Keep batteries and small parts away from children.

Independent design by [Simao-Lopes](https://github.com/Simao-Lopes). Not affiliated with Keyestudio or Bambu Lab.

## CC0 1.0

The original Pipó design, CAD, meshes, instructions, code and renders are dedicated to the public domain under CC0 1.0 Universal. Copy, share, remix and sell them. Credit is appreciated, never required. This covers only the creator’s rights, not third-party marks, software or vendor profiles. See [LICENSE](LICENSE).
