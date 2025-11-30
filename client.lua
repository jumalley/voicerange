Locales = Locales or {}
local voiceModes = Config.VoiceModes
local proximityRangeTimeout = 0
local proximityRangeMarkerReachTimeOut = false

-- Function to convert hex color to RGB
function hexToRGB(hex)
    local r = tonumber(string.sub(hex, 2, 3), 16)
    local g = tonumber(string.sub(hex, 4, 5), 16)
    local b = tonumber(string.sub(hex, 6, 7), 16)
    return r, g, b
end

-- Create timeout thread for proximity range marker
function CreateProximityRangeTimeout()
    proximityRangeTimeout = Config.ProximityMarker.timeout
    CreateThread(function()
        repeat
            Wait(1000)
            proximityRangeTimeout -= 1
        until proximityRangeTimeout <= 0
        proximityRangeMarkerReachTimeOut = true
        Wait(1)
        proximityRangeMarkerReachTimeOut = false
    end)
end

-- Create proximity range visualization
function CreateProximityRange(proximityRange, hexColor)
    proximityRangeMarkerReachTimeOut = true
    Wait(1)
    proximityRangeMarkerReachTimeOut = false
    
    if proximityRangeTimeout <= 0 then
        CreateProximityRangeTimeout()
    end
    proximityRangeTimeout = Config.ProximityMarker.timeout

    local r, g, b = hexToRGB(hexColor)

    CreateThread(function()
        while not proximityRangeMarkerReachTimeOut do
            Wait(0)
            local coords = GetEntityCoords(PlayerPedId())
            DrawMarker(
                1, -- Cylinder marker
                coords.x, coords.y, coords.z + Config.ProximityMarker.zOffset,
                0.0, 0.0, 0.0,
                0.0, 0.0, 0.0,
                proximityRange * 2.0, proximityRange * 2.0, Config.ProximityMarker.height,
                r, g, b, Config.ProximityMarker.alpha,
                false, true, 2, false, nil, nil, false
            )
        end
    end)
end

-- Get localized text
function GetLocale(key)
    local locale = Locales[Config.Locale] or Locales['en']
    return locale[key] or key
end

-- Event handler for voice mode changes
AddEventHandler('pma-voice:setTalkingMode', function(mode)
    local title = GetLocale('title')
    local description = string.format(GetLocale('description'), voiceModes[mode][2])
    local icon = voiceModes[mode][3]
    local hexColor = voiceModes[mode][4]
    
    CreateProximityRange(voiceModes[mode][1], hexColor)

    lib.notify({
        id = 'voice_mode_change',
        title = title,
        description = description,
        icon = icon,
        iconColor = hexColor
    })
end)

-- Update voice modes from pma-voice settings
TriggerEvent("pma-voice:settingsCallback", function(voiceSettings)
    if voiceSettings and voiceSettings.voiceModes then
        voiceModes = voiceSettings.voiceModes
    end
end)
