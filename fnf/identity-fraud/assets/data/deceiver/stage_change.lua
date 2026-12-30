
-- Stuff for the part where he's sitting down
function onStepHit()
	if curBeat == 416 then
		setProperty('fraudBGback.visible', false);	
		setProperty('fraudBGSlide.visible', true);
	end
end