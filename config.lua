Config = {}

-- Voice mode configuration
-- Format: { range, label, icon, hexColor }
Config.VoiceModes = {
    { 3.0, "Mode voix : Normal", "volume-up", "#FFD700" },
    { 6.0, "Mode voix : Crier", "volume-high", "#FF4500" },
    { 1.5, "Mode voix : Chuchotement", "volume-low", "#00FF00" },
}

-- Locale configuration
Config.Locale = 'fr' -- Available: 'fr', 'en'

-- Proximity range marker settings
Config.ProximityMarker = {
    timeout = 2, -- Duration in seconds before marker disappears
    alpha = 175, -- Transparency (0-255)
    height = 1.0, -- Height of the marker cylinder
    zOffset = -1.0 -- Z offset from player position
}
