var _player = other.id;
var _bird = id;

if ((!global.textboxExists && other.z <= 16 && other.zVel <= 0 && (other.heightLevel == 0 || !place_meeting(x, y, o06_Bridge))) && !isFlying && destroyed == 0)
{
    _player.ballDir = point_direction(_bird.x, _bird.y, _player.x, _player.y);
    _player.ballSpeed = 0.5;
    _player.zVel = 2;
    event_user(0);
}
