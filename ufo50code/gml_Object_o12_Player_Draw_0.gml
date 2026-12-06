if (instance_exists(oGame))
{
    if (oGame.fadeIn || oGame.fadeOut)
        exit;
}

if (hp < 1)
    tempType = 14;
else if (o12__Game.rideHorse == 2)
    tempType = 9;
else
    tempType = type;

if (drawHalf && hp > 0)
    draw_sprite_part(sprite_index, (tempType * 8) + (dir * 2) + walkAnimToggle, 0, 0, 16, 16, x + shakeX, (y - 8) + shakeY);
else
    draw_sprite(sprite_index, (tempType * 8) + (dir * 2) + walkAnimToggle, x + shakeX, y + shakeY);

if (o12__Game.debugOn)
{
    draw_text(x, y - 16, string(partyID));
    draw_text(x, y + 8, string(type));
    draw_text(x, y + 16, string(height));
}
