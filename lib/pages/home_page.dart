import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../models/herb.dart';
import '../models/prescription_item.dart';
import '../data/herb_data.dart';
import '../widgets/herb_button.dart';

class HomePage extends StatefulWidget {
  const HomePage({Key? key}) : super(key: key);

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final List<Herb> _herbs = HerbData.getDefaultHerbs();
  final List<PrescriptionItem> _currentPrescription = [];
  final List<String> _doseOptions = HerbData.getDoseOptions();

  void _addHerbToPrescription(Herb herb) {
    showDialog(
      context: context,
      builder: (context) => _DoseSelectionDialog(
        herbName: herb.name,
        defaultDose: herb.defaultDose,
        doseOptions: _doseOptions,
        onConfirm: (dose) {
          setState(() {
            _currentPrescription.add(
              PrescriptionItem(name: herb.name, dose: dose),
            );
          });
        },
      ),
    );
  }

  void _removeItem(int index) {
    setState(() {
      _currentPrescription.removeAt(index);
    });
  }

  void _editDose(int index) {
    final item = _currentPrescription[index];
    showDialog(
      context: context,
      builder: (context) => _DoseSelectionDialog(
        herbName: item.name,
        defaultDose: item.dose,
        doseOptions: _doseOptions,
        onConfirm: (newDose) {
          setState(() {
            _currentPrescription[index].dose = newDose;
          });
        },
      ),
    );
  }

  void _generatePrescription() {
    if (_currentPrescription.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('请先选择药材', style: TextStyle(fontSize: 20)),
          duration: Duration(seconds: 2),
        ),
      );
      return;
    }

    final prescription = _buildPrescriptionText();
    
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text(
          '处方结果',
          style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
        ),
        content: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                '当前处方:',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),
              Text(
                prescription,
                style: const TextStyle(fontSize: 20, height: 1.8),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () {
              Clipboard.setData(ClipboardData(text: prescription));
              Navigator.of(context).pop();
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('处方已复制到剪贴板', style: TextStyle(fontSize: 20)),
                  duration: Duration(seconds: 2),
                ),
              );
            },
            child: const Text('复制', style: TextStyle(fontSize: 22)),
          ),
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('关闭', style: TextStyle(fontSize: 22)),
          ),
        ],
      ),
    );
  }

  String _buildPrescriptionText() {
    final buffer = StringBuffer();
    buffer.writeln('当前处方:\n');
    for (var item in _currentPrescription) {
      buffer.writeln('${item.name}  ${item.dose}');
    }
    return buffer.toString();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      body: Column(
        children: [
          _buildPrescriptionPanel(),
          Expanded(
            child: _buildHerbGrid(),
          ),
          _buildActionButtons(),
        ],
      ),
    );
  }

  Widget _buildPrescriptionPanel() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.grey.shade300,
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            '当前处方:',
            style: TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
          const SizedBox(height: 12),
          if (_currentPrescription.isEmpty)
            const Text(
              '尚未选择药材',
              style: TextStyle(fontSize: 20, color: Colors.grey),
            )
          else
            Wrap(
              spacing: 10,
              runSpacing: 10,
              children: _currentPrescription.asMap().entries.map((entry) {
                final index = entry.key;
                final item = entry.value;
                return _buildPrescriptionChip(item, index);
              }).toList(),
            ),
        ],
      ),
    );
  }

  Widget _buildPrescriptionChip(PrescriptionItem item, int index) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.green.shade50,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.green.shade300),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          GestureDetector(
            onTap: () => _editDose(index),
            child: Text(
              '${item.name}  ${item.dose}',
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          const SizedBox(width: 8),
          GestureDetector(
            onTap: () => _removeItem(index),
            child: const Icon(Icons.close, size: 20, color: Colors.red),
          ),
        ],
      ),
    );
  }

  Widget _buildHerbGrid() {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: GridView.builder(
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          childAspectRatio: 1.5,
        ),
        itemCount: _herbs.length,
        itemBuilder: (context, index) {
          return HerbButton(
            herb: _herbs[index],
            onTap: () => _addHerbToPrescription(_herbs[index]),
          );
        },
      ),
    );
  }

  Widget _buildActionButtons() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.grey.shade300,
            blurRadius: 8,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: ElevatedButton(
              onPressed: () {
                setState(() {
                  _currentPrescription.clear();
                });
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.orange,
                padding: const EdgeInsets.symmetric(vertical: 20),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: const Text(
                '清空处方',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: ElevatedButton(
              onPressed: _generatePrescription,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue,
                padding: const EdgeInsets.symmetric(vertical: 20),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: const Text(
                '生成处方',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _DoseSelectionDialog extends StatelessWidget {
  final String herbName;
  final String defaultDose;
  final List<String> doseOptions;
  final Function(String) onConfirm;

  const _DoseSelectionDialog({
    required this.herbName,
    required this.defaultDose,
    required this.doseOptions,
    required this.onConfirm,
  });

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(
        herbName,
        style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
        textAlign: TextAlign.center,
      ),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text(
            '请选择剂量:',
            style: TextStyle(fontSize: 22),
          ),
          const SizedBox(height: 20),
          Wrap(
            spacing: 12,
            runSpacing: 12,
            alignment: WrapAlignment.center,
            children: doseOptions.map((dose) {
              final isDefault = dose == defaultDose;
              return InkWell(
                onTap: () {
                  onConfirm(dose);
                  Navigator.of(context).pop();
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 24,
                    vertical: 16,
                  ),
                  decoration: BoxDecoration(
                    color: isDefault ? Colors.blue : Colors.grey.shade200,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(
                      color: isDefault ? Colors.blue.shade700 : Colors.grey.shade400,
                      width: 2,
                    ),
                  ),
                  child: Text(
                    dose,
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: isDefault ? Colors.white : Colors.black87,
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('取消', style: TextStyle(fontSize: 22)),
        ),
      ],
    );
  }
}
