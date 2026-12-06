if (!instance_exists(o13_Game))
    exit;

var xDraw = x;
var yDraw = y;

if (tInvincibleHit > 0)
{
    xDraw += scrChoose(-1, -1, 0, 1, 1);
    yDraw += scrChoose(-1, -1, 0, 1, 1);
}

if (objArmed)
{
    var flickerColor;
    
    if (objTeam == 0)
        flickerColor = 16777215;
    
    if (objTeam == 1)
        flickerColor = global.palette[9];
    
    if (objTeam == 2)
        flickerColor = global.palette[12];
    
    if (objFaceDirection == RIGHT || !objBiDirectional)
        scrFlicker(id, flickerColor, 24, 6, xDraw, yDraw, 1, 1, 0);
    else
        scrFlicker(id, flickerColor, 24, 6, xDraw + 16, yDraw, -1, 1, 0);
}
else if (objFaceDirection == RIGHT || !objBiDirectional)
{
    scrFlicker(id, 16777215, 6, 7, xDraw, yDraw, 1, 1, 0);
}
else
{
    scrFlicker(id, 16777215, 6, 7, xDraw + 16, yDraw, -1, 1, 0);
}

if (object_index == o13_GatlingGun && o13_Game.state == o13_Game.STATE_LEVEL_PREVIEW)
{
    if (objFaceDirection == RIGHT || !objBiDirectional)
        draw_sprite_ext(sprite_index, image_index, xDraw, yDraw, 1, 1, 0, c_white, 1);
    else
        draw_sprite_ext(sprite_index, image_index, xDraw + 16, yDraw, -1, 1, 0, c_white, 1);
}
