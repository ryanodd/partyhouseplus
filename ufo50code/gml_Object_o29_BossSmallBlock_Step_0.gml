if (destroyTimer)
{
    destroyTimer--;
    
    if (destroyTimer == 0)
    {
        scr29_Explode(s29_BodyPartStone);
        instance_destroy();
    }
}
