function scr13_ObjectCopy(arg0, arg1)
{
    var source = arg0;
    var dest = arg1;
    
    if (!verify(source) || !verify(dest))
        return false;
    
    dest.objIndex = source.objIndex;
    dest.objSprite = source.objSprite;
    dest.objImage = source.objImage;
    dest.objFaceDirection = source.objFaceDirection;
    dest.objShrapnelSprite = source.objShrapnelSprite;
    dest.objPowerUpType = source.objPowerUpType;
    dest.objBiDirectional = source.objBiDirectional;
    dest.objHeavy = source.objHeavy;
    dest.objLethal = source.objLethal;
    dest.objHP = source.objHP;
    dest.objFragile = source.objFragile;
    dest.objVolatile = source.objVolatile;
    dest.objDelayedReversion = source.objDelayedReversion;
    dest.objHasMoney = source.objHasMoney;
    dest.objAnimated = source.objAnimated;
    dest.objLure = source.objLure;
    dest.objFloaty = source.objFloaty;
    dest.objTriggerable = source.objTriggerable;
    dest.objInvincible = source.objInvincible;
    dest.objArmed = source.objArmed;
    dest.objFireTimer = source.objFireTimer;
    dest.objOnWatch = source.objOnWatch;
    dest.objWeakThrow = source.objWeakThrow;
    dest.objTeam = source.objTeam;
    dest.objPunchable = source.objPunchable;
    dest.objHidesPlayer = source.objHidesPlayer;
    dest.objAmmo = source.objAmmo;
}
