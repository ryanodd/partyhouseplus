function scrJPlat_SavePhysics(arg0, arg1)
{
    if (!instance_exists(arg0))
        return false;
    
    arg0.originalGravity = arg0.GRAVITY;
    arg0.originalTerminalVelocity = arg0.TERMINAL_VELOCITY;
    arg0.originalFriction = arg0.FRICTION;
    arg0.originalAirResistance = arg0.AIR_RESISTANCE;
    
    if (arg1 == 1)
    {
        arg0.originalJumpStrength = arg0.JUMP_STRENGTH;
        arg0.originalMoveSpeed = arg0.MOVE_SPEED;
        arg0.originalAirMoveSpeed = arg0.AIR_MOVE_SPEED;
    }
    else if (arg1 == 2)
    {
        arg0.originalMoveSpeed = arg0.MOVE_SPEED;
        arg0.originalJumpStrength = false;
        arg0.JUMP_STRENGTH = false;
        arg0.originalAirMoveSpeed = false;
        arg0.AIR_MOVE_SPEED = false;
    }
    else
    {
        arg0.originalJumpStrength = false;
        arg0.JUMP_STRENGTH = false;
        arg0.originalMoveSpeed = false;
        arg0.MOVE_SPEED = false;
        arg0.originalAirMoveSpeed = false;
        arg0.AIR_MOVE_SPEED = false;
    }
    
    return true;
}
