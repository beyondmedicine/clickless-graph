import 'package:flutter/widgets.dart';
import 'package:path_drawing/path_drawing.dart';

extension CanvasCelebrateImageExtension on Canvas {
  /// 박수 이미지를 [rect] 안에 그린다.
  void drawCelebrateImage(Rect rect) {
    save();
    translate(rect.left, rect.top);
    scale(rect.width / _viewBoxSize, rect.height / _viewBoxSize);

    // 뒤쪽 손은 앞쪽 손과 같은 모양을 왼쪽 위로 옮긴 것
    drawPath(_handPath.shift(_backHandOffset), Paint()..color = _backHandColor);
    drawPath(_handPath, Paint()..color = _frontHandColor);

    restore();
  }
}

const _viewBoxSize = 36.0;
const _backHandOffset = Offset(-4.8633, -1.8574);
const _backHandColor = Color(0xFF006DB3);
const _frontHandColor = Color(0xFFFFB800);

final _handPath = parseSvgPathData(_handPathData);

const String _handPathData = """M17.3574 6.2938
L28.0546 16.9910
L26.6329 11.6896
A1.7414 1.7414 0 0 1 29.9971 10.7882
L32.9870 21.9541
L31.1266 23.8145
L33.5887 26.2766
L26.0887 33.7765
L23.6266 31.3145
L21.7496 33.1916
L7.9800 19.4221
A1.7414 1.7414 0 0 1 10.4428 16.9593
L15.8778 22.3943
L16.1893 21.7714
L9.0348 14.6170
A1.7414 1.7414 0 0 1 11.4976 12.1542
L17.8311 18.4878
L18.1426 17.8647
L10.0896 9.8118
A1.7414 1.7414 0 0 1 12.5524 7.3490
L19.7845 14.5811
L20.0960 13.9579
L14.8946 8.7566
A1.7414 1.7414 0 0 1 17.3574 6.2938
Z""";
