if (triggered && !instance_exists(oTextBox) && verify(o51_Player))
{
    with (instance_nearest(o51_Player.x, o51_Player.y, o51_ElevatorDoors))
    {
        image_index = 1;
        isSolid = false;
        elevatorTimer = 300;
        
        with (o51_ElevatorWarp)
            instance_destroy();
        
        instance_create(x, y + 16, o51_ElevatorWarp);
        instance_create(x + 16, y + 16, o51_ElevatorWarp);
        
        with (o51_ElevatorWarp)
            goesUp = false;
    }
    
    with (o51_Game)
        scrSfx(soundElevatorOpen, 50);
    
    with (o51_Game)
        waiting = false;
    
    triggered = false;
}
