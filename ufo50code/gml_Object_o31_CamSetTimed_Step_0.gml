if (t-- <= 0)
{
    with (o31_Mas)
    {
        cameraMode = other.mode;
        cameraModePrevious = cameraMode;
    }
    
    instance_destroy();
}
