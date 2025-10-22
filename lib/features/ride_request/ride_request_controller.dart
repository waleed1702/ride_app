import 'package:flutter/material.dart';
import '../../core/controllers/base_controller.dart';

class RideRequestController extends BaseController {
  String _pickupLocation = '';
  String _destination = '';
  bool _isRequesting = false;

  String get pickupLocation => _pickupLocation;
  String get destination => _destination;
  bool get isRequesting => _isRequesting;

  void setPickupLocation(String location) {
    _pickupLocation = location;
  }

  void setDestination(String location) {
    _destination = location;
  }

  void requestRide() async {
    if (_pickupLocation.isEmpty || _destination.isEmpty) {
      // Show error message
      return;
    }

    _isRequesting = true;

    // Simulate ride request
    await Future.delayed(const Duration(seconds: 2));

    _isRequesting = false;

    // Navigate back to home
    await goBack();
  }

  void cancelRequest() {
    _isRequesting = false;
    goBack();
  }

  @override
  Widget getScreen() {
    return const RideRequestScreen();
  }
}

class RideRequestScreen extends StatelessWidget {
  const RideRequestScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Request Ride'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            const SizedBox(height: 20),
            const Icon(
              Icons.location_on,
              size: 60,
              color: Colors.blue,
            ),
            const SizedBox(height: 20),
            TextField(
              decoration: const InputDecoration(
                labelText: 'Pickup Location',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.my_location),
              ),
              onChanged: (value) {
                // Handle pickup location change
              },
            ),
            const SizedBox(height: 16),
            TextField(
              decoration: const InputDecoration(
                labelText: 'Destination',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.location_on),
              ),
              onChanged: (value) {
                // Handle destination change
              },
            ),
            const SizedBox(height: 32),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: () {
                  // Handle ride request
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  foregroundColor: Colors.white,
                ),
                child: const Text(
                  'Request Ride',
                  style: TextStyle(fontSize: 18),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
