if (pickedUp)
{
    var quantX = scrQuantize(x - 16, 16);
    var slimeHere = collision_rectangle(quantX, (bbox_bottom + ADDITIONAL_HEIGHT) - 1, quantX + 15, bbox_bottom + ADDITIONAL_HEIGHT, o41_SlimeHazard, 0, 1);
    
    with (slimeHere)
        instance_destroy();
    
    quantX = scrQuantize(x, 16);
    slimeHere = collision_rectangle(quantX, (bbox_bottom + ADDITIONAL_HEIGHT) - 1, quantX + 15, bbox_bottom + ADDITIONAL_HEIGHT, o41_SlimeHazard, 0, 1);
    
    with (slimeHere)
        instance_destroy();
}

if (verify(rider))
{
    rider.ignoreFloor = false;
    rider.gravityOn = true;
    rider.disableMovement = false;
}
