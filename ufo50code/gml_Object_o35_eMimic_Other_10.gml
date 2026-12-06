var _spit = script_execute(attackKind[attackCurr], attackWindup[attackCurr], attackRecovery[attackCurr], attackObject[attackCurr]);

if (_spit != -4)
{
    _spit.attackPow = attackPow;
    _spit.attackStam = attackStam;
    scr35_EnemyGetAttackTraits(_spit);
    
    if (scrChoose(false, true, true))
    {
        state = 3;
        animState = 0;
        animCount = 2;
        img = 1;
    }
    else
    {
        img = 2;
    }
}
