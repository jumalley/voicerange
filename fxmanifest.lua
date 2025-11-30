fx_version 'cerulean'
game 'gta5'

author 'Ju'
description 'Voice proximity range visualization with configurable modes'
version '1.0.0'

lua54 'yes'

shared_scripts {
    '@ox_lib/init.lua',
    'locales/*.lua',
    'config.lua'
}

client_scripts {
    'client.lua'
}

dependencies {
    'pma-voice',
    'ox_lib'
}
