import 'package:flutter/material.dart';
import 'package:mobile_notes/widgets/txt.dart';

class PersonaPage extends StatelessWidget {
  const PersonaPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        Txt("Target Persona", size: 30),
        _persona(
          context,
          "persona_1.png",
          "대학 신입생 \"민수\"",
          "20세, 대학교 1학년 신입생 / ENTJ",
          "성실하고 계획적인 성격으로, 해야 할 일이 있으면 미리미리 모두 끝내 놓아야 마음이 편안한 성격의 민수.\n"
              "대학교에 입학하고 졸업에 필요한 학점을 최대한 빠르게 채우기 위해 이번 학기에 최대한 빈 시간이 없도록 수강 신청을 했다.\n"
              "하지만, 시간마다 다른 수업의 필기를 하고 노트 정리를 하지 못 할 정도로 바쁘다 보니 정리가 안된 메모들도 몇몇 있다.\n"
              "복습을 하기 위해 필기했던 내용들을 살펴볼 때마다, 너무 많은 양의 메모들 사이에서 원하는 내용을 찾기에 어려움을 느끼곤 한다.\n"
              "민수에게는 문서 정리에 신경 쓰지 않고 학습의 도움을 받을 수 있는 앱이 필요하다.",
        ),
        _persona(
          context,
          "persona_2.png",
          "신입사원 \"경민\"",
          "27세, 새로 입사한 신입 사원 / INFJ",
          "차분하고 성실한 성격으로, 맡은 업무를 꼼꼼히 정리해두어야 마음이 편한 INFJ 성향의 경민.\n"
              "하지만 막 입사한 신입사원인 그는 하루에도 몇 번씩 이어지는 회의와 보고서 작성으로 지쳐가고 있다.\n"
              "회의 도중 쏟아지는 수많은 정보와 어려운 전문 용어들 때문에 필기를 해도 나중에 다시 보면 이해하기 어려운 경우가 많다.\n"
              "또한, 완벽주의 성향이 있어서 ‘정리가 안 된 메모’를 그냥 두지 못하고, 회의록을 다시 다듬는 데에도 많은 시간을 쓰곤 한다.\n"
              "경민은 매번 노트 정리에 시간을 빼앗기지 않고, 회의의 핵심만 빠르게 정리하여 업무 효율을 높이고 마음의 안정을 되찾길 원한다.\n"
              "또한 용어를 이해하기 쉽게 풀어주고, 자동으로 시각 자료를 만들어주는 앱이 필요하다.",
        ),
      ],
    );
  }

  Widget _image(BuildContext context, String path) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(15),
      child: Image.asset(
        "assets/$path",
        height: MediaQuery.of(context).size.height / 3.3,
      ),
    );
  }

  Widget _persona(
    BuildContext context,
    String img,
    String name,
    String desc,
    String content,
  ) {
    return Row(
      spacing: 25,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        _image(context, img),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Txt(name, size: 26),
            Txt(desc, size: 15),
            SizedBox(height: 15),
            Txt(content, size: 18),
          ],
        ),
      ],
    );
  }
}
