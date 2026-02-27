// import 'package:flutter/material.dart';
// import 'package:geolocationpro/models/holidays_screen/announcments_screen_model.dart';
//
// class AnnouncementScreenSearchDelegate extends SearchDelegate {
//   final List<Announcement> holidays;
//
//   AnnouncementScreenSearchDelegate(this.holidays);
//
//   @override
//   List<Widget>? buildActions(BuildContext context) {
//     return [
//       IconButton(
//           icon: const Icon(Icons.clear),
//           onPressed: () {
//             query = '';
//           }),
//     ];
//   }
//
//   @override
//   Widget? buildLeading(BuildContext context) {
//     return IconButton(
//         icon: const Icon(Icons.arrow_back),
//         onPressed: () {
//           close(context, null);
//         });
//   }
//
//   @override
//   Widget buildResults(BuildContext context) {
//     final results = holidays
//         .where((holiday) =>
//         holiday.title.toLowerCase().contains(query.toLowerCase()))
//         .toList();
//
//     return ListView.builder(
//       itemCount: results.length,
//       itemBuilder: (context, index) {
//         return ListTile(
//           title: Text(results[index].title),
//           subtitle:
//           Text("${results[index].startDate} - ${results[index].endDate}"),
//         );
//       },
//     );
//   }
//
//   @override
//   Widget buildSuggestions(BuildContext context) {
//     final suggestions = holidays
//         .where((holiday) =>
//         holiday.title.toLowerCase().contains(query.toLowerCase()))
//         .toList();
//
//     return ListView.builder(
//       itemCount: suggestions.length,
//       itemBuilder: (context, index) {
//         return ListTile(
//           title: Text(suggestions[index].title),
//         );
//       },
//     );
//   }
// }
