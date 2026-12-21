**PROJECT NEXUS — Created by Sedric Jude**  
**Copyright © 2026 Sedric Jude. All rights reserved.**

# Source mapping and conversion notes

Based on the uploaded `Project_Nexus_Python_Code.zip` containing `main.py`, `server.py`, `database.py`, and `README.txt`.

| Original Python area | Browser edition | Conversion decision |
|---|---|---|
| `main.py` PySide6 window / Qt WebEngine | `index.html` + `style.css` | Replaced desktop shell with responsive browser UI. |
| Flask home route | `index.html` | Static entry point. |
| `/api/flights`, `/api/flights/nearby`, `/api/flights/regions` | Aircraft page + map | Direct public ADS-B request attempted; regional fan-out and backend cache omitted. |
| `/api/sats` and CelesTrak groups | Satellite catalogue | Direct TLE group requests and basic TLE name/NORAD parsing; no SGP4 position calculation. |
| `/api/region` and World Bank lookup | Not included as a live module | Browser reverse-geocoding request and country metadata were not central to the selected browser-only build. |
| Camera routes and `camera_image` proxy | Camera provider directory links | Static browser cannot safely reproduce validated server-side image proxying. |
| RSS `/api/news` | GDELT public document search | Direct request attempted; no multi-feed server-side RSS aggregation. |
| `/api/ai`, `/api/investigate` | Local Nexus assistant | No third-party AI calls or exposed provider credentials. Local help only. |
| `/api/videos` | Not included | Original relied on a third-party search proxy. |
| `/api/log`, `/api/stats`, tracking routes | Settings / no database | Persistent MySQL logging and history intentionally removed per request. |
| `database.py` | No replacement database | User selected no database. |

## Important source integrity note

The uploaded README says the Python files were extracted from a two-column PDF listing and may contain transcription/spacing errors. The source includes malformed spacing and indentation in the extracted listings, so it should not be assumed to be a verified runnable Python project. This web edition maps the documented features and providers, rather than claiming line-for-line equivalence with an executable original.
