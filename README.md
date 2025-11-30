# Voice Proximity Range Visualization

A FiveM script that displays a visual proximity range indicator when changing voice modes in pma-voice, with ox_lib notifications.

## Features

- Visual proximity range marker when switching voice modes
- Configurable voice modes (range, label, icon, color)
- Multi-language support (French & English)
- Customizable marker settings
- Integration with pma-voice and ox_lib

## Dependencies

- [pma-voice](https://github.com/AvarianKnight/pma-voice)
- [ox_lib](https://github.com/overextended/ox_lib)

## Installation

1. Download and place the script in your `resources` folder
2. Add `ensure voice-proximity-script` to your `server.cfg`
3. Configure the script in `config.lua`

## Configuration

### Voice Modes

Edit `Config.VoiceModes` in `config.lua`:

```lua
Config.VoiceModes = {
    { range, "Label", "icon-name", "#HexColor" },
}
```

- **range**: Voice range in meters
- **Label**: Display name for the mode
- **icon-name**: Font Awesome icon name
- **#HexColor**: Color in hex format

### Locale

Change the language by setting `Config.Locale`:

```lua
Config.Locale = 'fr' -- or 'en'
```

### Proximity Marker Settings

Customize the visual marker:

```lua
Config.ProximityMarker = {
    timeout = 2,      -- Duration in seconds
    alpha = 175,      -- Transparency (0-255)
    height = 1.0,     -- Marker height
    zOffset = -1.0    -- Z position offset
}
```

## Default Voice Modes

| Mode | Range | Color | Icon |
|------|-------|-------|------|
| Normal | 3.0m | Gold (#FFD700) | volume-up |
| Shout | 6.0m | Orange Red (#FF4500) | volume-high |
| Whisper | 1.5m | Green (#00FF00) | volume-low |

## Support

For issues or suggestions, please open an issue on GitHub.

## License

This project is licensed under the MIT License.
