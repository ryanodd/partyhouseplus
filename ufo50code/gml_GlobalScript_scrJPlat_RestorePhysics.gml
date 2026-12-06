function scrJPlat_RestorePhysics(arg0)
{
    if (!instance_exists(arg0))
        return false;
    
    arg0.GRAVITY = arg0.originalGravity;
    arg0.TERMINAL_VELOCITY = arg0.originalTerminalVelocity;
    arg0.JUMP_STRENGTH = arg0.originalJumpStrength;
    arg0.FRICTION = arg0.originalFriction;
    arg0.AIR_RESISTANCE = arg0.originalAirResistance;
    arg0.MOVE_SPEED = arg0.originalMoveSpeed;
    arg0.AIR_MOVE_SPEED = arg0.originalAirMoveSpeed;
    return true;
}
