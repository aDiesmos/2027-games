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

function onCreatePost()
	precacheImage('characters/none');

	
	setObjectOrder('luz', 0);
	
	p1x = defaultOpponentX;
	p2x = defaultBoyfriendX;
	setProperty('dadGroup.x', p1x - 1600);
	setProperty('boyfriendGroup.x', p2x - 1600);
	doTweenX('enterOp', 'dadGroup', p1x, 2, 'quadOut');
	doTweenX('enterPl', 'boyfriendGroup', p2x, 2, 'quadOut');
end

function onBeatHit()
	if(curBeat == 560) then
		doTweenX('leaveOp', 'dadGroup', p1x + 2000 + ((rating <= 0.7) and 1200 or 0), 3, 'quadIn');
		doTweenX('leavePl', 'boyfriendGroup', p2x + 2000 + ((rating >= 0.9) and 1500 or 0), 3, 'quadIn');
	end
end

function onStepHit()
	if curStep == 1 then
		triggerEvent('Show Song Tag', '', '');
	elseif (curStep == 800) then
		triggerEvent('Camera Bump', 'dad', '0.15');
	elseif (curStep == 808) then
		triggerEvent('Camera Bump', 'dad', '0.23');
	elseif (isAny(curStep, 816, 822, 828)) then
		triggerEvent('Camera Bump', 'dad', '0.32');
	elseif (curStep == 832) then
		triggerEvent('Camera Bump', 'dad', '0.4');
	elseif (isAny(curStep, 944, 950)) then
		triggerEvent('Camera Bump', 'bf', '0.32');
		triggerEvent('Camera Anchor', 'bf', '800,470');
	elseif (isAny(curStep, 956)) then
		triggerEvent('Camera Bump', 'bf', '0.36');
	elseif (curStep == 960) then
		triggerEvent('Camera Bump', 'bf', '0.4');
		triggerEvent('Camera Anchor', 'bf', '750,420');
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
