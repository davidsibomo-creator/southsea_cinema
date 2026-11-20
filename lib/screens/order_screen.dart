import 'package:flutter/material.dart';
import 'package:southsea_cinema/Models/Movies.dart';
import 'package:southsea_cinema/widgets/pimary_button.dart';

class OrderScreen extends StatefulWidget {
  final Movie movie;
  final int maxQuantity;

  const OrderScreen({
    super.key,
    required this.movie,
    this.maxQuantity = 10,
  });

  @override
  State<OrderScreen> createState() {
    return _OrderScreenState();
  }
}

class _OrderScreenState extends State<OrderScreen> {
  int _ticketQuantity = 0;

  void _increaseQuantity() {
    if (_ticketQuantity < widget.maxQuantity) {
      setState(() => _ticketQuantity++);
    }
  }

  void _decreaseQuantity() {
    if (_ticketQuantity > 0) {
      setState(() => _ticketQuantity--);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Order ${widget.movie.title}'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            OrderItemDisplay(
              _ticketQuantity,
              widget.movie.title,
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                PrimaryButton(
                  label: 'Add',
                  onPressed: _increaseQuantity,
                  
                ),
                const SizedBox(width: 16),
                PrimaryButton(
                  label: 'Remove',
                  onPressed: _decreaseQuantity,
                 
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class OrderItemDisplay extends StatelessWidget {
  final String itemType;
  final int quantity;

  const OrderItemDisplay(this.quantity, this.itemType, {super.key});

  @override
  Widget build(BuildContext context) {
    return Text('$quantity $itemType ticket(s): ${1 * quantity}');
  }
}