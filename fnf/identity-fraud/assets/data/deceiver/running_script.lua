function onCreate()
	setPropertyFromClass('GameOverSubstate', 'characterName', 'none'); -- your character's json file name
	setPropertyFromClass('GameOverSubstate', 'deathSoundName', 'none'); -- sound to play when the death screen is triggered
	setPropertyFromClass('GameOverSubstate', 'loopSoundName', 'none'); -- song that will play during the death screen
	setPropertyFromClass('GameOverSubstate', 'endSoundName', 'none'); --sound to play when you press the confirm button to retry

	makeLuaSprite('luz', 'Fall Guys/Escenario 3/Iluminacion');
	setLuaSpriteScrollFactor('luz', 1, 1);
	scaleObject('luz', 1, 1);
	setObjectCamera('luz', 'hud');
	addLuaSprite('luz',true);
end

local p1y;
local p2y;

function onStepHit()
	if curStep == 1664 then
		precacheImage('characters/none');

	
		setObjectOrder('luz', 0);
		
		p1x = defaultOpponentX;
		p2x = defaultBoyfriendX;
		setProperty('dadGroup.x', p1x - 1600);
		setProperty('boyfriendGroup.x', p2x - 1600);
		doTweenX('enterOp', 'dadGroup', p1x, 2, 'quadOut');
		doTweenX('enterPl', 'boyfriendGroup', p2x, 2, 'quadOut');
	end
end

function onBeatHit()
	if(curBeat == 480) then
		doTweenX('leaveOp', 'dadGroup', p1x + 2000 + ((rating <= 0.7) and 1200 or 0), 3, 'quadIn');
		doTweenX('leavePl', 'boyfriendGroup', p2x + 2000 + ((rating >= 0.9) and 1500 or 0), 3, 'quadIn');
	end
end


function isAny(val, ...)
	local args = { ... };
	for _, target in ipairs(args) do
		if (val == target) then
			return true;
		end
	end
	return false;
end
