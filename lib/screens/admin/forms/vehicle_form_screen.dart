import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../models/vehicle_model.dart';
import '../../../providers/vehicle_provider.dart';
import '../../../utils/validators.dart';

class VehicleFormScreen extends StatefulWidget {
  final VehicleModel? vehicle;

  const VehicleFormScreen({Key? key, this.vehicle}) : super(key: key);

  @override
  State<VehicleFormScreen> createState() => _VehicleFormScreenState();
}

class _VehicleFormScreenState extends State<VehicleFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _brandController = TextEditingController();
  final TextEditingController _colorController = TextEditingController();
  final TextEditingController _seatsController = TextEditingController();
  final TextEditingController _yearController = TextEditingController();
  final TextEditingController _priceController = TextEditingController();
  final TextEditingController _depositController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();
  final TextEditingController _imageUrlController = TextEditingController();
  final TextEditingController _locationController = TextEditingController();
  final TextEditingController _ownerNameController = TextEditingController();
  final TextEditingController _ownerPhoneController = TextEditingController();
  final TextEditingController _licensePlateController = TextEditingController();
  final TextEditingController _availableCountController =
      TextEditingController();

  String _selectedType = 'motorbike';
  String _selectedCategory = 'Xe số';
  String _selectedTransmission = 'Manual';
  String _selectedFuelType = 'Xăng';
  String _selectedCondition = 'Tốt';

  final List<String> _images = [];
  final List<String> _features = [];
  final List<String> _requirements = [];

  bool _isLoading = false;

  final Map<String, List<String>> _categoryMap = {
    'motorbike': ['Xe số', 'Xe tay ga', 'Xe côn tay', 'Xe phân khối lớn'],
    'car': ['Sedan', 'SUV', 'Mini', 'Bán tải'],
    'bicycle': ['Xe đạp thường', 'Xe đạp thể thao', 'Xe đạp điện'],
  };

  final List<String> _types = ['motorbike', 'car', 'bicycle'];
  final List<String> _transmissions = ['Manual', 'Automatic'];
  final List<String> _fuelTypes = ['Xăng', 'Điện', 'Hybrid'];
  final List<String> _conditions = ['Mới', 'Tốt', 'Khá', 'Trung bình'];

  @override
  void initState() {
    super.initState();
    if (widget.vehicle != null) {
      _nameController.text = widget.vehicle!.name;
      _brandController.text = widget.vehicle!.brand;
      _colorController.text = widget.vehicle!.color;
      _seatsController.text = widget.vehicle!.seats.toString();
      _yearController.text = widget.vehicle!.year.toString();
      _priceController.text = widget.vehicle!.pricePerDay.toString();
      _depositController.text = widget.vehicle!.deposit.toString();
      _descriptionController.text = widget.vehicle!.description;
      _imageUrlController.text = widget.vehicle!.imageUrl;
      _locationController.text = widget.vehicle!.location;
      _ownerNameController.text = widget.vehicle!.ownerName;
      _ownerPhoneController.text = widget.vehicle!.ownerPhone;
      _licensePlateController.text = widget.vehicle!.licensePlate ?? '';
      _availableCountController.text =
          widget.vehicle!.availableCount.toString();
      _selectedType = widget.vehicle!.type;
      _selectedCategory = widget.vehicle!.category;
      _selectedTransmission = widget.vehicle!.transmission ?? 'Manual';
      _selectedFuelType = widget.vehicle!.fuelType;
      _selectedCondition = widget.vehicle!.condition;
      _images.addAll(widget.vehicle!.images);
      _features.addAll(widget.vehicle!.features);
      _requirements.addAll(widget.vehicle!.requirements);
    } else {
      _availableCountController.text = '1';
      _yearController.text = DateTime.now().year.toString();
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _brandController.dispose();
    _colorController.dispose();
    _seatsController.dispose();
    _yearController.dispose();
    _priceController.dispose();
    _depositController.dispose();
    _descriptionController.dispose();
    _imageUrlController.dispose();
    _locationController.dispose();
    _ownerNameController.dispose();
    _ownerPhoneController.dispose();
    _licensePlateController.dispose();
    _availableCountController.dispose();
    super.dispose();
  }

  Future<void> _saveVehicle() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isLoading = true);

    final vehicleData = {
      'name': _nameController.text.trim(),
      'type': _selectedType,
      'category': _selectedCategory,
      'brand': _brandController.text.trim(),
      'color': _colorController.text.trim(),
      'seats': int.parse(_seatsController.text),
      'year': int.parse(_yearController.text),
      'pricePerDay': double.parse(_priceController.text),
      'deposit': double.parse(_depositController.text),
      'description': _descriptionController.text.trim(),
      'imageUrl': _imageUrlController.text.trim(),
      'images': _images,
      'location': _locationController.text.trim(),
      'ownerName': _ownerNameController.text.trim(),
      'ownerPhone': _ownerPhoneController.text.trim(),
      'licensePlate': _licensePlateController.text.trim(),
      'transmission': _selectedType != 'bicycle' ? _selectedTransmission : null,
      'fuelType': _selectedFuelType,
      'condition': _selectedCondition,
      'features': _features,
      'requirements': _requirements,
      'availableCount': int.parse(_availableCountController.text),
      'isAvailable': int.parse(_availableCountController.text) > 0,
      'rating': widget.vehicle?.rating ?? 0.0,
      'reviews': widget.vehicle?.reviews ?? 0,
      'reviewCount': widget.vehicle?.reviewCount ?? 0,
    };

    final vehicleProvider =
        Provider.of<VehicleProvider>(context, listen: false);
    bool success;

    if (widget.vehicle != null) {
      success =
          await vehicleProvider.updateVehicle(widget.vehicle!.id, vehicleData);
    } else {
      final newVehicle = VehicleModel(
        id: '',
        name: _nameController.text.trim(),
        type: _selectedType,
        category: _selectedCategory,
        description: _descriptionController.text.trim(),
        imageUrl: _imageUrlController.text.trim(),
        images: _images,
        pricePerDay: double.parse(_priceController.text),
        rating: 0.0,
        reviews: 0,
        reviewCount: 0,
        brand: _brandController.text.trim(),
        color: _colorController.text.trim(),
        seats: int.parse(_seatsController.text),
        transmission: _selectedType != 'bicycle' ? _selectedTransmission : null,
        fuelType: _selectedFuelType,
        year: int.parse(_yearController.text),
        features: _features,
        availableCount: int.parse(_availableCountController.text),
        isAvailable: int.parse(_availableCountController.text) > 0,
        licensePlate: _licensePlateController.text.trim().isEmpty
            ? null
            : _licensePlateController.text.trim(),
        deposit: double.parse(_depositController.text),
        condition: _selectedCondition,
        requirements: _requirements,
        location: _locationController.text.trim(),
        ownerName: _ownerNameController.text.trim(),
        ownerPhone: _ownerPhoneController.text.trim(),
      );
      success = await vehicleProvider.addVehicle(newVehicle.toVehicle() as VehicleModel);
    }

    setState(() => _isLoading = false);

    if (mounted) {
      if (success) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(widget.vehicle != null
                ? 'Cập nhật phương tiện thành công!'
                : 'Thêm phương tiện thành công!'),
            backgroundColor: Colors.green,
          ),
        );
        Navigator.pop(context);
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(vehicleProvider.error),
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

  String _getTypeLabel(String type) {
    switch (type) {
      case 'car':
        return 'Ô tô';
      case 'motorbike':
        return 'Xe máy';
      case 'bicycle':
        return 'Xe đạp';
      default:
        return type;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
            widget.vehicle != null ? 'Sửa phương tiện' : 'Thêm phương tiện'),
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            TextFormField(
              controller: _nameController,
              decoration: const InputDecoration(
                labelText: 'Tên phương tiện *',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.directions_car),
              ),
              validator: Validators.required,
            ),
            const SizedBox(height: 16),
            DropdownButtonFormField<String>(
              value: _selectedType,
              decoration: const InputDecoration(
                labelText: 'Loại phương tiện *',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.category),
              ),
              items: _types.map((type) {
                return DropdownMenuItem(
                    value: type, child: Text(_getTypeLabel(type)));
              }).toList(),
              onChanged: (value) {
                setState(() {
                  _selectedType = value!;
                  _selectedCategory = _categoryMap[value]!.first;
                });
              },
            ),
            const SizedBox(height: 16),
            DropdownButtonFormField<String>(
              value: _selectedCategory,
              decoration: const InputDecoration(
                labelText: 'Danh mục *',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.style),
              ),
              items: (_categoryMap[_selectedType] ?? []).map((category) {
                return DropdownMenuItem(value: category, child: Text(category));
              }).toList(),
              onChanged: (value) => setState(() => _selectedCategory = value!),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: TextFormField(
                    controller: _brandController,
                    decoration: const InputDecoration(
                      labelText: 'Hãng xe *',
                      border: OutlineInputBorder(),
                      prefixIcon: Icon(Icons.business),
                    ),
                    validator: Validators.required,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: TextFormField(
                    controller: _yearController,
                    decoration: const InputDecoration(
                      labelText: 'Năm sản xuất *',
                      border: OutlineInputBorder(),
                      prefixIcon: Icon(Icons.calendar_today),
                    ),
                    keyboardType: TextInputType.number,
                    validator: Validators.required,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: TextFormField(
                    controller: _colorController,
                    decoration: const InputDecoration(
                      labelText: 'Màu sắc *',
                      border: OutlineInputBorder(),
                      prefixIcon: Icon(Icons.palette),
                    ),
                    validator: Validators.required,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: TextFormField(
                    controller: _seatsController,
                    decoration: const InputDecoration(
                      labelText: 'Số chỗ *',
                      border: OutlineInputBorder(),
                      prefixIcon: Icon(Icons.event_seat),
                    ),
                    keyboardType: TextInputType.number,
                    validator: Validators.required,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            if (_selectedType != 'bicycle')
              DropdownButtonFormField<String>(
                value: _selectedTransmission,
                decoration: const InputDecoration(
                  labelText: 'Hộp số *',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.settings),
                ),
                items: _transmissions.map((trans) {
                  return DropdownMenuItem(
                    value: trans,
                    child: Text(trans == 'Manual' ? 'Số sàn' : 'Số tự động'),
                  );
                }).toList(),
                onChanged: (value) =>
                    setState(() => _selectedTransmission = value!),
              ),
            if (_selectedType != 'bicycle') const SizedBox(height: 16),
            DropdownButtonFormField<String>(
              value: _selectedFuelType,
              decoration: const InputDecoration(
                labelText: 'Nhiên liệu *',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.local_gas_station),
              ),
              items: _fuelTypes.map((fuel) {
                return DropdownMenuItem(value: fuel, child: Text(fuel));
              }).toList(),
              onChanged: (value) => setState(() => _selectedFuelType = value!),
            ),
            const SizedBox(height: 16),
            DropdownButtonFormField<String>(
              value: _selectedCondition,
              decoration: const InputDecoration(
                labelText: 'Tình trạng *',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.check_circle),
              ),
              items: _conditions.map((condition) {
                return DropdownMenuItem(
                    value: condition, child: Text(condition));
              }).toList(),
              onChanged: (value) => setState(() => _selectedCondition = value!),
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _licensePlateController,
              decoration: const InputDecoration(
                labelText: 'Biển số xe',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.assignment),
                helperText: 'Tùy chọn',
              ),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: TextFormField(
                    controller: _priceController,
                    decoration: const InputDecoration(
                      labelText: 'Giá/ngày (VND) *',
                      border: OutlineInputBorder(),
                      prefixIcon: Icon(Icons.attach_money),
                    ),
                    keyboardType: TextInputType.number,
                    validator: Validators.validatePrice,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: TextFormField(
                    controller: _depositController,
                    decoration: const InputDecoration(
                      labelText: 'Đặt cọc (VND) *',
                      border: OutlineInputBorder(),
                      prefixIcon: Icon(Icons.savings),
                    ),
                    keyboardType: TextInputType.number,
                    validator: Validators.validatePrice,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _availableCountController,
              decoration: const InputDecoration(
                labelText: 'Số lượng có sẵn *',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.inventory),
              ),
              keyboardType: TextInputType.number,
              validator: Validators.required,
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _locationController,
              decoration: const InputDecoration(
                labelText: 'Địa điểm *',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.location_on),
              ),
              validator: Validators.required,
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _ownerNameController,
              decoration: const InputDecoration(
                labelText: 'Tên chủ xe *',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.person),
              ),
              validator: Validators.required,
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _ownerPhoneController,
              decoration: const InputDecoration(
                labelText: 'Số điện thoại chủ xe *',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.phone),
              ),
              keyboardType: TextInputType.phone,
              validator: Validators.validatePhone,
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
              items: _images,
              onAdd: () =>
                  _addItem(_images, 'Thêm URL hình ảnh', 'https://...'),
              onRemove: (index) => _removeItem(_images, index),
            ),
            const SizedBox(height: 16),
            _buildListSection(
              title: 'Tính năng',
              items: _features,
              onAdd: () => _addItem(
                  _features, 'Thêm tính năng', 'Ví dụ: GPS, Bluetooth'),
              onRemove: (index) => _removeItem(_features, index),
            ),
            const SizedBox(height: 16),
            _buildListSection(
              title: 'Yêu cầu thuê',
              items: _requirements,
              onAdd: () => _addItem(
                  _requirements, 'Thêm yêu cầu', 'Ví dụ: CMND, Bằng lái'),
              onRemove: (index) => _removeItem(_requirements, index),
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
            const SizedBox(height: 32),
            ElevatedButton(
              onPressed: _isLoading ? null : _saveVehicle,
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.all(16),
              ),
              child: _isLoading
                  ? const SizedBox(
                      height: 20,
                      width: 20,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : Text(
                      widget.vehicle != null ? 'Cập nhật' : 'Thêm phương tiện'),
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
