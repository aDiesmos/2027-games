function onCreate()
    makeAnimatedLuaSprite('house', 'house', -1600,-100); -- static layer
	addAnimationByPrefix('house', 'house', 'house', 24, true);
	objectPlayAnimation('house', 'house');
	scaleObject('house', 1.2, 1.2);
	addLuaSprite('house', false);
end

function onStepHit()				
	-- triggered 4 times per section
	if curStep % 2 == 0 then
		objectPlayAnimation('st', 'first');
	end
end