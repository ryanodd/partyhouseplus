function scr33_CreateProjectile(arg0, arg1, arg2, arg3, arg4)
{
    if (!instance_exists(arg0))
        return -4;
    
    var newProj = instance_create_depth(arg3, arg4, 0, o33__Projectile);
    
    if (instance_exists(newProj))
    {
        if (instance_exists(arg0))
            newProj.sprite_index = arg0.projSprite;
        else
            newProj.sprite_index = s33_Arrow;
        
        newProj.poisonous = false;
        newProj.mass = 1;
        newProj.bolster = false;
        newProj.stunner = false;
        newProj.bomb = false;
        newProj.spawn = false;
        newProj.hazType = arg0.hazType;
        
        if (arg1 == UnknownEnum.Value_2)
            newProj.mass = 0.2;
        
        if (arg1 == UnknownEnum.Value_3)
        {
            newProj.mass = 0.2;
            newProj.poisonous = true;
        }
        
        if (arg1 == UnknownEnum.Value_4)
        {
            newProj.mass = 0.2;
            newProj.bolster = true;
        }
        
        if (arg1 == UnknownEnum.Value_5)
            newProj.stunner = true;
        
        if (arg1 == UnknownEnum.Value_6)
            newProj.mass = 2;
        
        if (arg1 == UnknownEnum.Value_7)
        {
            newProj.bomb = true;
            newProj.bounceFric = 0.5;
        }
        
        if (arg1 == UnknownEnum.Value_8)
        {
            newProj.spawn = true;
            newProj.bounceFric = 0.5;
        }
        
        newProj.radius = 7;
        newProj.player = arg2;
        newProj.pX = arg3;
        newProj.x = true_round(newProj.pX - newProj.radius);
        newProj.pY = arg4;
        newProj.y = true_round(newProj.pY - newProj.radius);
        newProj.damage = arg0.rangeDamage;
        
        if (arg1 != UnknownEnum.Value_4)
            newProj.bolstered = arg0.bolstered;
        else
            newProj.bolstered = 0;
    }
    
    return newProj;
}

enum UnknownEnum
{
    Value_2 = 2,
    Value_3,
    Value_4,
    Value_5,
    Value_6,
    Value_7,
    Value_8
}
