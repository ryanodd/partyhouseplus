if (scr07_CheckDrawOkay())
    exit;

if (instance_exists(oDCut))
    exit;

if (faceLeft)
    image_xscale = -1;
else
    image_xscale = 1;

if (flip)
    image_yscale = -1;
else
    image_yscale = 1;

if (blink > 0)
{
    if (blinkToggle)
        draw_self();
}
else
{
    draw_sprite_ext(sprite_index, image_index, x, y, image_xscale, image_yscale, 0, c_white, 1);
}

if (armorFlash > 0 && sprite_index != s07_eBossXUnit_Jump)
{
    var _flashSprite = s07_eBossXUnit_WalkArmor;
    
    if (sprite_index == s07_eBossXUnit_Crouch || sprite_index == s07_eBossXUnit_Stun)
        _flashSprite = s07_eBossXUnit_CrouchArmor;
    
    draw_sprite_ext(_flashSprite, image_index, x, y, image_xscale, image_yscale, 0, c_white, 1);
}
