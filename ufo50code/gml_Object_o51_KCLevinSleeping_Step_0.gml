image_speed = 0.05;

if (triggered && !instance_exists(oTextBox))
{
    with (o51_Game)
        scrSfx(soundShowUp, 50);
    
    with (o51_LevinBed)
        saveState[0] = 1;
    
    var _kc = instance_create(720, 2368, o51_KCLevin);
    
    with (_kc)
        dir = 180;
    
    triggered = false;
    
    with (o51_Game)
        waiting = false;
    
    instance_destroy();
}
