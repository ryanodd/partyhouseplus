event_inherited();

if (level == 0 && instance_exists(o37_Game))
{
    if (o37_Game.gear > 0)
    {
        level = 1;
        sprite_index = s37_LabMachineOn;
        
        if (!instance_exists(o37_buWorkLab))
            instance_create(560, 240, o37_buWorkLab);
    }
}
