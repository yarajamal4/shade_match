import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

// The character is drawn as SVG built in code, so every color can change.

String _hex(Color c) =>
    '#${(c.value & 0xFFFFFF).toRadixString(16).padLeft(6, '0')}';
Color _mix(Color a, double t, Color b) => Color.lerp(a, b, t)!;
String _nl(String c, [String w = '.8', String op = '1']) =>
    'fill="none" stroke="$c" stroke-width="$w" stroke-opacity="$op" stroke-linecap="round"';

String buildAvatarSvg({
  required Color hijab,
  required Color outfit,
  required Color skin,
  required Color pants,
  required Color shoes,
  required Color bag,
  bool faceOnly = false,
}) {
  final h = _hex(hijab), hd = _hex(_mix(hijab, .16, Colors.black));
  final o = _hex(outfit), od = _hex(_mix(outfit, .2, Colors.black));
  final p = _hex(pants), sh = _hex(shoes), ac = _hex(bag);
  final s = _hex(skin);
  final sk = _hex(_mix(skin, .14, const Color(0xFFC0504A)));
  final sl = _hex(_mix(skin, .25, Colors.white));
  const dk = '#3A2A2E';
  const L =
      'stroke="#3A2A2E" stroke-width=".9" stroke-linejoin="round" stroke-linecap="round"';
  final vb = faceOnly ? '72 0 96 96' : '40 0 170 434';

  return '''<svg viewBox="$vb" xmlns="http://www.w3.org/2000/svg">
<path d="M90 402L121 400L122 418Q106 424 88 421Q86 410 90 402Z M118 400L156 400Q168 408 168 417Q148 427 120 423Z" fill="$sh" $L/>
<path d="M87 418Q106 426 122 417L122 421Q106 429 87 423Z M120 420Q146 429 169 416L169 420Q146 432 120 426Z" fill="#FFFFFF" $L/>
<path d="M79 224L153 226C158 290 168 350 171 408L89 408C86 350 80 290 79 224Z" fill="$p" $L/>
<path d="M122 230C124 300 121 360 124 408L171 408C168 350 158 290 153 226Z" fill="#000000" fill-opacity=".12"/>
<path d="M122 232C124 300 121 360 124 406M96 240C94 300 92 350 93 400M142 244C146 300 152 350 156 400" ${_nl(dk, '.8', '.6')}/>
<path d="M148 76C170 84 182 118 187 163C188 172 182 178 175 184C169 190 164 195 162 200L140 200Z" fill="$h" $L/>
<path d="M160 100C170 130 176 150 176 176" ${_nl(dk, '.8', '.5')}/>
<path d="M88 86C100 82 130 82 148 86C160 92 166 100 166 116L164 170L160 205L158 232C135 238 100 238 74 232L72 205L70 170L72 116C72 100 78 90 88 86Z" fill="$o" $L/>
<path d="M73 220Q116 230 160 222L160 232C135 238 100 238 74 232Z" fill="$od" $L/>
<path d="M90 90C110 120 130 180 140 222" ${_nl(dk, '3.4')}/>
<path d="M90 90C110 120 130 180 140 222" ${_nl(ac, '2.2')}/>
<path d="M72 108C62 140 58 175 64 196C70 206 84 206 92 202L100 196C92 180 86 150 84 118Z" fill="$o" $L/>
<path d="M160 100C170 116 168 150 160 178C150 196 130 204 118 208L108 198C122 186 142 170 150 140C154 124 156 110 154 100Z" fill="$o" $L/>
<path d="M150 110C146 150 130 180 108 198L118 208C130 204 150 196 160 178C168 150 170 116 160 100Z" fill="$od" fill-opacity=".35"/>
<path d="M78 202L100 194L104 207L82 213Z M104 198L124 190L128 204L108 212Z" fill="$od" $L/>
<path d="M90 209Q92 199 102 199L110 202Q116 208 112 219Q106 225 96 223Q88 219 90 209Z M105 205Q113 197 121 201Q123 211 117 221Q109 225 105 217Z" fill="$s" $L/>
<path d="M96 212L99 218M101 210L103 217M111 208L113 214M116 207L117 213" ${_nl(dk, '.8', '.5')}/>
<path d="M136 222L164 222Q168 224 167 230L164 246Q163 249 160 249L140 249Q137 249 136 246L133 230Q132 224 136 222Z" fill="$ac" $L/>
<path d="M134 225Q150 240 166 225L166 230Q150 244 134 230Z" fill="#000000" fill-opacity=".18" $L/>
<circle cx="150" cy="238" r="2" fill="#FFFFFF" fill-opacity=".85"/>
<path d="M119 3C142 2 160 22 161 52C162 66 158 76 150 84C140 98 112 100 98 92C92 88 90 82 96 78C90 74 78 60 80 40C80 16 98 3 119 3Z" fill="$h" $L/>
<path d="M140 10C154 26 156 60 148 82" ${_nl(hd, '1.4', '.6')}/>
<path d="M96 78C110 90 140 94 156 80C164 84 168 94 164 100C146 106 114 106 94 96Q90 86 96 78Z" fill="$h" $L/>
<path d="M104 94C120 100 140 98 156 90M116 86C124 92 134 92 144 88" ${_nl(hd, '.8', '.7')}/>
<ellipse cx="119" cy="50" rx="28.5" ry="33.5" fill="$hd" fill-opacity=".55"/>
<path d="M119 20C135 20 145 33 144 50C143 66 133 78 119 78C105 78 95 66 94 50C93 33 103 20 119 20Z" fill="$s" $L/>
<path d="M105 70C112 76 126 76 133 70C128 80 110 80 105 70Z" fill="$sk" fill-opacity=".35"/>
<ellipse cx="111" cy="42" rx="9" ry="6" fill="$sl" fill-opacity=".45"/>
<path d="M94 44C94 26 106 20 119 20C132 20 144 26 144 44C138 32 128 28 119 28C110 28 100 32 94 44Z" fill="$h" $L/>
</svg>''';
}

class Avatar extends StatelessWidget {
  final Color hijab, outfit, skin, pants, shoes, bag;
  final bool faceOnly;

  const Avatar({
    super.key,
    required this.hijab,
    required this.outfit,
    required this.skin,
    this.pants = const Color(0xFF2B2B2E),
    this.shoes = Colors.white,
    this.bag = const Color(0xFFC49A6C),
    this.faceOnly = false,
  });

  @override
  Widget build(BuildContext context) {
    final svg = buildAvatarSvg(
      hijab: hijab,
      outfit: outfit,
      skin: skin,
      pants: pants,
      shoes: shoes,
      bag: bag,
      faceOnly: faceOnly,
    );
    return SizedBox.expand(
      child: AnimatedSwitcher(
        duration: const Duration(milliseconds: 300),
        child: SvgPicture.string(
          svg,
          key: ValueKey(svg),
          fit: faceOnly ? BoxFit.cover : BoxFit.contain,
          width: double.infinity,
          height: double.infinity,
        ),
      ),
    );
  }
}
