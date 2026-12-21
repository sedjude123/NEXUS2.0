# PROJECT NEXUS — Global Operations Monitor

**Created by Sedric Jude**  
Copyright © 2026 Sedric Jude. All rights reserved.

A responsive, browser-based global public-data dashboard with a neon-blue command-centre interface.

## Run locally

1. Extract the ZIP.
2. Open `index.html` in a modern browser with an internet connection.
3. For best results, serve the folder from a local static web server (for example, `python -m http.server 8000`) and open `http://localhost:8000`.

No build step or private API key is required for the browser edition.

## Deploy with Docker

Build the included Dockerfile and run the container. Nginx serves the static browser app and proxies its ADS-B, CelesTrak and Google News requests through same-origin routes to avoid browser CORS restrictions. It listens on port `10000` by default, or on the `PORT` environment variable when provided by the hosting platform.

## Final interface features

- Responsive desktop and mobile navigation.
- Dark world map with full-screen mode and smooth fly-to transitions.
- Place search using OpenStreetMap Nominatim.
- Layer manager for aircraft and satellites.
- Custom heading-oriented aircraft markers and clickable object inspectors.
- Public satellite TLE catalogue retrieval from CelesTrak, with approximate map positions propagated using satellite.js.
- Public aircraft reports from adsb.lol.
- Live provider status indicators; unavailable feeds are shown as unavailable rather than replaced with fabricated records.
- Public news headlines from Google News RSS.
- Camera source directory, local assistant guidance, settings and reduced-motion preference.
- Map marker rendering is capped to keep the interface responsive on ordinary devices.

## Data accuracy and limitations

- Aircraft coverage depends on public ADS-B receiver coverage and is limited to a 250-nautical-mile radius around the configured point; it is not a complete global air picture.
- Satellite positions are approximate and calculated from public TLE elements. Accuracy decreases as the elements age. They are not suitable for operational or safety decisions.
- Public endpoint availability, network speed and rate limits can affect data loading. The proxied public feeds do not require API keys; provider health reflects the latest request outcome, not a guarantee of continuous uptime.
- Place search requires internet access and is subject to the Nominatim usage policy.
- Maritime live AIS, authenticated camera feeds, protected AI services and persistent server-side history are not included in this static browser edition. Do not present them as live capabilities until a secure backend and provider credentials are configured.
- The browser edition does not contain secret credentials. Do not add private API keys to client-side JavaScript.

## Main files

- `index.html` — application structure and accessible controls
- `style.css` — original layout and component styles
- `neon-theme.css` — final neon-blue theme and responsive map controls
- `app.js` — map, providers, search, layers, markers, satellite propagation and application interactions
- `COPYRIGHT.txt` — creator and third-party attribution notice

## Third-party services and licences

This project uses Leaflet, satellite.js, OpenStreetMap/Nominatim, CARTO map tiles, adsb.lol, CelesTrak and Google News RSS. Their names, services, data and licences remain their respective owners' property. Review each provider's current terms, attribution requirements and usage limits before public or commercial deployment.
