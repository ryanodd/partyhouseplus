if (owner != -4)
{
    with (o26__Game)
        scrSfx(soundBallHitMed, 50);
    
    if (other.player == -4)
        other.visible = true;
    
    if (owner.faceLeft)
    {
        other.hspeed = -5;
        other.vspeed -= 6;
    }
    else
    {
        other.hspeed = 5;
        other.vspeed -= 6;
    }
    
    with (other)
    {
        on_ground = false;
        scrFX(s26_FxPow, 1/3, x, y);
    }
    
    if (other.player != -4 && other.player != owner)
    {
        var player = other.player;
        player.ball = -4;
        player.chargeCount = -1;
        other.player = -4;
        other.visible = true;
    }
    
    instance_destroy();
}
