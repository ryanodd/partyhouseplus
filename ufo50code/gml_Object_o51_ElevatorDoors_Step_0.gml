if (elevatorTimer > 0)
{
    elevatorTimer--;
    
    if (elevatorTimer == 0)
    {
        image_index = 0;
        isSolid = true;
        
        with (o51_ElevatorWarp)
            instance_destroy();
    }
}
