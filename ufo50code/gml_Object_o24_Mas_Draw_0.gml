var _xview = camera_get_view_x(view_get_camera(0));
var _yview = camera_get_view_y(view_get_camera(0));
var tCol = 16777215;

if (timerActive && global.g24_time <= 20)
    tCol = global.palette[9];

var tstring = string_format(global.g24_time, 3, 0);
tstring = string_replace_all(tstring, " ", "0");
draw_text_color((_xview + 384) - 40, _yview + 8, strTime, tCol, tCol, tCol, tCol, 1);
draw_text_color((_xview + 384) - 32, _yview + 16, tstring, tCol, tCol, tCol, tCol, 1);
var sstring = string_format(global.g24_score, 6, 0);
sstring = string_replace_all(sstring, " ", "0");
draw_text(_xview + 8, _yview + 8, strScore);
draw_text(_xview + 8, _yview + 16, sstring);

for (var i = 0; i < global.g24_deaths; i++)
    draw_sprite(s24_DeathCount, 0, _xview + 8 + (16 * i), _yview + 24);

if (tLifeRefill > 0)
{
    if ((tLifeRefill % 8) < 4)
        draw_sprite(s24_DeathCount, 1, _xview + 8 + (16 * global.g24_deaths), _yview + 24);
}

if (tWeaponGet > 0)
{
    if ((tWeaponGet % 16) < 8)
        draw_sprite(s24_ItemWeapon, weaponCurr, _xview + 16, _yview + 48);
}

if (state == 9)
{
    if (t >= 60)
        draw_sprite(s24_GameOver, 0, _xview + 144, _yview + 80);
}

if (state >= 80)
    draw_clear_alpha(c_black, 1);

if (state == 80 || state == 81)
{
    if (step > 0)
        draw_sprite(s24_CutsIntro, cutsImg, _xview + 96, _yview + 16);
    
    if (step < 2)
    {
        draw_set_alpha(0.5);
        var cb = 0;
        draw_rectangle_color(_xview + 96, _yview + 16, (_xview + 96 + 192) - 1, (_yview + 16 + 128) - 1, cb, cb, cb, cb, 0);
        draw_set_alpha(1);
    }
    
    if (introSkipCount > 0)
    {
        var _img = 0;
        
        if (introSkipCount > 60)
            _img = 3;
        else if (introSkipCount > 40)
            _img = 2;
        else if (introSkipCount > 20)
            _img = 1;
        
        draw_sprite(sDCutSkip, _img, (_xview + 384) - 32, (_yview + 216) - 8);
    }
    
    for (var i = 0; i < 2; i++)
    {
        if (i == textLine)
        {
            for (var j = 0; j < textCount; j++)
            {
                var _x = _xview + 24 + (8 * j);
                var _y = _yview + 184 + (16 * i);
                draw_text(_x, _y, string_char_at(cutsText[(cutsImg * 2) + i], j + 1));
            }
        }
        else if (i < textLine)
        {
            var _x = _xview + 24;
            var _y = _yview + 184 + (16 * i);
            draw_text(_x, _y, cutsText[(cutsImg * 2) + i]);
        }
    }
}
else if (state == 91)
{
    draw_sprite(s24_CutsEnding, endingType, _xview + 96, _yview + 16);
    scrSetFont(global.fontTall);
    scrDrawTextCentered(strTheEnd, _xview + 192, _yview + 160, 8, 0);
    scrSetFont(global.fontDefault);
}
