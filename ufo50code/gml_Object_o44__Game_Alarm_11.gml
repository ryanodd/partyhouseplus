if (activeCave != -4)
{
    with (o44_Player)
    {
        xx = o44__Game.activeCave.x + 8;
        yy = o44__Game.activeCave.y + 8;
        x = xx;
        y = yy;
        state = 0;
        sprite_index = s44_CaveGirlR;
        direction = 0;
        xFace = 1;
        tCanInteractBuffer = 0;
        invincibility = 300;
        alarm[10] = 10;
    }
    
    if (instance_exists(o44__Game))
    {
        if (!o44__Game.godModeOn)
        {
            tDamageBlink = 3;
            o44__Game.hp -= 1;
            scrTextPopup(o44__Game.activeCave.x + 8, o44__Game.activeCave.y, "-1", 60);
        }
    }
}
