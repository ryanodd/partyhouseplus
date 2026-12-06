if (faceDir != other.faceDir)
{
    scrSfx(sfx_glass00, 68);
    instance_create(other.x, other.y, oFX_Pow);
    other.faceDir *= -1;
    other.direction += 180;
}
