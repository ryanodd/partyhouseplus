if (verify(o03_LevelEnd))
{
    if (o03_LevelEnd.phase >= 10)
        exit;
}

if (global.numPlayers == 2)
    exit;

var _xview = camera_get_view_x(view_get_camera(0));
var _yview = camera_get_view_y(view_get_camera(0));

if (room == rm03_UFO_w6)
{
    draw_sprite(s03_HudProto, 0, _xview, _yview);
    
    if (verify(o03_Ufo))
    {
        var _hfuel = min(ceil(o03_Ufo.fuel / 10), 10);
        
        for (var i = 0; i < _hfuel; i++)
            draw_sprite(s03_HudFuelProto, 0, _xview, (_yview + 36) - (4 * i));
    }
    else
    {
        for (var i = 0; i < 10; i++)
            draw_sprite(s03_HudFuelProto, 0, _xview, (_yview + 36) - (4 * i));
    }
}
else
{
    draw_sprite(s03_Hud, 0, _xview, _yview);
    
    if (verify(o03_Ufo))
    {
        var _hfuel = min(ceil(o03_Ufo.fuel / 10), 10);
        
        for (var i = 0; i < _hfuel; i++)
            draw_sprite(s03_HudFuel, 0, _xview, (_yview + 36) - (4 * i));
    }
    else
    {
        for (var i = 0; i < 10; i++)
            draw_sprite(s03_HudFuel, 0, _xview, (_yview + 36) - (4 * i));
    }
    
    var _hbbar = floor(pointsPart / 100);
    
    for (var i = 0; i < _hbbar; i++)
        draw_sprite(s03_HudBar2, 0, _xview + 8 + (4 * i), _yview + 16);
    
    if (hudFuelGlow >= 0)
    {
        for (var i = gfuel; i < (gfuel + 3); i++)
            draw_sprite(s03_HudFuel, 1, _xview, (_yview + 36) - (4 * i));
        
        for (var i = hbbarPrev; i < _hbbar; i++)
            draw_sprite(s03_HudBar2, 1, _xview + 8 + (4 * i), _yview + 16);
        
        if (hudFuelGlow++ == 5)
        {
            hudFuelGlow = -1;
            hbbarPrev = _hbbar;
        }
    }
    
    if (lifeIndicator >= 0)
    {
        var _img = global.halfTime;
        
        for (var i = 0; i < 10; i++)
            draw_sprite(s03_HudBar2, _img, _xview + 8 + (4 * i), _yview + 16);
        
        if (lifeIndicator++ == 30)
            lifeIndicator = -1;
    }
    
    var pointsString = string_format(points, 5, 0);
    pointsString = string_replace_all(pointsString, " ", "0");
    draw_text(_xview + 8, _yview + 8, pointsString);
    var livesString = string_format(max(0, global.g03_lives), 2, 0);
    livesString = string_replace_all(livesString, " ", "0");
    draw_text(_xview + 16, _yview, livesString);
}

if (rtrans == 1)
{
    var _sprite = s03_Ufo_Spawn;
    
    if (room == rm03_UFO_w6)
        _sprite = s03_Ufo_SpawnProto;
    
    draw_sprite(_sprite, transUfoAnim, transUfoX, transUfoY);
}
else if (rtrans == 3)
{
    scrSetFont(global.fontTall);
    var _string;
    
    if (room != rm03_UFO_w6)
        _string = string_even(scrStringVal("stage", stageName[currStage]), 2);
    else
        _string = string_even(scrStringManual("game_51_camp_starting_text", 0), 2);
    
    draw_text_bg_centered(_xview + 192, _yview + 104, _string, 0, 8, 16, false);
    
    if ((currStage % 10) == 4)
    {
        if ((abs(tTrans) % 10) > 2)
            draw_set_color(c_white);
        else
            draw_set_color(c_black);
        
        scrSetFont(global.fontDefault);
        _string = scrStringEven("slash_crystals", 3);
        draw_text_bg_centered(_xview + 192, _yview + 128, _string, 0, 8, 8, false);
    }
    
    scrFontDefault();
}
