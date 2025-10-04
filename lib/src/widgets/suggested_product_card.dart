import 'package:flutter/material.dart';
import '../models/chat_response.dart';

/// Widget to display suggested product with price and availability
class SuggestedProductCard extends StatefulWidget {
  final SuggestedProduct product;
  final Function(SuggestedProduct) onQuantityChanged;
  final Function(SuggestedProduct)? onRemove;

  const SuggestedProductCard({
    Key? key,
    required this.product,
    required this.onQuantityChanged,
    this.onRemove,
  }) : super(key: key);

  @override
  State<SuggestedProductCard> createState() => _SuggestedProductCardState();
}

class _SuggestedProductCardState extends State<SuggestedProductCard> {
  late int _quantity;

  @override
  void initState() {
    super.initState();
    _quantity = widget.product.quantity;
  }

  void _incrementQuantity() {
    setState(() {
      _quantity++;
      final updatedProduct = widget.product.copyWith(quantity: _quantity);
      widget.onQuantityChanged(updatedProduct);
    });
  }

  void _decrementQuantity() {
    if (_quantity > 1) {
      setState(() {
        _quantity--;
        final updatedProduct = widget.product.copyWith(quantity: _quantity);
        widget.onQuantityChanged(updatedProduct);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 4),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: widget.product.available ? Colors.green[300]! : Colors.grey[300]!,
          width: 2,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            children: [
              // Remove button
              if (widget.onRemove != null)
                IconButton(
                  icon: Icon(Icons.close, size: 20, color: Colors.red[400]),
                  onPressed: () => widget.onRemove!(widget.product),
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(
                    minWidth: 32,
                    minHeight: 32,
                  ),
                  tooltip: 'Remove item',
                ),
              // Product icon
              Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  color: widget.product.available ? Colors.green[50] : Colors.grey[200],
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(
                  Icons.shopping_bag_outlined,
                  color: widget.product.available ? Colors.green[700] : Colors.grey[600],
                  size: 28,
                ),
              ),
              const SizedBox(width: 12),
              
              // Product details
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.product.name,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        Text(
                          'PHP ${widget.product.price.toStringAsFixed(2)}',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: Colors.blue[700],
                          ),
                        ),
                        const SizedBox(width: 8),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                          decoration: BoxDecoration(
                            color: widget.product.available ? Colors.green[100] : Colors.red[100],
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: Text(
                            widget.product.available ? 'Available' : 'Out of Stock',
                            style: TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.w600,
                              color: widget.product.available ? Colors.green[800] : Colors.red[800],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              
              // Quantity selector
              if (widget.product.available)
                Container(
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.grey[300]!),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    children: [
                      IconButton(
                        icon: const Icon(Icons.remove, size: 18),
                        onPressed: _decrementQuantity,
                        padding: const EdgeInsets.all(4),
                        constraints: const BoxConstraints(
                          minWidth: 32,
                          minHeight: 32,
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12),
                        child: Text(
                          '$_quantity',
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      IconButton(
                        icon: const Icon(Icons.add, size: 18),
                        onPressed: _incrementQuantity,
                        padding: const EdgeInsets.all(4),
                        constraints: const BoxConstraints(
                          minWidth: 32,
                          minHeight: 32,
                        ),
                      ),
                    ],
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}
