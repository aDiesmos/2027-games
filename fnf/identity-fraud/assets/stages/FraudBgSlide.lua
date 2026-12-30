function onCreate()
    makeLuaSprite('background', 'fraudBGback', -600, -300)
	setScrollFactor('background', 0.9, 0.9);
    addLuaSprite('fraudBGback', true)

    makeAnimatedLuaSprite('fraudBGSlide', 'fraudBGSlide', -1800, -30)
    addAnimationByPrefix('fraudBGSlide', 'fraudBGSlide', 'fraudBGSlide', 24, true )
    setScrollFactor('fraudBGSlide', 1, 1);
    addLuaSprite('fraudBGSlide', false)
end