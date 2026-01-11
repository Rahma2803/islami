class Praytime {
  String name;
  String time;
  String part;
  Praytime({required this.name,required this.time,required this.part});
}
List<Praytime> prayTimes = [
  Praytime(
    name: "Sunrise",
    time: "01:04",
    part: "PM",
  ),
  Praytime(
    name: "Dhuhr",
    time: "01:01",
    part: "PM",
  ),
  Praytime(
    name: "ASR",
    time: "04:38",
    part: "PM",
  ),
  Praytime(
    name: "Maghrib",
    time: "07:57",
    part: "PM",
  ),
  Praytime(
    name: "Isha",
    time: "09:57",
    part: "PM",
  ),
];