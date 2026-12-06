function scrSetGain()
{
    var _SFX_gain_set_linear = 0;
    var _BGM_gain_set_linear = 0;
    
    if (global.AUDIO_VOLUME > 0)
    {
        var _SFX_base_level_in_db = global.SFX_BASE_LEVEL;
        var _BGM_base_level_in_db = global.BGM_BASE_LEVEL;
        var _volumeSetting = global.AUDIO_VOLUME * 10;
        var _level_offset_in_db = global.AUDIO_VOLUME_DB_SCALING[_volumeSetting];
        
        if (global.AUDIO_SFX_TOGGLE)
            _SFX_gain_set_linear = db_to_lin(_SFX_base_level_in_db + _level_offset_in_db);
        
        if (global.AUDIO_BGM_TOGGLE)
            _BGM_gain_set_linear = db_to_lin(_BGM_base_level_in_db + _level_offset_in_db);
    }
    
    var _fadeTime = 0.016666666666666666;
    audio_group_set_gain(global.AUDIOGROUP_SFX, _SFX_gain_set_linear, _fadeTime);
    
    for (var i = 0; i < 52; i++)
        audio_group_set_gain(global.AUDIOGROUP_BGM[i], _BGM_gain_set_linear, _fadeTime);
}
