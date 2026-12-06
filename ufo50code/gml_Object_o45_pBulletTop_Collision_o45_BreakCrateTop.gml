with (o45__Game)
    scrSfx(soundCrateCrush, 80, false, false);

with (other)
{
    var obj = instance_create(x + 16, y + 16, o45_BreakCratePiece);
    obj.hspeed = -4;
    obj.destroyOnHit = false;
    obj = instance_create(x + 16, y + 16, o45_BreakCratePiece);
    obj.hspeed = -2;
    obj.destroyOnHit = false;
    obj = instance_create(x + 16, y + 16, o45_BreakCratePiece);
    obj.hspeed = 2;
    obj.destroyOnHit = false;
    obj = instance_create(x + 16, y + 16, o45_BreakCratePiece);
    obj.hspeed = 4;
    obj.destroyOnHit = false;
    instance_create(x + 16, y + 16, oFX_Pow);
    
    if (item)
        instance_create(x + 16, y + 16, o45_iHealth);
    
    instance_destroy();
}

instance_destroy();
