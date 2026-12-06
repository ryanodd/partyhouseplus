if (other.hopper && other.z >= 16)
    exit;

if (invincibility == 0 && hp > 0 && o37_Game.state != 1)
{
    if (other.charging)
    {
        other.state = -1;
        other.moveCount = other.waitTime * 2;
        other.image_speed = 0.1;
    }
    
    event_user(0);
}
