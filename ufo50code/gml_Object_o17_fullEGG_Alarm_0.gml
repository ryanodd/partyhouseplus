obj = instance_create(x, y, o17_EGG);

if (o17__Game.currEgg == 0)
{
    obj.val = 1;
    obj.sprite_index = s17_E;
}
else
{
    obj.val = 2;
    obj.sprite_index = s17_G;
}

with (o17__Game)
{
    currEgg += 1;
    
    if (currEgg > 2)
        currEgg = 0;
}

val += 1;

if (val < 3)
    alarm[0] = 30;
else
    instance_destroy();
