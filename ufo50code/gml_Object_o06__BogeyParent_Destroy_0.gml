scrSfx(sfx_special00, 70);

with (myBody)
    instance_destroy();

with (myHead)
    instance_destroy();

with (myButt)
    instance_destroy();

if (killValue > 0)
{
    if (!(room == rm06_Golfania3 && !scrOnScreenEx(16)))
        scr06_GainStrokes(killValue, true);
}
