import 'package:flutter/material.dart';
import '../models/chat_response.dart';
import 'product_card.dart';
import 'suggested_product_card.dart';

/// Widget to display order summary with products and submit button
class OrderSummaryWidget extends StatefulWidget {
  final ChatResponse chatResponse;
  final Function(List<dynamic>) onSubmitOrder;

  const OrderSummaryWidget({
    Key? key,
    required this.chatResponse,
    required this.onSubmitOrder,
  }) : super(key: key);

  @override
  State<OrderSummaryWidget> createState() => _OrderSummaryWidgetState();
}

class _OrderSummaryWidgetState extends State<OrderSummaryWidget> {
  late List<RequestedProduct> _requestedProducts;
  late List<SuggestedProduct> _suggestedProducts;

  @override
  void initState() {
    super.initState();
    _requestedProducts = List.from(widget.chatResponse.requestedProducts ?? []);
    _suggestedProducts = List.from(widget.chatResponse.suggestedProducts ?? []);
  }

  void _onRequestedProductQuantityChanged(RequestedProduct updatedProduct) {
    setState(() {
      final index = _requestedProducts.indexWhere((p) => p.name == updatedProduct.name);
      if (index != -1) {
        _requestedProducts[index] = updatedProduct;
      }
    });
  }

  void _onSuggestedProductQuantityChanged(SuggestedProduct updatedProduct) {
    setState(() {
      final index = _suggestedProducts.indexWhere((p) => p.id == updatedProduct.id);
      if (index != -1) {
        _suggestedProducts[index] = updatedProduct;
      }
    });
  }

  void _onRequestedProductRemoved(RequestedProduct product) {
    setState(() {
      _requestedProducts.removeWhere((p) => p.name == product.name);
    });
  }

  void _onSuggestedProductRemoved(SuggestedProduct product) {
    setState(() {
      _suggestedProducts.removeWhere((p) => p.id == product.id);
    });
  }

  void _submitOrder() {
    // Combine both lists for submission
    final allProducts = <dynamic>[..._requestedProducts, ..._suggestedProducts];
    widget.onSubmitOrder(allProducts);
  }

  int get _totalItems => _requestedProducts.length + _suggestedProducts.length;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 8),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey[200]!),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Bot message
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.grey[300],
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              widget.chatResponse.message,
              style: const TextStyle(
                fontSize: 15,
                color: Colors.black87,
              ),
            ),
          ),
          
          if (_requestedProducts.isNotEmpty || _suggestedProducts.isNotEmpty) ...[
            const SizedBox(height: 16),
            
            // Requested Products
            ..._requestedProducts.map((product) => ProductCard(
              product: product,
              onQuantityChanged: _onRequestedProductQuantityChanged,
              onRemove: _onRequestedProductRemoved,
            )),
            
            // Suggested Products
            ..._suggestedProducts.map((product) => SuggestedProductCard(
              product: product,
              onQuantityChanged: _onSuggestedProductQuantityChanged,
              onRemove: _onSuggestedProductRemoved,
            )),
            
            if (_totalItems > 0) ...[
              const SizedBox(height: 16),
              
              // Submit button
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _submitOrder,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    elevation: 2,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.shopping_cart, size: 20),
                      const SizedBox(width: 8),
                      Text(
                        'Order $_totalItems ${_totalItems == 1 ? "Item" : "Items"}',
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ],
        ],
      ),
    );
  }
}
