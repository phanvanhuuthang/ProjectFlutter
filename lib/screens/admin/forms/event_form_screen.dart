import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import '../../../models/event_model.dart';
import '../../../providers/event_provider.dart';
import '../../../utils/validators.dart';

class EventFormScreen extends StatefulWidget {
  final Event? event; // null for create, not null for edit

  const EventFormScreen({Key? key, this.event}) : super(key: key);

  @override
  State<EventFormScreen> createState() => _EventFormScreenState();
}

class _EventFormScreenState extends State<EventFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _imageUrlController = TextEditingController();
  final _locationController = TextEditingController();
  final _priceController = TextEditingController();
  final _ticketPriceController = TextEditingController();
  final _availableTicketsController = TextEditingController();
  final _tipsController = TextEditingController();
  final _ticketLinkController = TextEditingController();
  final _organizerController = TextEditingController();
  final _contactPhoneController = TextEditingController();
  final _timeController = TextEditingController();

  DateTime? _startDate;
  DateTime? _endDate;
  String _selectedCategory = 'Lễ hội';
  bool _isFree = false;
  final List<String> _imageUrls = [];
  final List<String> _highlights = [];
  bool _isLoading = false;

  final List<String> _categories = [
    'Lễ hội',
    'Văn hóa',
    'Âm nhạc',
    'Nghệ thuật',
    'Thể thao',
    'Ẩm thực',
    'Khác',
  ];

  @override
  void initState() {
    super.initState();
    if (widget.event != null) {
      _loadEventData();
    } else {
      // Default values for new event
      _startDate = DateTime.now();
      _endDate = DateTime.now().add(const Duration(days: 1));
      _organizerController.text = 'Ban tổ chức sự kiện Huế';
      _availableTicketsController.text = '100';
    }
  }

  void _loadEventData() {
    final event = widget.event!;
    _nameController.text = event.name;
    _descriptionController.text = event.description;
    _imageUrlController.text = event.imageUrl;
    _locationController.text = event.location;
    _priceController.text = event.avgPrice.toString();
    _ticketPriceController.text = event.ticketPrice.toString();
    _availableTicketsController.text = event.availableTickets.toString();
    _tipsController.text = event.tips;
    _ticketLinkController.text = event.ticketLink ?? '';
    _organizerController.text = event.organizer;
    _contactPhoneController.text = event.contactPhone;
    _timeController.text = event.time;
    _startDate = event.startDate;
    _endDate = event.endDate;
    _selectedCategory = event.category;
    _isFree = event.isFree;
    _imageUrls.addAll(event.imageUrls);
    _highlights.addAll(event.highlights);
  }

  @override
  void dispose() {
    _nameController.dispose();
    _descriptionController.dispose();
    _imageUrlController.dispose();
    _locationController.dispose();
    _priceController.dispose();
    _ticketPriceController.dispose();
    _availableTicketsController.dispose();
    _tipsController.dispose();
    _ticketLinkController.dispose();
    _organizerController.dispose();
    _contactPhoneController.dispose();
    _timeController.dispose();
    super.dispose();
  }

  Future<void> _selectDate(BuildContext context, bool isStartDate) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: isStartDate
          ? (_startDate ?? DateTime.now())
          : (_endDate ?? DateTime.now().add(const Duration(days: 1))),
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365)),
    );
    if (picked != null) {
      setState(() {
        if (isStartDate) {
          _startDate = picked;
          // Ensure end date is after start date
          if (_endDate != null && _endDate!.isBefore(_startDate!)) {
            _endDate = _startDate!.add(const Duration(days: 1));
          }
        } else {
          _endDate = picked;
        }
      });
    }
  }

  void _addImageUrl() {
    final url = _imageUrlController.text.trim();
    if (url.isNotEmpty && Validators.validateUrl(url) == null) {
      setState(() {
        if (_imageUrls.isEmpty) {
          // First image becomes the main image
          _imageUrls.add(url);
        } else {
          _imageUrls.add(url);
        }
        _imageUrlController.clear();
      });
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('URL không hợp lệ')),
      );
    }
  }

  void _removeImageUrl(int index) {
    setState(() {
      _imageUrls.removeAt(index);
    });
  }

  void _addHighlight() {
    showDialog(
      context: context,
      builder: (context) {
        final controller = TextEditingController();
        return AlertDialog(
          title: const Text('Thêm điểm nổi bật'),
          content: TextField(
            controller: controller,
            decoration: const InputDecoration(
              hintText: 'Nhập điểm nổi bật',
            ),
            maxLines: 2,
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Hủy'),
            ),
            TextButton(
              onPressed: () {
                if (controller.text.trim().isNotEmpty) {
                  setState(() {
                    _highlights.add(controller.text.trim());
                  });
                  Navigator.pop(context);
                }
              },
              child: const Text('Thêm'),
            ),
          ],
        );
      },
    );
  }

  void _removeHighlight(int index) {
    setState(() {
      _highlights.removeAt(index);
    });
  }

  Future<void> _saveEvent() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    if (_imageUrls.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Vui lòng thêm ít nhất 1 hình ảnh')),
      );
      return;
    }

    if (_startDate == null || _endDate == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Vui lòng chọn ngày bắt đầu và kết thúc')),
      );
      return;
    }

    setState(() => _isLoading = true);

    final ticketPrice =
        _isFree ? 0.0 : double.parse(_ticketPriceController.text);

    final eventData = {
      'name': _nameController.text.trim(),
      'category': _selectedCategory,
      'description': _descriptionController.text.trim(),
      'imageUrl': _imageUrls.first,
      'imageUrls': _imageUrls,
      'rating': widget.event?.rating ?? 0.0,
      'reviews': widget.event?.reviews ?? 0,
      'reviewCount': widget.event?.reviewCount ?? 0,
      'startDate': _startDate!.toIso8601String(),
      'endDate': _endDate!.toIso8601String(),
      'time': _timeController.text.trim(),
      'location': _locationController.text.trim(),
      'price': _isFree ? 'Miễn phí' : '${ticketPrice.toInt()} ₫',
      'avgPrice': ticketPrice,
      'ticketPrice': ticketPrice,
      'isFree': _isFree,
      'availableTickets': int.parse(_availableTicketsController.text),
      'highlights': _highlights,
      'gallery': _imageUrls,
      'schedule': widget.event?.schedule.map((s) => s.toMap()).toList() ?? [],
      'tips': _tipsController.text.trim(),
      'ticketLink': _ticketLinkController.text.trim().isEmpty
          ? null
          : _ticketLinkController.text.trim(),
      'organizer': _organizerController.text.trim(),
      'contactPhone': _contactPhoneController.text.trim(),
    };

    final eventProvider = Provider.of<EventProvider>(context, listen: false);
    bool success;

    if (widget.event == null) {
      // Create new event
      final newEvent = Event(
        id: '', // Will be generated by Firestore
        name: eventData['name'] as String,
        category: eventData['category'] as String,
        description: eventData['description'] as String,
        imageUrl: eventData['imageUrl'] as String,
        imageUrls: eventData['imageUrls'] as List<String>,
        rating: eventData['rating'] as double,
        reviews: eventData['reviews'] as int,
        reviewCount: eventData['reviewCount'] as int,
        startDate: DateTime.parse(eventData['startDate'] as String),
        endDate: DateTime.parse(eventData['endDate'] as String),
        time: eventData['time'] as String,
        location: eventData['location'] as String,
        price: eventData['price'] as String,
        avgPrice: eventData['avgPrice'] as double,
        ticketPrice: eventData['ticketPrice'] as double,
        isFree: eventData['isFree'] as bool,
        availableTickets: eventData['availableTickets'] as int,
        highlights: eventData['highlights'] as List<String>,
        gallery: eventData['gallery'] as List<String>,
        schedule: (eventData['schedule'] as List)
            .map((s) => Schedule.fromMap(s as Map<String, dynamic>))
            .toList(),
        tips: eventData['tips'] as String,
        ticketLink: eventData['ticketLink'] as String?,
        organizer: eventData['organizer'] as String,
        contactPhone: eventData['contactPhone'] as String,
      );
      success = await eventProvider.addEvent(newEvent);
    } else {
      // Update existing event
      success = await eventProvider.updateEvent(widget.event!.id, eventData);
    }

    setState(() => _isLoading = false);

    if (mounted) {
      if (success) {
        Navigator.pop(context);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(widget.event == null
                ? 'Tạo sự kiện thành công!'
                : 'Cập nhật sự kiện thành công!'),
            backgroundColor: Colors.green,
          ),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(eventProvider.error),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title:
            Text(widget.event == null ? 'Thêm sự kiện' : 'Chỉnh sửa sự kiện'),
        actions: [
          if (!_isLoading)
            TextButton(
              onPressed: _saveEvent,
              child: const Text(
                'LƯU',
                style:
                    TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
              ),
            ),
        ],
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : Form(
              key: _formKey,
              child: ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  // Name
                  TextFormField(
                    controller: _nameController,
                    decoration: const InputDecoration(
                      labelText: 'Tên sự kiện *',
                      border: OutlineInputBorder(),
                    ),
                    validator: (value) => Validators.validateRequired(value),
                  ),
                  const SizedBox(height: 16),

                  // Category
                  DropdownButtonFormField<String>(
                    value: _selectedCategory,
                    decoration: const InputDecoration(
                      labelText: 'Danh mục *',
                      border: OutlineInputBorder(),
                    ),
                    items: _categories.map((category) {
                      return DropdownMenuItem(
                        value: category,
                        child: Text(category),
                      );
                    }).toList(),
                    onChanged: (value) {
                      setState(() => _selectedCategory = value!);
                    },
                  ),
                  const SizedBox(height: 16),

                  // Description
                  TextFormField(
                    controller: _descriptionController,
                    decoration: const InputDecoration(
                      labelText: 'Mô tả *',
                      border: OutlineInputBorder(),
                      alignLabelWithHint: true,
                    ),
                    maxLines: 5,
                    validator: (value) => Validators.validateRequired(value),
                  ),
                  const SizedBox(height: 16),

                  // Location
                  TextFormField(
                    controller: _locationController,
                    decoration: const InputDecoration(
                      labelText: 'Địa điểm *',
                      border: OutlineInputBorder(),
                      prefixIcon: Icon(Icons.location_on),
                    ),
                    validator: (value) => Validators.validateRequired(value),
                  ),
                  const SizedBox(height: 16),

                  // Time
                  TextFormField(
                    controller: _timeController,
                    decoration: const InputDecoration(
                      labelText: 'Thời gian (VD: 9:00 - 17:00)',
                      border: OutlineInputBorder(),
                      prefixIcon: Icon(Icons.access_time),
                    ),
                  ),
                  const SizedBox(height: 16),

                  // Date range
                  Row(
                    children: [
                      Expanded(
                        child: InkWell(
                          onTap: () => _selectDate(context, true),
                          child: InputDecorator(
                            decoration: const InputDecoration(
                              labelText: 'Ngày bắt đầu *',
                              border: OutlineInputBorder(),
                              prefixIcon: Icon(Icons.calendar_today),
                            ),
                            child: Text(
                              _startDate != null
                                  ? DateFormat('dd/MM/yyyy').format(_startDate!)
                                  : 'Chọn ngày',
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: InkWell(
                          onTap: () => _selectDate(context, false),
                          child: InputDecorator(
                            decoration: const InputDecoration(
                              labelText: 'Ngày kết thúc *',
                              border: OutlineInputBorder(),
                              prefixIcon: Icon(Icons.calendar_today),
                            ),
                            child: Text(
                              _endDate != null
                                  ? DateFormat('dd/MM/yyyy').format(_endDate!)
                                  : 'Chọn ngày',
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),

                  // Free event switch
                  SwitchListTile(
                    title: const Text('Sự kiện miễn phí'),
                    value: _isFree,
                    onChanged: (value) {
                      setState(() => _isFree = value);
                    },
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                      side: BorderSide(color: Colors.grey[300]!),
                    ),
                  ),
                  const SizedBox(height: 16),

                  // Ticket price (if not free)
                  if (!_isFree) ...[
                    TextFormField(
                      controller: _ticketPriceController,
                      decoration: const InputDecoration(
                        labelText: 'Giá vé (VNĐ) *',
                        border: OutlineInputBorder(),
                        prefixIcon: Icon(Icons.sell),
                      ),
                      keyboardType: TextInputType.number,
                      validator: _isFree
                          ? null
                          : (value) => Validators.validatePrice(value),
                    ),
                    const SizedBox(height: 16),
                  ],

                  // Available tickets
                  TextFormField(
                    controller: _availableTicketsController,
                    decoration: const InputDecoration(
                      labelText: 'Số vé có sẵn *',
                      border: OutlineInputBorder(),
                      prefixIcon: Icon(Icons.confirmation_number),
                    ),
                    keyboardType: TextInputType.number,
                    validator: (value) =>
                        Validators.validatePositiveInteger(value, 'Số vé'),
                  ),
                  const SizedBox(height: 16),

                  // Ticket link
                  TextFormField(
                    controller: _ticketLinkController,
                    decoration: const InputDecoration(
                      labelText: 'Link đặt vé (nếu có)',
                      border: OutlineInputBorder(),
                      prefixIcon: Icon(Icons.link),
                    ),
                    validator: (value) => value == null || value.isEmpty
                        ? null
                        : Validators.validateUrl(value),
                  ),
                  const SizedBox(height: 16),

                  // Organizer
                  TextFormField(
                    controller: _organizerController,
                    decoration: const InputDecoration(
                      labelText: 'Ban tổ chức *',
                      border: OutlineInputBorder(),
                      prefixIcon: Icon(Icons.business),
                    ),
                    validator: (value) => Validators.validateRequired(value),
                  ),
                  const SizedBox(height: 16),

                  // Contact phone
                  TextFormField(
                    controller: _contactPhoneController,
                    decoration: const InputDecoration(
                      labelText: 'Số điện thoại liên hệ *',
                      border: OutlineInputBorder(),
                      prefixIcon: Icon(Icons.phone),
                    ),
                    keyboardType: TextInputType.phone,
                    validator: Validators.validatePhone,
                  ),
                  const SizedBox(height: 16),

                  // Tips
                  TextFormField(
                    controller: _tipsController,
                    decoration: const InputDecoration(
                      labelText: 'Lưu ý/Tips',
                      border: OutlineInputBorder(),
                      alignLabelWithHint: true,
                    ),
                    maxLines: 3,
                  ),
                  const SizedBox(height: 24),

                  // Images section
                  const Text(
                    'Hình ảnh *',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: _imageUrlController,
                          decoration: const InputDecoration(
                            hintText: 'Nhập URL hình ảnh',
                            border: OutlineInputBorder(),
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      ElevatedButton(
                        onPressed: _addImageUrl,
                        child: const Text('Thêm'),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  if (_imageUrls.isNotEmpty)
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: _imageUrls.asMap().entries.map((entry) {
                        return Stack(
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.circular(8),
                              child: Image.network(
                                entry.value,
                                width: 100,
                                height: 100,
                                fit: BoxFit.cover,
                                errorBuilder: (context, error, stackTrace) =>
                                    Container(
                                  width: 100,
                                  height: 100,
                                  color: Colors.grey[300],
                                  child: const Icon(Icons.error),
                                ),
                              ),
                            ),
                            Positioned(
                              right: 0,
                              top: 0,
                              child: IconButton(
                                icon: const Icon(Icons.close,
                                    color: Colors.red, size: 20),
                                onPressed: () => _removeImageUrl(entry.key),
                                style: IconButton.styleFrom(
                                  backgroundColor: Colors.white,
                                  padding: EdgeInsets.zero,
                                ),
                              ),
                            ),
                            if (entry.key == 0)
                              Positioned(
                                left: 0,
                                bottom: 0,
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 6,
                                    vertical: 2,
                                  ),
                                  color: Colors.black54,
                                  child: const Text(
                                    'Chính',
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 10,
                                    ),
                                  ),
                                ),
                              ),
                          ],
                        );
                      }).toList(),
                    ),
                  const SizedBox(height: 24),

                  // Highlights section
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Điểm nổi bật',
                        style: TextStyle(
                            fontSize: 16, fontWeight: FontWeight.bold),
                      ),
                      ElevatedButton.icon(
                        onPressed: _addHighlight,
                        icon: const Icon(Icons.add, size: 20),
                        label: const Text('Thêm'),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  if (_highlights.isNotEmpty)
                    ..._highlights.asMap().entries.map((entry) {
                      return Card(
                        child: ListTile(
                          leading: const Icon(Icons.star_outline),
                          title: Text(entry.value),
                          trailing: IconButton(
                            icon: const Icon(Icons.delete, color: Colors.red),
                            onPressed: () => _removeHighlight(entry.key),
                          ),
                        ),
                      );
                    }).toList(),
                  const SizedBox(height: 32),

                  // Save button
                  ElevatedButton(
                    onPressed: _saveEvent,
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: Text(
                      widget.event == null ? 'TẠO SỰ KIỆN' : 'CẬP NHẬT',
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ),
    );
  }
}
