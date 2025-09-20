import 'package:flutter/material.dart';

enum WeekType { monday, tuesday, wednesday, thursday, friday, saturday, sunday }

class ClassEle {
  String name;
  WeekType week;
  int start;
  int end;
  String desc;
  Color color;
  ClassEle({
    required this.name,
    required this.week,
    required this.start,
    required this.end,
    this.desc = "",
    this.color = Colors.redAccent,
  });

  ClassEle copyWith({
    String? name,
    WeekType? week,
    int? start,
    int? end,
    String? desc,
    Color? color,
  }) {
    return ClassEle(
      name: name ?? this.name,
      week: week ?? this.week,
      start: start ?? this.start,
      end: end ?? this.end,
      desc: desc ?? this.desc,
      color: color ?? this.color,
    );
  }

  void copyFrom(ClassEle from) {
    name = from.name;
    week = from.week;
    start = from.start;
    end = from.end;
    desc = from.desc;
    color = from.color;
  }

  bool compare(ClassEle target) {
    return name == target.name &&
        week == target.week &&
        start == target.start &&
        end == target.end &&
        desc == target.desc &&
        color == target.color;
  }
}

typedef CalenderItem = List<ClassEle>;
typedef CalenderDatas = Map<String, CalenderItem>;

CalenderDatas calenderDatas = {
  "시간표1": [
    ClassEle(
      name: '게임제작프로젝트(1)',
      week: WeekType.monday,
      start: 6,
      end: 8,
      desc: "B405",
      color: Colors.orange,
    ),
    ClassEle(
      name: '모바일 UI/UX 프로젝트',
      week: WeekType.monday,
      start: 1,
      end: 3,
      desc: "B407",
      color: Colors.redAccent,
    ),
    ClassEle(
      name: '게임 인공지능',
      week: WeekType.wednesday,
      start: 2,
      end: 4,
      desc: "B405",
      color: Colors.lightGreen,
    ),
    ClassEle(
      name: '전공기초영어(2)',
      week: WeekType.thursday,
      start: 1,
      end: 3,
      color: Colors.cyan,
      desc: "22",
    ),
    ClassEle(
      name: '전공기초영어(21)',
      week: WeekType.thursday,
      start: 5,
      end: 6,
      color: Colors.cyan,
      desc: "11",
    ),
    ClassEle(
      name: '사이드 프로젝트',
      week: WeekType.saturday,
      start: 9,
      end: 9,
      color: Colors.indigo,
    ),
    ClassEle(
      name: '포트폴리오 개발',
      week: WeekType.saturday,
      start: 3,
      end: 6,
      color: Colors.amber,
    ),
    ClassEle(
      name: '사이드 프로젝트 회의',
      week: WeekType.saturday,
      start: 11,
      end: 13,
      color: Colors.blueGrey,
    ),
    ClassEle(
      name: '웹 프로젝트 회의',
      week: WeekType.sunday,
      start: 13,
      end: 14,
      color: Colors.teal,
    ),
  ],
  "시간표2": [
    ClassEle(
      name: '모바일 UI/UX 프로젝트',
      week: WeekType.monday,
      start: 1,
      end: 3,
      desc: "B407",
      color: Colors.redAccent,
    ),
  ],
};

List<WeekType> getWeekList(String name) {
  List<WeekType> weekList = [
    WeekType.monday,
    WeekType.tuesday,
    WeekType.wednesday,
    WeekType.thursday,
    WeekType.friday,
  ];
  if (!calenderDatas.containsKey(name)) return weekList;
  CalenderItem calender = calenderDatas[name]!;
  List<WeekType> optional = [WeekType.saturday, WeekType.sunday];
  for (WeekType week in optional) {
    for (ClassEle ele in calender) {
      if (ele.week == week) {
        weekList.add(week);
        break;
      }
    }
  }
  return weekList;
}

class TaskType {
  String content;
  bool completed;
  String? className;

  TaskType({required this.content, this.completed = false, this.className});
}

List<TaskType> taskData = [
  TaskType(
    content: "모바일 앱 디자인 및 유저플로우 제작 (페이지별 기능 정의 및 1차 디자인)",
    className: "모바일 UI/UX 프로젝트",
  ),
  TaskType(
    content: "프로토타입 필수 기능 구현하기 (Deep GrabComponent)",
    className: "게임제작프로젝트(1)",
  ),
  TaskType(content: "인공지능 소설 읽고 paragraph 작성하기", className: "게임 인공지능"),
  TaskType(
    content: "Write the description about My Smart Cafe design",
    className: "전공기초영어(2)",
  ),
  TaskType(content: "과제 1"),
  TaskType(content: "과제 2"),
];
