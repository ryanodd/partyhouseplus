if (instance_number(o46_Generator) < 2)
{
    with (o46_eZapp)
        state = 1;
    
    with (o46_Beam)
        instance_destroy();
    
    with (o46_BeamGun)
        disabled = true;
    
    with (o46_eDinolord)
        state = 1;
}
