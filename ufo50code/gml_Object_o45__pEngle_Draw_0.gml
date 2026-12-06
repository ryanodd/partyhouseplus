with (o45__Game)
{
    if (modeTransition != 0)
        exit;
}

var xscale;

if (faceLeft)
    xscale = -image_xscale;
else
    xscale = image_xscale;

var yscale = 1;

if (blinkToggle)
    draw_sprite_ext(sprite_index, image_index, x, y, xscale, yscale, image_angle, image_blend, image_alpha);

if (sprite_index == s45_pEngleStand || sprite_index == s45_pEngleWalk)
{
    var sprTorso = s45_pEngleTorso;
    var img = 2;
    
    if (o45__pCrosshair.x < (x - 96))
        img = 0;
    else if (o45__pCrosshair.x < (x - 64))
        img = 1;
    else if (o45__pCrosshair.x > (x + 96))
        img = 4;
    else if (o45__pCrosshair.x > (x + 64))
        img = 3;
    
    if (blinkToggle)
    {
        var _recoilOffset = 0;
        
        if (fireCount >= (fireCountMax - 2))
            _recoilOffset = 1;
        
        draw_sprite_ext(sprTorso, img, x, y + _recoilOffset, 1, 1, image_angle, image_blend, image_alpha);
    }
}
