if (state == 0)
{
    if (global.halfTime)
    {
        scrSpriteColored(sprite_index, image_index, xP + tWarp, yP, 1, 1, 16777215);
        scrSpriteColored(s08_boss05b, 0, xP + tWarp, yP + 40, 1, 1, 16777215);
    }
    else
    {
        scrSpriteColored(sprite_index, image_index, xP - tWarp, yP, 1, 1, 16777215);
        scrSpriteColored(s08_boss05b, 0, xP - tWarp, yP + 40, 1, 1, 16777215);
    }
}
else if (state == 150)
{
    if (f < 4)
    {
        var _x = xP + randSpace(2);
        var _y = yP + randSpace(2);
        scrSpriteColored(sprite_index, image_index, _x, _y, 1, 1, global.palette[2]);
        scrSpriteColored(s08_boss05b, 0, _x, _y + 40, 1, 1, global.palette[2]);
    }
}
else if (state == 160)
{
    var iii = floor(tAtt / 40);
    iii = min(iii, 3);
    
    if (iii < 3)
    {
        draw_sprite(s08_Supernova, iii, 0, 48);
        draw_sprite_ext(s08_Supernova, iii, 384, 48, -1, 1, 0, c_white, 1);
    }
    else
    {
        draw_clear_alpha(c_white, 1);
    }
}
else
{
    draw_sprite(s08_boss05b, floor(tUfoAnim / 12), xP, yP + 40);
    event_inherited();
    
    if (state == 110)
    {
        for (var i = 0; i < 3; i++)
        {
            var _x = xP + lengthdir_x(tHeal * 12, dirHeal[i]);
            var _y = yP + lengthdir_y(tHeal * 12, dirHeal[i]);
            draw_sprite(sWCircle, 2, _x, _y);
        }
    }
}
