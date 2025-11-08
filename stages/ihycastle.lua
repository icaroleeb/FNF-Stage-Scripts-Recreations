pathImage = "backgrounds/mario/madness/IHateYou/"

function onCreate()
    makeLuaSprite("bg", pathImage.."Ladrillos y ventanas", -960, -700)
    setScrollFactor("bg", 0.6, 0.6)
    addLuaSprite("bg")

    makeAnimatedLuaSprite("eyelessboo", pathImage.."Luigi_HY_BG_Assetss", -200, 233)
    addAnimationByPrefix("eyelessboo", "idle", "GhostIdle", 24, false)
    setScrollFactor("eyelessboo", 0.8, 0.8)
    setProperty("eyelessboo.flipX", true)
    setProperty("eyelessboo.alpha", 0)
    addLuaSprite("eyelessboo")

    makeAnimatedLuaSprite("eyelessboo2", pathImage.."Luigi_HY_BG_Assetss", 1200, 133)
    addAnimationByPrefix("eyelessboo2", "idle", "GhostIdle", 24, false)
    setScrollFactor("eyelessboo2", 0.8, 0.8)
    setProperty("eyelessboo2.alpha", 0)
    addLuaSprite("eyelessboo2")

    makeAnimatedLuaSprite("eyelessboo3", pathImage.."Luigi_HY_BG_Assetss", 1150, 333)
    addAnimationByPrefix("eyelessboo3", "idle", "lights back", 24, true)
    setScrollFactor("eyelessboo3", 0.8, 0.8)
    setProperty("eyelessboo3.alpha", 0)
    addLuaSprite("eyelessboo3")

    makeLuaSprite("puenteHate", pathImage.."PuenteCompleto", -1360, -680)
    addLuaSprite("puenteHate")

    makeAnimatedLuaSprite("blueMario", pathImage.."Luigi_HY_BG_Assetss", 100, 352)
    addAnimationByPrefix("blueMario", "dance", "MarioIdle", 24, false)
    addAnimationByPrefix("blueMario", "hey", "MarioIntro", 24, false)
    setProperty("blueMario.alpha", 0)
    addLuaSprite("blueMario")

    makeAnimatedLuaSprite("blueMario2", pathImage.."Luigi_HY_BG_Assetss", 1360, 352)
    addAnimationByPrefix("blueMario2", "dance", "MarioIdle", 24, false)
    addAnimationByPrefix("blueMario2", "hey", "MarioIntro", 24, false)
    setProperty("blueMario2.alpha", 0)
    addLuaSprite("blueMario2")

    makeLuaSprite("degrad", pathImage.."asset_deg", 260, 280)
    screenCenter("degrad")
    setObjectCamera("degrad", "camHUD")
    scaleObject("degrad", 4, 4, false) -- make it false because of the updateHitBox
    addLuaSprite("degrad", false)

    startTween("degradTweenAlpha", "degrad", {alpha = 0}, 0.5, {ease = "quadInOut", type = "PINGPONG"})
end

function onBeatHit()
	if curBeat % getProperty("gfSpeed") == 0 then
        playAnim('eyelessboo', 'idle', true)
        playAnim('eyelessboo2', 'idle', true)
        playAnim('eyelessboo3', 'idle', true)

		playAnim('blueMario', 'dance', true)
		playAnim('blueMario2', 'dance', true)
    end
end