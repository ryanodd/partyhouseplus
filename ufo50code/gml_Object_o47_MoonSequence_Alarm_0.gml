if (!verify(o47_Control))
    exit;

faceindex++;

if (faceindex < 11)
{
    if (faceindex == 3 || faceindex == 5)
    {
        with (o47_Control)
            scrSfx(soundMoonBlink, 60);
    }
    
    o47_Control.moonfaceindex = faceindex;
    alarm[0] = faceframes[faceindex];
}
else
{
    o47_Control.moonfaceindex = 10;
    instance_create(x, y, o47_MoonHandTop);
    instance_destroy();
}
