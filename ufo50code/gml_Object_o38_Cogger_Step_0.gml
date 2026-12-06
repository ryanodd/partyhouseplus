if (!active)
    exit;

if (t++ >= 300)
{
    t = 0;
    var cog = instance_create(x + 8, y + 8, o38_Cog);
    cog.dir = dir;
}
