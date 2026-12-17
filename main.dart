import 'dart:io';

class Booking {
  final String name;
  final String phone;

  Booking({required this.name, required this.phone});

  @override
  String toString() => '$name - $phone';
}

void main() {
  const int rows = 5;
  const int cols = 5;

  List<List<String>> seats = List.generate(rows, (_) => List.filled(cols, 'E'));

  Map<String, Booking> bookings = {};

  print('Welcome To Our Theater');

  while (true) {
    print('\npress 1 to book new seat');
    print('press 2 to show the theater seats');
    print('press 3 to show users data');
    print('press 4 to exit');
    stdout.write('input=>');

    String? choice = stdin.readLineSync()?.trim();

    if (choice == '1') {
      bookSeat(seats, bookings, rows, cols);
    } else if (choice == '2') {
      printSeats(seats);
    } else if (choice == '3') {
      printBookings(bookings);
    } else if (choice == '4') {
      print('\nFinal Theater Seats:');
      printSeats(seats);
      printBookings(bookings);
      print('\n"See You Back"');
      break;
    } else {
      print('Invalid choice! Please enter a number from 1 to 4.');
    }
  }
}

void bookSeat(
  List<List<String>> seats,
  Map<String, Booking> bookings,
  int rows,
  int cols,
) {
  stdout.write("Enter row (1-$rows) or 'exit' to quit: \ninput=>");
  String? rowInput = stdin.readLineSync()?.trim();

  if (rowInput == null || rowInput.toLowerCase() == 'exit') {
    return;
  }

  int? row = int.tryParse(rowInput);
  if (row == null || row < 1 || row > rows) {
    print('Invalid row! Please enter a number between 1 and $rows.');
    return;
  }

  stdout.write("Enter column (1-$cols): \ninput=>");
  String? colInput = stdin.readLineSync()?.trim();
  int? col = int.tryParse(colInput ?? '');

  if (col == null || col < 1 || col > cols) {
    print('Invalid column! Please enter a number between 1 and $cols.');
    return;
  }

  // ///////////////////
  if (seats[row - 1][col - 1] == 'B') {
    print('Sorry, Seat $row,$col is already booked!');
    return;
  }

  stdout.write("Enter your name: \ninput=>");
  String name = stdin.readLineSync()?.trim() ?? '';

  stdout.write("Enter your phone number: \ninput=>");
  String phone = stdin.readLineSync()?.trim() ?? '';

  if (name.isEmpty || phone.isEmpty) {
    print('Name and phone number cannot be empty.');
    return;
  }

  seats[row - 1][col - 1] = 'B';
  String seatKey = '$row,$col';
  bookings[seatKey] = Booking(name: name, phone: phone);

  print('Seat booked successfully!');
}

void printSeats(List<List<String>> seats) {
  print('\nTheater Seats:');
  for (var row in seats) {
    print(row.join(' '));
  }
}

void printBookings(Map<String, Booking> bookings) {
  print('\nUsers Booking Details:');
  if (bookings.isEmpty) {
    print('No seats booked yet.');
    return;
  }
  bookings.forEach((seatKey, booking) {
    print('Seat $seatKey: $booking');
  });
}
