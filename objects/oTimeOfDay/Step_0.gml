if (!variable_global_exists("GameTimeScale")) {
    exit;
}

var _deltaSeconds = delta_time / 1000000;
var _gameSeconds = _deltaSeconds * global.GameTimeScale;

with (oPlot) {

    if (Crop != undefined && !IsFullyGrown && !IsDead && IsWatered) {

        var _sprite = Crop.Sprite;

        if (sprite_exists(_sprite)) {

            var _totalFrames = sprite_get_number(_sprite);
            var _lastFrame = _totalFrames - 1;

            var _growthSpeed = 1;

            if (isFertilized) {
                _growthSpeed = FertilizerSpeed;
            }

            Tick += _gameSeconds * _growthSpeed;

            var _growTime = Crop.GrowTime;

            if (_growTime > 0) {

                var _progress = clamp(Tick / _growTime, 0, 1);

                Stage = floor(_progress * _lastFrame);

                if (Tick >= _growTime) {

                    Tick = _growTime;
                    Stage = _lastFrame;
                    IsFullyGrown = true;
                }
            }
        }
    }
}