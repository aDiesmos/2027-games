
function onCreatePost()
    makeLuaText('Credits', ('ralph is not meant to be there its suppose to be james lol'), 500, 10, 900)
	setTextAlignment('Credits', 'Left')
	addLuaText('Credits', true)
	setTextSize('Credits', 25)
	setObjectCamera('Credits', 'hud', false)
end


function onBeatHit()
	if curBeat == 2 then
		doTweenY('Credits TWEEN', 'Credits', 550, 1.5, 'cubeout');

        runTimer('byeee', 2)
    end
end

function onTimerCompleted(tag)
    if tag == 'byeee' then
        doTweenY('Credits TWEEN bye', 'Credits', 900, 1.5, 'cubein');
    end
end