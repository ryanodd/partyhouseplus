function load_datagroup(arg0, arg1, arg2)
{
    if (arg1)
    {
        var t_group = global.TEXTUREGROUP[arg0];
        
        if (texturegroup_get_status(t_group) == 0)
            texturegroup_load(t_group, true);
    }
    
    if (arg2)
    {
        if (arg0 != 40)
        {
            var a_group = global.AUDIOGROUP_BGM[arg0];
            
            if (!audio_group_is_loaded(a_group))
                audio_group_load(a_group);
        }
    }
}

function unload_datagroup(arg0, arg1, arg2)
{
    if (arg1)
    {
        var t_group = global.TEXTUREGROUP[arg0];
        
        if (texturegroup_get_status(t_group) != 0)
        {
            var t_group_pages = texturegroup_get_textures(t_group);
            
            for (var i = 0; i < array_length(t_group_pages); i++)
                texture_flush(t_group_pages[i]);
            
            texturegroup_unload(t_group);
        }
    }
    
    if (arg2)
    {
        for (var i = 0; i <= 51; i++)
        {
            if (i == 0)
                continue;
            
            if (i == 40)
                continue;
            
            var a_group = global.AUDIOGROUP_BGM[i];
            
            if (audio_group_is_loaded(a_group))
                audio_group_unload(a_group);
        }
    }
}
