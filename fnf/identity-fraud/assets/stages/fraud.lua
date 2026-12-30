function onCreate()
	-- background shit
	makeLuaSprite('fraudBGback', 'fraudBGback', -600, -300);
	setScrollFactor('fraudBGback', 0.9, 0.9);
	makeLuaSprite('fraudBGshade', 'fraudBGshade', -600, -300);
	setScrollFactor('fraudBGshade', 0.9, 0.9);

	addLuaSprite('fraudBGback', false);
	addLuaSprite('fraudBGshade', true);

	makeLuaSprite('background', 'fraudBGback', -600, -300)
	setScrollFactor('background', 0.9, 0.9);
    addLuaSprite('fraudBGback', true)

    makeAnimatedLuaSprite('fraudBGSlide', 'fraudBGSlide', -1800, -30)
    addAnimationByPrefix('fraudBGSlide', 'fraudBGSlide', 'fraudBGSlide', 24, true )
    setScrollFactor('fraudBGSlide', 1, 1);
    addLuaSprite('fraudBGSlide', false)

	setProperty('fraudBGSlide.visible', false);
end