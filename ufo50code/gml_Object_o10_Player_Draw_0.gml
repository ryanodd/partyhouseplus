var _x = floor(x);
var _y = floor(y);
var _ia = round(drawAngle / 45) * 45;

repeat (10)
{
    if (drawAngle < 0)
        drawAngle += 360;
    else if (drawAngle >= 360)
        drawAngle -= 360;
    else
        break;
}

repeat (10)
{
    if (_ia < 360)
        _ia += 360;
    else
        break;
}

if (o10_Game.state != 2)
{
    for (var i = 0; i < array_length(o10_Game.carry); i++)
    {
        var _item = o10_Game.carry[i];
        
        if (dropCount > 25 && i == 0)
        {
            var _xx = lerp(_item.x, x, clamp((dropCount - 25) / 5, 0, 1)) - 8;
            var _yy = lerp(_item.y, y, clamp((dropCount - 25) / 5, 0, 1)) - 8;
            
            if (i == 0 && ((current_time div 120) % 2) == 0)
                scrSpriteColored(s10_Items, _item.item_type, _xx, _yy, 1, 1, 16777215);
            else
                draw_sprite(s10_Items, _item.item_type, _xx, _yy);
        }
        else if ((deadCount - 60) < ((i + 1) * 30))
        {
            draw_sprite(s10_Items, _item.item_type, _item.x - 8, _item.y - 8);
        }
    }
}

if (state == -99)
    exit;

if ((_ia % 360) == 90)
{
    if (o10_Game.currArmor == 0)
        sprite_index = s10_PlayerUp;
    else
        sprite_index = s10_PlayerArmorUp;
}
else if ((_ia % 360) == 270)
{
    if (o10_Game.currArmor == 0)
        sprite_index = s10_PlayerDown;
    else
        sprite_index = s10_PlayerArmorDown;
}
else if ((_ia % 90) == 45)
{
    if (drawAngle > 0 && drawAngle < 180)
    {
        if (o10_Game.currArmor == 0)
            sprite_index = s10_PlayerAngleUp;
        else
            sprite_index = s10_PlayerArmorAngleUp;
    }
    else if (o10_Game.currArmor == 0)
    {
        sprite_index = s10_PlayerAngleDown;
    }
    else
    {
        sprite_index = s10_PlayerArmorAngleDown;
    }
}

var xscale;

if (faceLeft)
    xscale = -image_xscale;
else
    xscale = image_xscale;

if (missileDelay < missileDelayMax)
{
    if (missileDelay == 0 && ((current_time div 10) % 2) == 0)
        sprite_index = s10_PlayerFlash;
}

if (blinkToggle)
    draw_sprite_ext(sprite_index, image_index, x, y, xscale, image_yscale, image_angle, image_blend, image_alpha);

if (dashing && o10_Game.drillSys && !hurt)
{
    if ((dashTime % 4) == 3)
    {
        with (instance_create(_x, _y, oFX_TimedSprite))
        {
            sprite_index = s10_fxDrill;
            image_xscale = xscale;
            image_yscale = sign((other.dashTime % 8) - 4);
            image_speed = 0.5;
            image_angle = ((round(other.drawAngle / 45) * 45) + 90) - (90 * xscale);
            image_blend = global.palette[4];
            
            if (o10_Game.boostSys)
                flicker = true;
        }
    }
    
    if (o10_Game.state != 2)
        draw_sprite_ext(s10_fxDrill, dashTime * 0.5, _x, _y, xscale, 1, ((round(drawAngle / 45) * 45) + 90) - (90 * xscale), global.palette[lerp(0, 3, round(dashTime) % 2)], image_alpha);
}
