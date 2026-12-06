if (instance_place(x, y, o20_Hole))
{
    instance_create(x, y, o20_TreasureDownHole);
    instance_destroy();
    
    with (o20_Game)
        scrSfx(soundFellInHole, 70);
}
