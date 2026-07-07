var pathImage = "backgrounds/mario/madness/mx/";

var creepyCloud:BGSprite;

function onCreate()
{
    var bg:BGSprite = new BGSprite(pathImage + 'MX_BG_Assets_2', 1500, 800, 0.8, 0.8, ['BushIdle'], true);
    // bg.setGraphicSize(Std.int(bg.width * 1.6));
    bg.antialiasing = ClientPrefs.globalAntialiasing;
    addBehindGF(bg);

    creepyCloud = new BGSprite(pathImage + 'MX_BG_Assets_2', 500, -400, 0.6, 0.6, ['Cloud'], false);
    // creepyCloud.setGraphicSize(Std.int(bg.width * 1.6));
    creepyCloud.antialiasing = ClientPrefs.globalAntialiasing;
    addBehindGF(creepyCloud);

    var floorEXE:BGSprite = new BGSprite(pathImage + '2', -500, -200, 1, 1); // suelo
    floorEXE.setGraphicSize(Std.int(floorEXE.width * 1));
    floorEXE.updateHitbox();
    floorEXE.antialiasing = false;
    addBehindGF(floorEXE);

    brickslandEXE = new BGSprite(pathImage + '1', -500, -400, 1.2, 1.2); // bloques
    brickslandEXE.setGraphicSize(Std.int(brickslandEXE.width * 1));
    brickslandEXE.updateHitbox();
    brickslandEXE.visible = false;
    brickslandEXE.antialiasing = false;
    addBehindGF(brickslandEXE);

    var epicbgthings = new FlxTypedGroup(); // ignore the tags mx pc mario port pc port 85 bg

    var posFix = [1430, 360];

    var luigiempa:BGSprite = new BGSprite(pathImage + 'MX_BG_Assets_1', 1767 + posFix[0], 950 + posFix[1], 1, 1, ['LucasHead'], true);
    luigiempa.antialiasing = ClientPrefs.globalAntialiasing;
    epicbgthings.add(luigiempa);

    var luigibody:BGSprite = new BGSprite(pathImage + 'MX_BG_Assets_1', 1383 + posFix[0], 1460 + posFix[1], 1, 1, ['Lucasody'], true);
    luigibody.antialiasing = ClientPrefs.globalAntialiasing;
    epicbgthings.add(luigibody);

    var dedtoad:BGSprite = new BGSprite(pathImage + 'MX_BG_Assets_1', 1483, 1860, 1, 1, ['ToadBody'], true);
    dedtoad.antialiasing = ClientPrefs.globalAntialiasing;
    epicbgthings.add(dedtoad);

    addBehindGF(epicbgthings);
}

var vcrShader;
var borderShader;

var usefilters:Bool = true;

function onCreatePost()
{
    vcrShader = newShader("VCRMario85");
    borderShader = newShader("VCRBorder");

    if (usefilters)
    {
        camGame.filters = [new ShaderFilter(vcrShader), new ShaderFilter(borderShader)];
        camHUD.filters = [new ShaderFilter(vcrShader), new ShaderFilter(borderShader)];
    }
    else
    {
        addCameraShader(camGame, vcrShader);
        addCameraShader(camGame, borderShader);

        addCameraShader(camHUD, vcrShader);
        addCameraShader(camHUD, borderShader);
    }
}

var fakeElapsed:Float = 0;

function onUpdatePost(elapsed)
{
    fakeElapsed += elapsed;
    vcrShader.setFloat("time", fakeElapsed);
}

function onBeatHit()
{
    creepyCloud.dance();
}

function onDestroy()
{
    removeCameraShader(camGame, vcrShader);
    removeCameraShader(camGame, borderShader);

    removeCameraShader(camHUD, vcrShader);
    removeCameraShader(camHUD, borderShader);
}

function addCameraShader(camera:FlxCamera, shader:Dynamic, ?keepOtherShaders:Bool = true)
{
    var daFilters = (keepOtherShaders && camera.filters != null) ? camera.filters : [];
    daFilters.push(new ShaderFilter(shader));
    camera.filters = daFilters;
}

function removeCameraShader(camera:FlxCamera, shader:Dynamic, ?keepOtherShaders:Bool = true)
{
    if (camera.filters != null) {
        var filters = camera.filters;

        filters = filters.filter(function(f:BitmapFilter) {
            var shaderF = Std.downcast(f, ShaderFilter);
            return shaderF == null || shaderF.shader != shader;
        });
        camera.filters = filters;
    }
}