if (other.z == 0)
{
    instance_create(other.x, other.y, oFX_Pow);
    other.faceDir = faceDir;
    other.speed = 4;
    other.zVel = 10;
    other.z = 8;
}
