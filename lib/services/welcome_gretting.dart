String?
gretting;

class WelcomeGretting {
  const WelcomeGretting();

  String getGretting() {
    final hour = DateTime.now().hour;

    if (hour >=
            6 &&
        hour <=
            12) {
      return 'Buenos dias!';
    }
    if (hour >=
            13 &&
        hour <=
            17) {
      return 'Buenas Tardes!';
    } else {
      return 'Buenas noches!';
    }
  }
}
