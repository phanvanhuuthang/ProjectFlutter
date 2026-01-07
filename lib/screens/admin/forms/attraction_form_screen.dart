import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../models/attraction_model.dart';
import '../../../providers/attraction_provider.dart';
import '../../../utils/validators.dart';

class AttractionFormScreen extends StatefulWidget {
  final Attraction? attraction;

  const AttractionFormScreen({Key? key, this.attraction}) : super(key: key);

  @override
  State<AttractionFormScreen> createState() => _AttractionFormScreenState();
}

class _AttractionFormScreenState extends State<AttractionFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();
  final TextEditingController _addressController = TextEditingController();
  final TextEditingController _entryFeeController = TextEditingController();
  final TextEditingController _openingHoursController = TextEditingController();
  final TextEditingController _durationController = TextEditingController();
  final TextEditingController _bestTimeController = TextEditingController();
  final TextEditingController _imageUrlController = TextEditingController();
  final TextEditingController _latitudeController = TextEditingController();
  final TextEditingController _longitudeController = TextEditingController();
  final TextEditingController _tipsController = TextEditingController();

  String _selectedCategory = 'Di tích lịch sử';
  final List<String> _imageUrls = [];
  final List<String> _highlights = [];

  bool _isLoading = false;

  final List<String> _categories = [
    'Di tích lịch sử',
    'Chùa chiền',
    'Công viên',
    'Bảo tàng',
    'Chợ',
    'Làng nghề',
    'Thiên nhiên',
    'Khác'
  ];

  @override
  void initState() {
    super.initState();
    if (widget.attraction != null) {
      _nameController.text = widget.attraction!.name;
      _descriptionController.text = widget.attraction!.description;
      _addressController.text = widget.attraction!.address;
      _entryFeeController.text = widget.attraction!.entryFee.toString();
      _openingHoursController.text = widget.attraction!.openingHours;
      _durationController.text = widget.attraction!.duration;
      _bestTimeController.text = widget.attraction!.bestTime;
      _imageUrlController.text = widget.attraction!.imageUrl;
      _latitudeController.text = widget.attraction!.latitude.toString();
      _longitudeController.text = widget.attraction!.longitude.toString();
      _tipsController.text = widget.attraction!.tips;
      _selectedCategory = widget.attraction!.category;
      _imageUrls.addAll(widget.attraction!.imageUrls);
      _highlights.addAll(widget.attraction!.highlights);
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _descriptionController.dispose();
    _addressController.dispose();
    _entryFeeController.dispose();
    _openingHoursController.dispose();
    _durationController.dispose();
    _bestTimeController.dispose();
    _imageUrlController.dispose();
    _latitudeController.dispose();
    _longitudeController.dispose();
    _tipsController.dispose();
    super.dispose();
  }

  Future<void> _saveAttraction() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isLoading = true);

    final attractionData = {
      'name': _nameController.text.trim(),
      'category': _selectedCategory,
      'description': _descriptionController.text.trim(),
      'address': _addressController.text.trim(),
      'entryFee': double.parse(_entryFeeController.text),
      'price': double.parse(_entryFeeController.text),
      'openingHours': _openingHoursController.text.trim(),
      'openTime': _openingHoursController.text.trim(),
      'duration': _durationController.text.trim(),
      'bestTime': _bestTimeController.text.trim(),
      'imageUrl': _imageUrlController.text.trim(),
      'imageUrls': _imageUrls,
      'latitude': double.parse(_latitudeController.text),
      'longitude': double.parse(_longitudeController.text),
      'highlights': _highlights,
      'tips': _tipsController.text.trim(),
      'rating': widget.attraction?.rating ?? 0.0,
      'reviews': widget.attraction?.reviews ?? 0,
      'nearbyHotels': widget.attraction?.nearbyHotels ?? [],
    };

    final attractionProvider =
        Provider.of<AttractionProvider>(context, listen: false);
    bool success;

    if (widget.attraction != null) {
      success = await attractionProvider.updateAttraction(
          widget.attraction!.id, attractionData);
    } else {
      final newAttraction = Attraction(
        id: '',
        name: _nameController.text.trim(),
        category: _selectedCategory,
        description: _descriptionController.text.trim(),
        imageUrl: _imageUrlController.text.trim(),
        imageUrls: _imageUrls,
        rating: 0.0,
        reviews: 0,
        price: double.parse(_entryFeeController.text),
        entryFee: double.parse(_entryFeeController.text),
        openTime: _openingHoursController.text.trim(),
        openingHours: _openingHoursController.text.trim(),
        duration: _durationController.text.trim(),
        bestTime: _bestTimeController.text.trim(),
        latitude: double.parse(_latitudeController.text),
        longitude: double.parse(_longitudeController.text),
        address: _addressController.text.trim(),
        highlights: _highlights,
        tips: _tipsController.text.trim(),
        nearbyHotels: [],
      );
      success = await attractionProvider.addAttraction(newAttraction);
    }

    setState(() => _isLoading = false);

    if (mounted) {
      if (success) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(widget.attraction != null
                ? 'Cập nhật điểm tham quan thành công!'
                : 'Thêm điểm tham quan thành công!'),
            backgroundColor: Colors.green,
          ),
        );
        Navigator.pop(context);
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(attractionProvider.error),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  void _addItem(List<String> list, String title, String hint) async {
    final controller = TextEditingController();
    final result = await showDialog<String>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(title),
        content: TextField(
          controller: controller,
          decoration: InputDecoration(hintText: hint),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Hủy'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, controller.text.trim()),
            child: const Text('Thêm'),
          ),
        ],
      ),
    );

    if (result != null && result.isNotEmpty) {
      setState(() => list.add(result));
    }
  }

  void _removeItem(List<String> list, int index) {
    setState(() => list.removeAt(index));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.attraction != null
            ? 'Sửa điểm tham quan'
            : 'Thêm điểm tham quan'),
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            TextFormField(
              controller: _nameController,
              decoration: const InputDecoration(
                labelText: 'Tên điểm tham quan *',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.place),
              ),
              validator: Validators.required,
            ),
            const SizedBox(height: 16),
            DropdownButtonFormField<String>(
              value: _selectedCategory,
              decoration: const InputDecoration(
                labelText: 'Danh mục *',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.category),
              ),
              items: _categories.map((category) {
                return DropdownMenuItem(value: category, child: Text(category));
              }).toList(),
              onChanged: (value) => setState(() => _selectedCategory = value!),
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _addressController,
              decoration: const InputDecoration(
                labelText: 'Địa chỉ *',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.location_on),
              ),
              maxLines: 2,
              validator: Validators.required,
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _entryFeeController,
              decoration: const InputDecoration(
                labelText: 'Giá vé (VND) *',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.attach_money),
                helperText: 'Nhập 0 nếu miễn phí',
              ),
              keyboardType: TextInputType.number,
              validator: Validators.validatePrice,
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _openingHoursController,
              decoration: const InputDecoration(
                labelText: 'Giờ mở cửa *',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.access_time),
                helperText: 'Ví dụ: 7:00 - 18:00',
              ),
              validator: Validators.required,
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _durationController,
              decoration: const InputDecoration(
                labelText: 'Thời gian tham quan *',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.timer),
                helperText: 'Ví dụ: 1-2 giờ',
              ),
              validator: Validators.required,
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _bestTimeController,
              decoration: const InputDecoration(
                labelText: 'Thời gian tốt nhất',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.wb_sunny),
                helperText: 'Ví dụ: Buổi sáng',
              ),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: TextFormField(
                    controller: _latitudeController,
                    decoration: const InputDecoration(
                      labelText: 'Vĩ độ *',
                      border: OutlineInputBorder(),
                      prefixIcon: Icon(Icons.map),
                    ),
                    keyboardType: TextInputType.number,
                    validator: Validators.validateLatitude,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: TextFormField(
                    controller: _longitudeController,
                    decoration: const InputDecoration(
                      labelText: 'Kinh độ *',
                      border: OutlineInputBorder(),
                      prefixIcon: Icon(Icons.map),
                    ),
                    keyboardType: TextInputType.number,
                    validator: Validators.validateLongitude,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _imageUrlController,
              decoration: const InputDecoration(
                labelText: 'URL hình ảnh chính *',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.image),
              ),
              validator: Validators.validateUrl,
            ),
            const SizedBox(height: 16),
            _buildListSection(
              title: 'Hình ảnh bổ sung',
              items: _imageUrls,
              onAdd: () =>
                  _addItem(_imageUrls, 'Thêm URL hình ảnh', 'https://...'),
              onRemove: (index) => _removeItem(_imageUrls, index),
            ),
            const SizedBox(height: 16),
            _buildListSection(
              title: 'Điểm nổi bật',
              items: _highlights,
              onAdd: () => _addItem(
                  _highlights, 'Thêm điểm nổi bật', 'Mô tả điểm nổi bật'),
              onRemove: (index) => _removeItem(_highlights, index),
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _descriptionController,
              decoration: const InputDecoration(
                labelText: 'Mô tả *',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.description),
              ),
              maxLines: 5,
              validator: Validators.required,
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _tipsController,
              decoration: const InputDecoration(
                labelText: 'Lời khuyên',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.lightbulb),
              ),
              maxLines: 3,
            ),
            const SizedBox(height: 32),
            ElevatedButton(
              onPressed: _isLoading ? null : _saveAttraction,
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.all(16),
              ),
              child: _isLoading
                  ? const SizedBox(
                      height: 20,
                      width: 20,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : Text(widget.attraction != null
                      ? 'Cập nhật'
                      : 'Thêm điểm tham quan'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildListSection({
    required String title,
    required List<String> items,
    required VoidCallback onAdd,
    required Function(int) onRemove,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              title,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
            ),
            const Spacer(),
            TextButton.icon(
              onPressed: onAdd,
              icon: const Icon(Icons.add, size: 18),
              label: const Text('Thêm'),
            ),
          ],
        ),
        if (items.isEmpty)
          const Padding(
            padding: EdgeInsets.all(8.0),
            child:
                Text('Chưa có mục nào', style: TextStyle(color: Colors.grey)),
          )
        else
          ...items.asMap().entries.map((entry) {
            final index = entry.key;
            final item = entry.value;
            return Card(
              margin: const EdgeInsets.only(bottom: 8),
              child: ListTile(
                title: Text(item, maxLines: 2, overflow: TextOverflow.ellipsis),
                trailing: IconButton(
                  icon: const Icon(Icons.delete, color: Colors.red),
                  onPressed: () => onRemove(index),
                ),
              ),
            );
          }).toList(),
      ],
    );
  }
}
