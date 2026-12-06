if (hp == 0)
{
    var death = instance_create(x, y, o20_HunterDeath);
    
    with (death)
    {
        xPos = other.xPos;
        yPos = other.yPos;
    }
    
    instance_destroy();
}
