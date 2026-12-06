function scr47SpawnPattern1(arg0, arg1, arg2, arg3, arg4, arg5)
{
    var ventype = arg0;
    var vpos = arg1;
    var vinc = arg2;
    var vint = arg3;
    var vnum = arg4;
    var vintlast = arg5;
    
    if (verify(o47_Control))
    {
        switch (ventype)
        {
            case o47_Fighter:
                o47_Control.debugTotalLevelPoints += o47_Control.POINTS_FIGHTER;
                break;
            
            case o47_Drone:
                o47_Control.debugTotalLevelPoints += o47_Control.POINTS_DRONE;
                break;
            
            case o47_HelicopterOrange:
                o47_Control.debugTotalLevelPoints += o47_Control.POINTS_HELICOPTER;
                break;
            
            case o47_NeoCubey:
                o47_Control.debugTotalLevelPoints += o47_Control.POINTS_NEOCUBEY;
                break;
            
            case o47_RollingBox:
                o47_Control.debugTotalLevelPoints += o47_Control.POINTS_ROLLINGBOX;
                break;
            
            case o47_LaserPyramid:
                o47_Control.debugTotalLevelPoints += o47_Control.POINTS_LASERPYRAMID;
                break;
            
            case o47_BouncyBalls:
                o47_Control.debugTotalLevelPoints += o47_Control.POINTS_BOUNCYBALL;
                break;
            
            case o47_Gabumon:
                o47_Control.debugTotalLevelPoints += o47_Control.POINTS_GABUMON;
                break;
            
            case o47_Obake:
                o47_Control.debugTotalLevelPoints += o47_Control.POINTS_OBAKE;
                break;
            
            case o47_Magnen:
                o47_Control.debugTotalLevelPoints += o47_Control.POINTS_MAGNEN;
                break;
            
            case o47_Dossun:
                o47_Control.debugTotalLevelPoints += o47_Control.POINTS_DOSSUN;
                break;
            
            case o47_Ufo:
                o47_Control.debugTotalLevelPoints += o47_Control.POINTS_UFO;
                break;
            
            case o47_Kuragesan:
                o47_Control.debugTotalLevelPoints += o47_Control.POINTS_KURAGESAN;
                break;
            
            case o47_JetPiranha:
                o47_Control.debugTotalLevelPoints += o47_Control.POINTS_JETPIRANHA;
                break;
            
            case o47_Takosan:
                o47_Control.debugTotalLevelPoints += o47_Control.POINTS_TAKOSAN;
                break;
            
            case o47_Shark:
                o47_Control.debugTotalLevelPoints += o47_Control.POINTS_SHARK;
                break;
        }
    }
    
    for (var i = 0; i < vnum; i++)
    {
        spawnNum++;
        esEnemyType[currlevel][spawnNum] = ventype;
        esPosition[currlevel][spawnNum] = vpos;
        esInterval[currlevel][spawnNum] = vint;
        vpos += vinc;
    }
    
    esInterval[currlevel][spawnNum] = vintlast;
}
