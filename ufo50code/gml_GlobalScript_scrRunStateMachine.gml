function scrRunStateMachine()
{
    var _prior, _priorSub;
    
    do
    {
        _prior = state;
        _priorSub = substate;
        event_user(state);
    }
    until (state == _prior && substate == _priorSub);
}
