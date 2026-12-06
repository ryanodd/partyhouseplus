if (alarm[1] <= 0)
{
    scrSfx(sfx_collect02, 20);
    o10_Game.currArmor += 1;
    instance_destroy();
}
