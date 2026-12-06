event_inherited();

if (sprite_index == sPet_ItemTrunk)
{
    timer++;
    
    if (timer >= timerMax)
    {
        sprite_index = sPet_ItemTrunkOn;
        image_index = 0;
        image_speed = 0.05;
        timer = 0;
    }
}
else if (scrAnimationOver())
{
    sprite_index = sPet_ItemTrunk;
    timerMax = scrIRandomRange(2400, 3600);
}
