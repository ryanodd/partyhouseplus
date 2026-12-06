if (state == 1)
{
    var yShake = 0;
    
    if (screenShake > 0)
        yShake = round(screenShake * 0.12) * scrChoose(-1, 1);
    
    if (instance_exists(oPlayer))
        set_view(min(room_width - 384, max(-64, oPlayer.x - 192 - camOffset)), min(room_height - 216, max(0, (oPlayer.y - 108) + yShake)));
}
