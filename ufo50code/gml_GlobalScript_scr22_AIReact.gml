function scr22_AIReact()
{
    with (o22__Player)
    {
        if (ai)
        {
            var _reactionTime = clamp(40 - (aiLevel * 4), 1, 52);
            
            if (o22_Game.onServe)
                _reactionTime = 24;
            
            _reactionTime = round(_reactionTime * global.g22_speedR);
            alarm[0] = _reactionTime;
        }
    }
}
