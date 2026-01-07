import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../models/hotel_model.dart';
import '../../../providers/hotel_provider.dart';
import '../../../utils/validators.dart';

class HotelFormScreen extends StatefulWidget {
  final Hotel? hotel;

  const HotelFormScreen({Key? key, this.hotel}) : super(key: key);

  @override
  State<HotelFormScreen> createState() => _HotelFormScreenState();
}

class _HotelFormScreenState extends State<HotelFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _locationController = TextEditingController();
  final TextEditingController _addressController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _priceController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();
  final TextEditingController _imageUrlController = TextEditingController();
  final TextEditingController _latitudeController = TextEditingController();
  final TextEditingController _longitudeController = TextEditingController();

  final List<String> _imageUrls = [];
  final List<String> _amenities = [];
  final List<String> _nearbyAttractions = [];
  final List<String> _nearbyFoods = [];

  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    if (widget.hotel != null) {
      _nameController.text = widget.hotel!.name;
      _locationController.text = widget.hotel!.location;
      _addressController.text = widget.hotel!.address;
      _phoneController.text = widget.hotel!.phone;
      _priceController.text = widget.hotel!.pricePerNight.toString();
      _descriptionController.text = widget.hotel!.description;
      _imageUrlController.text = widget.hotel!.imageUrl;
      _latitudeController.text = widget.hotel!.latitude.toString();
      _longitudeController.text = widget.hotel!.longitude.toString();
      _imageUrls.addAll(widget.hotel!.imageUrls);
      _amenities.addAll(widget.hotel!.amenities);
      _nearbyAttractions.addAll(widget.hotel!.nearbyAttractions);
      _nearbyFoods.addAll(widget.hotel!.nearbyFoods);
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _locationController.dispose();
    _addressController.dispose();
    _phoneController.dispose();
    _priceController.dispose();
    _descriptionController.dispose();
    _imageUrlController.dispose();
    _latitudeController.dispose();
    _longitudeController.dispose();
    super.dispose();
  }

  Future<void> _saveHotel() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isLoading = true);

    final hotelData = {
      'name': _nameController.text.trim(),
      'location': _locationController.text.trim(),
      'address': _addressController.text.trim(),
      'phone': _phoneController.text.trim(),
      'price': double.parse(_priceController.text),
      'pricePerNight': double.parse(_priceController.text),
      'description': _descriptionController.text.trim(),
      'imageUrl': _imageUrlController.text.trim(),
      'imageUrls': _imageUrls,
      'amenities': _amenities,
      'latitude': double.parse(_latitudeController.text),
      'longitude': double.parse(_longitudeController.text),
      'nearbyAttractions': _nearbyAttractions,
      'nearbyFoods': _nearbyFoods,
      'rating': widget.hotel?.rating ?? 0.0,
      'reviews': widget.hotel?.reviews ?? 0,
      'rooms': widget.hotel?.rooms ?? [],
      'isFavorite': false,
    };

    final hotelProvider = Provider.of<HotelProvider>(context, listen: false);
    bool success;

    if (widget.hotel != null) {
      success = await hotelProvider.updateHotel(widget.hotel!.id, hotelData);
    } else {
      final newHotel = Hotel(
        id: '',
        name: _nameController.text.trim(),
        location: _locationController.text.trim(),
        address: _addressController.text.trim(),
        phone: _phoneController.text.trim(),
        rating: 0.0,
        reviews: 0,
        price: double.parse(_priceController.text),
        pricePerNight: double.parse(_priceController.text),
        imageUrl: _imageUrlController.text.trim(),
        imageUrls: _imageUrls,
        amenities: _amenities,
        description: _descriptionController.text.trim(),
        latitude: double.parse(_latitudeController.text),
        longitude: double.parse(_longitudeController.text),
        rooms: [],
        nearbyAttractions: _nearbyAttractions,
        nearbyFoods: _nearbyFoods,
        isFavorite: false,
      );
      success = await hotelProvider.addHotel(newHotel);
    }

    setState(() => _isLoading = false);

    if (mounted) {
      if (success) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(widget.hotel != null
                ? 'Cập nhật khách sạn thành công!'
                : 'Thêm khách sạn thành công!'),
            backgroundColor: Colors.green,
          ),
        );
        Navigator.pop(context);
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(hotelProvider.error),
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
        title: Text(widget.hotel != null ? 'Sửa khách sạn' : 'Thêm khách sạn'),
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            TextFormField(
              controller: _nameController,
              decoration: const InputDecoration(
                labelText: 'Tên khách sạn *',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.hotel),
              ),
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
              controller: _addressController,
              decoration: const InputDecoration(
                labelText: 'Địa chỉ chi tiết *',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.place),
              ),
              maxLines: 2,
              validator: Validators.required,
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _phoneController,
              decoration: const InputDecoration(
                labelText: 'Số điện thoại *',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.phone),
              ),
              keyboardType: TextInputType.phone,
              validator: Validators.validatePhone,
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _priceController,
              decoration: const InputDecoration(
                labelText: 'Giá/đêm (VND) *',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.attach_money),
              ),
              keyboardType: TextInputType.number,
              validator: Validators.validatePrice,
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
              title: 'Tiện nghi',
              items: _amenities,
              onAdd: () => _addItem(
                  _amenities, 'Thêm tiện nghi', 'Ví dụ: Wifi miễn phí'),
              onRemove: (index) => _removeItem(_amenities, index),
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
            _buildListSection(
              title: 'Địa điểm gần đây',
              items: _nearbyAttractions,
              onAdd: () =>
                  _addItem(_nearbyAttractions, 'Thêm địa điểm', 'Tên địa điểm'),
              onRemove: (index) => _removeItem(_nearbyAttractions, index),
            ),
            const SizedBox(height: 16),
            _buildListSection(
              title: 'Ẩm thực gần đây',
              items: _nearbyFoods,
              onAdd: () => _addItem(_nearbyFoods, 'Thêm món ăn', 'Tên món ăn'),
              onRemove: (index) => _removeItem(_nearbyFoods, index),
            ),
            const SizedBox(height: 32),
            ElevatedButton(
              onPressed: _isLoading ? null : _saveHotel,
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.all(16),
              ),
              child: _isLoading
                  ? const SizedBox(
                      height: 20,
                      width: 20,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : Text(widget.hotel != null ? 'Cập nhật' : 'Thêm khách sạn'),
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
