Gossar Drift v84.3 Polished
==========================

How to Play
1. Double-click RUN_GAME.bat (starts a local server on 127.0.0.1:8080 and opens your browser).
   - Or run: python -m http.server 8080 --bind 127.0.0.1 and open http://127.0.0.1:8080/index.html

New Fixes in v84.3 Polished
- Fixed rival fallback bodyClass casing ("SEDAN" / "COUPE").
- Fixed undefined state.running check in updateEngineRevSound().
- Wired initMultiplayerLabs() into bootstrap.
- Removed duplicate #btn-weather-cycle listener.

Previous Fixes in v84.2 Polished
- Fixed ReferenceError in broadcastPlayerTelemetry() (garageState -> state.selectedCarIndex).
- Removed per-frame initMultiplayerLabs() call inside frameLoop() and added a 1.5s mpState heartbeat.
- Unified version labels (v84.2) across start modal, toast, and launcher.
- Hardened RUN_GAME.bat to use the system default browser and bind to 127.0.0.1.

Optional Assets
- music/ : Drop .mp3, .ogg, or .wav files here.
- assets/cars/ : Optional custom car PNG overrides (<car_id>.png).


v84.2 Fixes:
- Updated garage grid comment from 12 Turkish Cars Grid to 50 Vehicles Grid.
- Added getSelectedCarIndex() fallback to resolve state.selectedCarId in multiplayer telemetry.
- Removed duplicate no-op btn-weather-cycle listener.
- Passed real frame dt into updateAndRenderThunderstormAndHail().
