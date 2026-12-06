if (!verify(o43_Game))
    exit;

if (controller)
{
    if (throwing)
    {
        var chargeSprite;
        
        if (holdUp && holdRight && team == 1)
            chargeSprite = s43_ChargeMeterUpAngle;
        else if (holdUp && holdLeft && team == 2)
            chargeSprite = s43_ChargeMeterUpAngle;
        else if (holdDown && holdRight && team == 1)
            chargeSprite = s43_ChargeMeterDownAngle;
        else if (holdDown && holdLeft && team == 2)
            chargeSprite = s43_ChargeMeterDownAngle;
        else if (holdUp)
            chargeSprite = s43_ChargeMeterUp;
        else if (holdDown)
            chargeSprite = s43_ChargeMeterDown;
        else
            chargeSprite = s43_ChargeMeter;
        
        var xShift;
        
        if (team == 1)
            xShift = 0;
        else
            xShift = 16;
        
        if (throwTimer >= THROW_CHARGE_TIME_4 && special >= SPECIAL_COST)
        {
            if (specialFlickerFlag)
                draw_sprite_ext(chargeSprite, 4, (x - 8) + xShift, y - 24 - jumpDelta, image_xscale, 1, 0, c_white, 1);
            else
                draw_sprite_ext(chargeSprite, 5, (x - 8) + xShift, y - 24 - jumpDelta, image_xscale, 1, 0, c_white, 1);
        }
        else if (throwTimer >= THROW_CHARGE_TIME_4)
        {
            draw_sprite_ext(chargeSprite, 3, (x - 8) + xShift, y - 24 - jumpDelta, image_xscale, 1, 0, c_white, 1);
        }
        else if (throwTimer >= THROW_CHARGE_TIME_3)
        {
            draw_sprite_ext(chargeSprite, 2, (x - 8) + xShift, y - 24 - jumpDelta, image_xscale, 1, 0, c_white, 1);
        }
        else if (throwTimer >= THROW_CHARGE_TIME_2)
        {
            draw_sprite_ext(chargeSprite, 1, (x - 8) + xShift, y - 24 - jumpDelta, image_xscale, 1, 0, c_white, 1);
        }
        else if (throwTimer >= THROW_CHARGE_TIME_1)
        {
            draw_sprite_ext(chargeSprite, 0, (x - 8) + xShift, y - 24 - jumpDelta, image_xscale, 1, 0, c_white, 1);
        }
    }
}

if (special >= SPECIAL_COST)
{
    var rad = 16;
    var rotSpeed = 5;
    
    if (throwTimer >= THROW_CHARGE_TIME_4)
    {
        rad = 16;
        rotSpeed = 20;
    }
    
    if (hovering)
    {
        rad = 16;
        rotSpeed = 20;
    }
    
    draw_sprite(s43_Special, 0, x + (rad * dcos(specialDegree)), y + (rad * dsin(specialDegree)));
    draw_sprite(s43_Special, 1, x + (rad * dcos(specialDegree - 25)), y + (rad * dsin(specialDegree - 25)));
    draw_sprite(s43_Special, 2, x + (rad * dcos(specialDegree - 50)), y + (rad * dsin(specialDegree - 50)));
    specialDegree += rotSpeed;
    
    if (specialDegree >= 360)
        specialDegree -= 360;
}

var xOff = 0;

if (tSlipFx)
    xOff = scrChoose(-2, 2);

var yOff = 0;

if (tKnockDownFx)
    yOff = 2;

var xdraw = x + xOff;
var ydraw = (y - jumpDelta) + yOff;

if (hitTimer >= 15 && (hitTimer % 5) > 2)
    scrSpriteColored(sprite_index, image_index, xdraw, ydraw, image_xscale, image_yscale, 16777215);
else if (special >= SPECIAL_COST && throwTimer >= THROW_CHARGE_TIME_4 && specialFlickerFlag)
    scrSpriteColored(sprite_index, image_index, xdraw, ydraw, image_xscale, image_yscale, global.palette[10]);
else if (special >= SPECIAL_COST && (jumpDelta >= 10 || hovering) && !hasBeanbag && specialFlickerFlag && controller)
    scrSpriteColored(sprite_index, image_index, xdraw, ydraw, image_xscale, image_yscale, global.palette[10]);
else
    draw_sprite_ext(sprite_index, image_index, xdraw, ydraw, image_xscale, image_yscale, 0, c_white, 1);

if (hasBeanbag)
    draw_sprite_ext(s43_HandWithBeanbag, image_index, x, y - jumpDelta, image_xscale, image_yscale, 0, c_white, 1);

if (hasBeanbag >= 2)
    draw_sprite_ext(s43_HandWithSecondBeanbag, image_index, x, y - jumpDelta, image_xscale, image_yscale, 0, c_white, 1);

if (crying)
{
    if (charID == o43_Game.JON)
        draw_sprite_part_ext(s43_Tears, round(animationTimer / 5) % 4, 18, 0, 16, 32, x + (2 * image_xscale), y - 16, image_xscale, 1, c_white, 1);
    else if (charID != o43_Game.BLORG)
        draw_sprite_ext(s43_Tears, round(animationTimer / 5) % 4, x, y, image_xscale, 1, 0, c_white, 1);
}

if (tStar > 0 && (tStar % 6) > 1)
    draw_sprite(s43_Star, (special * 2) / o43_Game.SPECIAL_COST, x, (y - jumpDelta - 26) + floor(tStar / 5));
