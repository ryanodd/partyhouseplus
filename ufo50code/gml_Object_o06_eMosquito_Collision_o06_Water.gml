if (position_meeting(x, y, o06_Water) && isHurt > 0 && z == 0)
{
    instance_create(((x div 16) * 16) + 8, ((y div 16) * 16) + 8, o06_SplashEffect);
    instance_destroy();
}
