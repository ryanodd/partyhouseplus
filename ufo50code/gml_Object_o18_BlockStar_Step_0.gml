event_inherited();

if (moveTimer == 0)
{
    var obj = instance_position(x + 8, y + 8, o18_TileStar);
    
    if (verify(obj))
    {
        muteBGM();
        scrSfx(sfx_polySpecial00, 85);
        
        with (o18__Game)
        {
            prevState = state;
            state = GAMESTATE_WAITING_FOR_STAR;
        }
        
        instance_create(x + 8, y + 8, o18_Star);
        instance_destroy();
    }
}
