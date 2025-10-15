class CustomDuration{
  final int _milliseconds;  
  CustomDuration(this._milliseconds);
  CustomDuration.fromHours(int hours) : _milliseconds = hours * 3600000;  
  CustomDuration.fromMinutes(int minutes) : _milliseconds = minutes * 60000;  
  CustomDuration.fromSeconds(int seconds) : _milliseconds = seconds * 1000; 

  CustomDuration operator +(CustomDuration other) {
    return CustomDuration(_milliseconds + other._milliseconds);
  }
  CustomDuration operator -(CustomDuration other) {
    if (_milliseconds < other._milliseconds) {
      throw Exception("Negative duration not allowed");
    }
    return CustomDuration(_milliseconds - other._milliseconds);
  }
  bool operator >(CustomDuration other) {
    return _milliseconds > other._milliseconds;
  }
  @override
  String toString() {
    int seconds = (_milliseconds / 1000).round();
    int minutes = (seconds / 60).floor();
    seconds = seconds % 60;
    int hours = (minutes / 60).floor();
    minutes = minutes % 60;
    return '$hours hours, $minutes minutes, $seconds seconds';
  }
}

// class MyDuration {
//   // Display the duration in a readable format
//   @override
//   String toString() {
//     int seconds = (_milliseconds / 1000).round();
//     int minutes = (seconds / 60).floor();
//     seconds = seconds % 60;
//     int hours = (minutes / 60).floor();
//     minutes = minutes % 60;
//     return '$hours hours, $minutes minutes, $seconds seconds';
//   }
// }

void main() {
  CustomDuration duration1 = CustomDuration.fromHours(3); // 3 hours
  CustomDuration duration2 = CustomDuration.fromMinutes(45); // 45 minutes
  print(duration1 + duration2); // 3 hours, 45 minutes, 0 seconds
  print(duration1 > duration2); //true

  try {
    print(duration2 - duration1); // This will throw an exception
  } catch (e) {
    print(e); 
  }
}
