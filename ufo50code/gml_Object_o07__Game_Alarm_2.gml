if (verify(oDCut))
{
    alarm[2] = 1;
    exit;
}

tileFlicker--;

if (tileFlicker > 0)
    alarm[2] = 1;

if (instance_exists(oDCut) || introPlaying != 0)
{
    tile_layer_hide(2000000);
    tile_layer_hide(200000);
    tile_layer_hide(200001);
    tile_layer_hide(200002);
    tile_layer_hide(200003);
    tile_layer_hide(100000);
    tile_layer_hide(10000);
    
    if (layer_exists("TileCorrections"))
        layer_set_visible("TileCorrections", false);
    
    with (o07_WallExplode)
        visible = false;
    
    with (o07_SwitchWall)
        visible = false;
    
    with (o07_WallBreak)
        visible = false;
    
    alarm[2] = 1;
    tileFlicker = 30;
    exit;
}

if (tileFlicker == 0 || tileFlicker % 2)
{
    tile_layer_show(2000000);
    tile_layer_show(200000);
    tile_layer_show(200001);
    tile_layer_show(200002);
    tile_layer_show(200003);
    tile_layer_show(100000);
    tile_layer_show(10000);
    
    if (layer_exists("TileCorrections"))
        layer_set_visible("TileCorrections", true);
    
    with (o07_WallExplode)
    {
        if (!place_meeting(x, y, o07_Player))
            visible = true;
    }
    
    with (o07_WallBreak)
        visible = true;
    
    with (o07_SwitchWall)
        visible = true;
    
    with (o07_SaveShell)
        visible = true;
    
    with (o07_SaveStation)
        visible = true;
    
    with (o07_AcidSurfUp)
        visible = true;
    
    with (o07_AcidSurfDown)
        visible = true;
}
else
{
    tile_layer_hide(2000000);
    tile_layer_hide(200000);
    tile_layer_hide(100000);
    
    with (o07_WallExplode)
    {
        if (!place_meeting(x, y, o07_Player))
            visible = false;
    }
    
    with (o07_WallBreak)
        visible = false;
    
    with (o07_SwitchWall)
        visible = false;
    
    with (o07_SaveShell)
        visible = false;
    
    with (o07_SaveStation)
        visible = false;
    
    with (o07_AcidSurfUp)
        visible = false;
    
    with (o07_AcidSurfDown)
        visible = false;
}
