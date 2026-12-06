if (!active)
    exit;

if (!visible)
    exit;

ysp += 0.1;
y += ysp;

if (ysp < 0)
    sprite_index = s23_eBirdieFlap;
else if (ysp > 0)
    sprite_index = s23_eBirdieFall;

var trampoline = instance_place(x, y + ysp, o23_Trampoline);

if (verify(trampoline))
{
    if (x > (camera_get_view_x(view_get_camera(0)) - 16) && x < (camera_get_view_x(view_get_camera(0)) + 384))
    {
        with (o23_Mas)
            scrSfx(soundTrampolineBounce, 30, false, false);
    }
    
    trampoline.hit = true;
    y = trampoline.y - 6;
    ysp = -4;
}
