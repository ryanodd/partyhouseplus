function scrJPlat_ChangePhysics(arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7)
{
    if (!instance_exists(arg0))
        return false;
    
    if (arg1 != arg0.GRAVITY)
    {
        arg0.originalGravity = arg0.GRAVITY;
        arg0.GRAVITY = arg1;
    }
    
    if (arg2 != arg0.TERMINAL_VELOCITY)
    {
        arg0.originalTerminalVelocity = arg0.TERMINAL_VELOCITY;
        arg0.TERMINAL_VELOCITY = arg2;
    }
    
    if (arg3)
    {
        if (arg3 != arg0.JUMP_STRENGTH)
        {
            arg0.originalJumpStrength = arg0.JUMP_STRENGTH;
            arg0.JUMP_STRENGTH = arg3;
        }
    }
    
    if (arg4 != arg0.FRICTION)
    {
        arg0.originalFriction = arg0.FRICTION;
        arg0.FRICTION = arg4;
    }
    
    if (arg5 != arg0.AIR_RESISTANCE)
    {
        arg0.originalAirResistance = arg0.AIR_RESISTANCE;
        arg0.AIR_RESISTANCE = arg5;
    }
    
    if (arg6)
    {
        if (arg6 != arg0.MOVE_SPEED)
        {
            arg0.originalMoveSpeed = arg0.MOVE_SPEED;
            arg0.MOVE_SPEED = arg6;
        }
    }
    
    if (arg7)
    {
        if (arg7 != arg0.AIR_MOVE_SPEED)
        {
            arg0.originalAirMoveSpeed = arg0.AIR_MOVE_SPEED;
            arg0.AIR_MOVE_SPEED = arg7;
        }
    }
    
    return true;
}
