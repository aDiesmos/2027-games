
function onCreatePost()
    makeLuaText('Credits', ('Now Playing : Reflection            By SpoonDiceMusic'), 500, 10, 900)
	setTextAlignment('Credits', 'Left')
	addLuaText('Credits', true)
	setTextSize('Credits', 25)
	setObjectCamera('Credits', 'hud', false)
end


function onBeatHit()
	if curBeat == 80 then
		doTweenY('Credits TWEEN', 'Credits', 550, 1.5, 'cubeout');

        runTimer('byeee', 2)
    end
end

function onTimerCompleted(tag)
    if tag == 'byeee' then
        doTweenY('Credits TWEEN bye', 'Credits', 900, 1.5, 'cubein');
    end
end