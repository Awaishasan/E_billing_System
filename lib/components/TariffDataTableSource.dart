import 'package:flutter/material.dart';

class TariffDataTableSource extends DataTableSource {
  final List<Map<String, dynamic>> tariffs;
  final Function(int id) onDelete;

  TariffDataTableSource({required this.tariffs, required this.onDelete});

  @override
  DataRow getRow(int index) {
    final tariff = tariffs[index];
    return DataRow(cells: [
      DataCell(Text(tariff['RATE1'].toString())),
      DataCell(Text(tariff['RATE2'].toString())),
      DataCell(Text(tariff['RATE3'].toString())),
      DataCell(Text(tariff['starting_date'].toString().split('T').first)),
      DataCell(
        IconButton(
          icon: const Icon(Icons.delete, color: Colors.red),
          onPressed: () => onDelete(tariff['TARIFF_ID']),
        ),
      ),
    ]);
  }

  @override
  bool get isRowCountApproximate => false;

  @override
  int get rowCount => tariffs.length;

  @override
  int get selectedRowCount => 0;
}
