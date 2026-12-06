if (hurt >= 16 && (round(hurt / 8) % 2) == 1)
    scrSpriteColored(sprite_index, image_index, drawX, drawY, 1, 1, 16777215);
else if (swapping && (swapFromX < x || swapFromY < y))
    draw_sprite(sprite_index, image_index, drawX + 2, drawY + 2);
else if (swapping && (swapFromX > x || swapFromY > y))
    draw_sprite(sprite_index, image_index, drawX - 2, drawY - 2);
else
    draw_sprite(sprite_index, image_index, drawX, drawY);

var drawSprite = s02_HP;
var drawSpriteLost = s02_HPLost;

if (promoted)
{
    drawSprite = s02_HPPromoted;
    drawSpriteLost = s02_HPPromotedLost;
}

if (promoted > 0 && promoted < 80)
{
    if ((floor(promoted / 10) % 2) == 1)
    {
        drawSprite = s02_HP;
        drawSpriteLost = s02_HPLost;
    }
}

if (team == RED)
{
    if (hurt)
        draw_sprite(drawSpriteLost, oldHP, drawX, drawY);
    
    if (hp > 1)
        draw_sprite(drawSprite, hp, drawX, drawY);
    else if (hp == 1 && ver(o02_Game))
        draw_sprite(drawSprite, o02_Game.flicker10, drawX, drawY);
}
else
{
    if (hurt)
        draw_sprite(drawSpriteLost, oldHP, drawX + 28, drawY);
    
    if (hp > 1)
        draw_sprite(drawSprite, hp, drawX + 28, drawY);
    else if (hp == 1 && ver(o02_Game))
        draw_sprite(drawSprite, o02_Game.flicker10, drawX + 28, drawY);
}
