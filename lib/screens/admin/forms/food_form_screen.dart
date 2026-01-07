import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../models/food_model.dart';
import '../../../providers/food_provider.dart';
import '../../../utils/validators.dart';

class FoodFormScreen extends StatefulWidget {
  final Food? food;

  const FoodFormScreen({Key? key, this.food}) : super(key: key);

  @override
  State<FoodFormScreen> createState() => _FoodFormScreenState();
}

class _FoodFormScreenState extends State<FoodFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();
  final TextEditingController _priceRangeController = TextEditingController();
  final TextEditingController _avgPriceController = TextEditingController();
  final TextEditingController _imageUrlController = TextEditingController();
  final TextEditingController _tipsController = TextEditingController();
  final TextEditingController _bestTimeController = TextEditingController();

  String _selectedCategory = 'Món chính';
  String _selectedType = 'food';
  int _spicyLevel = 0;
  final List<String> _imageUrls = [];
  final List<String> _taste = [];
  final List<String> _ingredients = [];
  final List<Map<String, String>> _bestPlaces = [];

  bool _isLoading = false;

  final List<String> _categories = [
    'Món chính',
    'Món ăn vặt',
    'Món tráng miệng',
    'Đồ uống',
    'Món chay',
    'Đặc sản'
  ];

  final List<String> _types = ['food', 'drink'];

  @override
  void initState() {
    super.initState();
    if (widget.food != null) {
      _nameController.text = widget.food!.name;
      _descriptionController.text = widget.food!.description;
      _priceRangeController.text = widget.food!.priceRange;
      _avgPriceController.text = widget.food!.avgPrice.toString();
      _imageUrlController.text = widget.food!.imageUrl;
      _tipsController.text = widget.food!.tips;
      _bestTimeController.text = widget.food!.bestTime;
      _selectedCategory = widget.food!.category;
      _selectedType = widget.food!.type;
      _spicyLevel = widget.food!.spicyLevel;
      _imageUrls.addAll(widget.food!.imageUrls);
      _taste.addAll(widget.food!.taste);
      _ingredients.addAll(widget.food!.ingredients);
      _bestPlaces.addAll(widget.food!.bestPlaces.map((p) => {
            'name': p.name,
            'address': p.address,
            'phone': p.phone,
          }));
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _descriptionController.dispose();
    _priceRangeController.dispose();
    _avgPriceController.dispose();
    _imageUrlController.dispose();
    _tipsController.dispose();
    _bestTimeController.dispose();
    super.dispose();
  }

  Future<void> _saveFood() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isLoading = true);

    final foodData = {
      'name': _nameController.text.trim(),
      'category': _selectedCategory,
      'type': _selectedType,
      'description': _descriptionController.text.trim(),
      'priceRange': _priceRangeController.text.trim(),
      'avgPrice': double.parse(_avgPriceController.text),
      'imageUrl': _imageUrlController.text.trim(),
      'imageUrls': _imageUrls,
      'spicyLevel': _spicyLevel,
      'taste': _taste,
      'ingredients': _ingredients,
      'bestPlaces': _bestPlaces,
      'tips': _tipsController.text.trim(),
      'bestTime': _bestTimeController.text.trim(),
      'rating': widget.food?.rating ?? 0.0,
      'reviews': widget.food?.reviews ?? 0,
    };

    final foodProvider = Provider.of<FoodProvider>(context, listen: false);
    bool success;

    if (widget.food != null) {
      success = await foodProvider.updateFood(widget.food!.id, foodData);
    } else {
      final newFood = Food(
        id: '',
        name: _nameController.text.trim(),
        category: _selectedCategory,
        type: _selectedType,
        description: _descriptionController.text.trim(),
        imageUrl: _imageUrlController.text.trim(),
        imageUrls: _imageUrls,
        rating: 0.0,
        reviews: 0,
        priceRange: _priceRangeController.text.trim(),
        avgPrice: double.parse(_avgPriceController.text),
        spicyLevel: _spicyLevel,
        taste: _taste,
        ingredients: _ingredients,
        bestPlaces: _bestPlaces
            .map((p) => BestPlace(
                  name: p['name'] ?? '',
                  address: p['address'] ?? '',
                  rating: (p['rating'] as num?)?.toDouble() ?? 0.0,
                  phone: p['phone'] ?? '',
                ))
            .toList(),
        tips: _tipsController.text.trim(),
        bestTime: _bestTimeController.text.trim(),
      );
      success = await foodProvider.addFood(newFood);
    }

    setState(() => _isLoading = false);

    if (mounted) {
      if (success) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(widget.food != null
                ? 'Cập nhật món ăn thành công!'
                : 'Thêm món ăn thành công!'),
            backgroundColor: Colors.green,
          ),
        );
        Navigator.pop(context);
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(foodProvider.error),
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

  void _addBestPlace() async {
    final nameController = TextEditingController();
    final addressController = TextEditingController();
    final phoneController = TextEditingController();

    final result = await showDialog<Map<String, String>>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Thêm địa điểm bán'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: nameController,
              decoration: const InputDecoration(
                  labelText: 'Tên quán', hintText: 'Ví dụ: Quán Ngon'),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: addressController,
              decoration: const InputDecoration(
                  labelText: 'Địa chỉ', hintText: 'Số nhà, đường'),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: phoneController,
              decoration: const InputDecoration(
                  labelText: 'Số điện thoại', hintText: '0123456789'),
              keyboardType: TextInputType.phone,
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Hủy'),
          ),
          TextButton(
            onPressed: () {
              if (nameController.text.isNotEmpty) {
                Navigator.pop(context, {
                  'name': nameController.text.trim(),
                  'address': addressController.text.trim(),
                  'phone': phoneController.text.trim(),
                });
              }
            },
            child: const Text('Thêm'),
          ),
        ],
      ),
    );

    if (result != null) {
      setState(() => _bestPlaces.add(result));
    }
  }

  void _removeItem(List<dynamic> list, int index) {
    setState(() => list.removeAt(index));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.food != null ? 'Sửa món ăn' : 'Thêm món ăn'),
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            TextFormField(
              controller: _nameController,
              decoration: const InputDecoration(
                labelText: 'Tên món ăn *',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.restaurant),
              ),
              validator: Validators.required,
            ),
            const SizedBox(height: 16),
            DropdownButtonFormField<String>(
              value: _selectedType,
              decoration: const InputDecoration(
                labelText: 'Loại *',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.category),
              ),
              items: _types.map((type) {
                return DropdownMenuItem(
                  value: type,
                  child: Text(type == 'food' ? 'Món ăn' : 'Đồ uống'),
                );
              }).toList(),
              onChanged: (value) => setState(() => _selectedType = value!),
            ),
            const SizedBox(height: 16),
            DropdownButtonFormField<String>(
              value: _selectedCategory,
              decoration: const InputDecoration(
                labelText: 'Danh mục *',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.food_bank),
              ),
              items: _categories.map((category) {
                return DropdownMenuItem(value: category, child: Text(category));
              }).toList(),
              onChanged: (value) => setState(() => _selectedCategory = value!),
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _priceRangeController,
              decoration: const InputDecoration(
                labelText: 'Khoảng giá *',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.attach_money),
                helperText: 'Ví dụ: 20.000 - 50.000 VND',
              ),
              validator: Validators.required,
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _avgPriceController,
              decoration: const InputDecoration(
                labelText: 'Giá trung bình (VND) *',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.attach_money),
              ),
              keyboardType: TextInputType.number,
              validator: Validators.validatePrice,
            ),
            const SizedBox(height: 16),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Độ cay',
                    style:
                        TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
                const SizedBox(height: 8),
                Row(
                  children: List.generate(4, (index) {
                    return Expanded(
                      child: RadioListTile<int>(
                        title: Text(
                          index == 0
                              ? 'Không cay'
                              : List.generate(index, (_) => '🌶️').join(),
                          style: const TextStyle(fontSize: 12),
                        ),
                        value: index,
                        groupValue: _spicyLevel,
                        onChanged: (value) =>
                            setState(() => _spicyLevel = value!),
                        contentPadding: EdgeInsets.zero,
                        visualDensity: VisualDensity.compact,
                      ),
                    );
                  }),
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
              title: 'Vị (Taste)',
              items: _taste,
              onAdd: () =>
                  _addItem(_taste, 'Thêm vị', 'Ví dụ: Cay, Ngọt, Béo...'),
              onRemove: (index) => _removeItem(_taste, index),
            ),
            const SizedBox(height: 16),
            _buildListSection(
              title: 'Nguyên liệu',
              items: _ingredients,
              onAdd: () =>
                  _addItem(_ingredients, 'Thêm nguyên liệu', 'Tên nguyên liệu'),
              onRemove: (index) => _removeItem(_ingredients, index),
            ),
            const SizedBox(height: 16),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Text(
                      'Địa điểm bán',
                      style:
                          TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                    ),
                    const Spacer(),
                    TextButton.icon(
                      onPressed: _addBestPlace,
                      icon: const Icon(Icons.add, size: 18),
                      label: const Text('Thêm'),
                    ),
                  ],
                ),
                if (_bestPlaces.isEmpty)
                  const Padding(
                    padding: EdgeInsets.all(8.0),
                    child: Text('Chưa có địa điểm nào',
                        style: TextStyle(color: Colors.grey)),
                  )
                else
                  ..._bestPlaces.asMap().entries.map((entry) {
                    final index = entry.key;
                    final place = entry.value;
                    return Card(
                      margin: const EdgeInsets.only(bottom: 8),
                      child: ListTile(
                        title: Text(place['name'] ?? ''),
                        subtitle:
                            Text('${place['address']}\n${place['phone']}'),
                        isThreeLine: true,
                        trailing: IconButton(
                          icon: const Icon(Icons.delete, color: Colors.red),
                          onPressed: () => _removeItem(_bestPlaces, index),
                        ),
                      ),
                    );
                  }).toList(),
              ],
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
            const SizedBox(height: 16),
            TextFormField(
              controller: _bestTimeController,
              decoration: const InputDecoration(
                labelText: 'Thời gian tốt nhất',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.access_time),
                helperText: 'Ví dụ: Buổi sáng, Buổi tối',
              ),
            ),
            const SizedBox(height: 32),
            ElevatedButton(
              onPressed: _isLoading ? null : _saveFood,
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.all(16),
              ),
              child: _isLoading
                  ? const SizedBox(
                      height: 20,
                      width: 20,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : Text(widget.food != null ? 'Cập nhật' : 'Thêm món ăn'),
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
