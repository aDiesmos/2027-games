
-- Stuff for the part where he's sitting down
function onStepHit()
	if curBeat == 0 then
		doTweenAlpha('leTweeneth', 'fraudBGSlide', 0.2, 2);
		doTweenAlpha('leTweeneth2', 'fraudBGback', 0.2, 2);
	end

	if curBeat == 78 then
		doTweenAlpha('leTweeneth', 'fraudBGSlide', 1, 2);
		doTweenAlpha('leTweeneth2', 'fraudBGback', 1, 2);
	end

	if curBeat == 240 then
		doTweenAlpha('leTweeneth', 'fraudBGSlide', 0.2, 2);
		doTweenAlpha('leTweeneth2', 'fraudBGback', 0.2, 2);
	end

	if curBeat == 302 then
		doTweenAlpha('leTweeneth', 'fraudBGSlide', 1, 2);
		doTweenAlpha('leTweeneth2', 'fraudBGback', 1, 2);
	end

	if curBeat == 400 then
		doTweenAlpha('leTweeneth', 'fraudBGSlide', 0.2, 2);
		doTweenAlpha('leTweeneth2', 'fraudBGback', 0.2, 2);
	end

	if curBeat == 430 then
		doTweenAlpha('leTweeneth', 'fraudBGSlide', 1, 2);
		doTweenAlpha('leTweeneth2', 'fraudBGback', 1, 2);
	end

	if curBeat == 528 then
		doTweenAlpha('leTweeneth', 'fraudBGSlide', 0.2, 2);
		doTweenAlpha('leTweeneth2', 'fraudBGback', 0.2, 2);
	end

	if curBeat == 560 then
		doTweenAlpha('leTweeneth', 'fraudBGSlide', 0, 2);
		doTweenAlpha('leTweeneth2', 'fraudBGback', 0, 2);
	end
end
