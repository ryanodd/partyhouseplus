state = 1;
sprite_index = s01_CentipedeSnap;
eatType = other.type;

with (other)
{
    muteBGM();
    scrSfx(sfx_bonk00, 80);
    visible = false;
    o01_Game.state = 2;
    o01_Game.alarm[0] = 50;
    instance_destroy();
}
