import 'package:flutter/material.dart';

/// A self-contained example screen that mimics YouTube's "Watch on TV" UI.
/// Save this file as `lib/watch_on_tv.dart` and run it as the app's `home`.


class WatchOnTvDemo extends StatefulWidget {
  const WatchOnTvDemo({Key? key}) : super(key: key);

  @override
  State<WatchOnTvDemo> createState() => _WatchOnTvDemoState();
}

class _WatchOnTvDemoState extends State<WatchOnTvDemo> with SingleTickerProviderStateMixin {
  final List<Device> devices = [
    Device(name: 'Living Room TV', type: 'Chromecast', connected: false),
    Device(name: 'Bedroom TV', type: 'Smart TV', connected: false),
    Device(name: 'Office Monitor', type: 'DLNA', connected: false),
  ];

  int? selectedIndex;
  bool isCasting = false;

  late final AnimationController _pulseController;

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _pulseController.dispose();
    super.dispose();
  }

  void _connectToDevice(int index) {
    setState(() {
      for (var d in devices) {
        d.connected = false;
      }
      devices[index].connected = true;
      selectedIndex = index;
      isCasting = true;
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Connected to ${devices[index].name}')),
    );
  }

  void _stopCasting() {
    setState(() {
      for (var d in devices) d.connected = false;
      isCasting = false;
      selectedIndex = null;
    });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Stopped casting')),
    );
  }

  Widget _buildHeader() => AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        iconTheme: const IconThemeData(color: Colors.black87),
        title: const Text('Watch on TV', style: TextStyle(color: Colors.black87)),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.help_outline),
            onPressed: () {
              showDialog(
                  context: context,
                  builder: (_) => AlertDialog(
                        title: const Text('About'),
                        content: const Text('This is a UI demo similar to NebulaStream\'s "Watch on TV" screen.'),
                        actions: [
                          TextButton(onPressed: () => Navigator.pop(context), child: const Text('OK'))
                        ],
                      ));
            },
          )
        ],
      );

  Widget _buildDeviceCard(Device device, int index) {
    final bool selected = selectedIndex == index;
    return GestureDetector(
      onTap: () => _connectToDevice(index),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: selected ? Colors.blue.shade50 : Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(color: Colors.black12, blurRadius: 8, offset: const Offset(0, 4)),
          ],
          border: Border.all(color: selected ? Colors.blue : Colors.transparent, width: 1.2),
        ),
        child: Row(
          children: [
            Stack(
              alignment: Alignment.center,
              children: [
                ScaleTransition(
                  scale: Tween(begin: 0.95, end: 1.05).animate(CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut)),
                  child: Icon(
                    Icons.tv,
                    size: 48,
                    color: device.connected ? Colors.blue : Colors.grey.shade700,
                  ),
                ),
                if (device.connected)
                  const Positioned(
                    right: -2,
                    bottom: -2,
                    child: CircleAvatar(
                      radius: 9,
                      backgroundColor: Colors.blue,
                      child: Icon(Icons.cast_connected, size: 12, color: Colors.white),
                    ),
                  ),
              ],
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(device.name, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
                  const SizedBox(height: 6),
                  Text(device.type, style: TextStyle(color: Colors.grey.shade600)),
                ],
              ),
            ),
            ElevatedButton(
              onPressed: device.connected ? _stopCasting : () => _connectToDevice(index),
              style: ElevatedButton.styleFrom(
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
              ),
              child: Text(device.connected ? 'Stop' : 'Connect'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAvailableDevicesList() {
    return Expanded(
      child: ListView.builder(
        itemCount: devices.length,
        itemBuilder: (context, i) => _buildDeviceCard(devices[i], i),
      ),
    );
  }

  Widget _buildNowCastingPanel() {
    if (!isCasting || selectedIndex == null) return const SizedBox.shrink();
    final device = devices[selectedIndex!];
    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          const Icon(Icons.cast, size: 28),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Casting to ${device.name}', style: const TextStyle(fontWeight: FontWeight.w600)),
                const SizedBox(height: 4),
                Text('Connected • ${device.type}', style: TextStyle(color: Colors.grey.shade700, fontSize: 12)),
              ],
            ),
          ),
          IconButton(
            onPressed: _stopCasting,
            icon: const Icon(Icons.stop_circle_outlined),
          )
        ],
      ),
    );
  }

  Widget _buildRemoteControls() {
    if (!isCasting) return const SizedBox.shrink();
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 8, offset: const Offset(0, 4))],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Remote control', style: TextStyle(fontWeight: FontWeight.w600)),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _remoteButton(Icons.volume_up, 'Vol+'),
              _remoteButton(Icons.volume_down, 'Vol-'),
              _remoteButton(Icons.skip_previous, 'Prev'),
              _remoteButton(Icons.skip_next, 'Next'),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _remoteButton(Icons.fast_rewind, 'Rew'),
              _remoteButton(Icons.play_arrow, 'Play'),
              _remoteButton(Icons.pause, 'Pause'),
              _remoteButton(Icons.fast_forward, 'Fwd'),
            ],
          ),
        ],
      ),
    );
  }

  Widget _remoteButton(IconData icon, String label) {
    return Column(
      children: [
        InkWell(
          borderRadius: BorderRadius.circular(8),
          onTap: () => ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('$label pressed'))),
          child: Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(borderRadius: BorderRadius.circular(8), border: Border.all(color: Colors.grey.shade300)),
            child: Icon(icon),
          ),
        ),
        const SizedBox(height: 6),
        Text(label, style: const TextStyle(fontSize: 12)),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(preferredSize: const Size.fromHeight(kToolbarHeight), child: _buildHeader()),
      backgroundColor: Colors.grey.shade100,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const SizedBox(height: 8),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Text('Select a device to watch on TV', style: TextStyle(color: Colors.grey.shade800)),
          ),
          const SizedBox(height: 12),

          // Now casting panel
          _buildNowCastingPanel(),

          // Devices list
          _buildAvailableDevicesList(),

          // Remote controls (visible when casting)
          _buildRemoteControls(),

          const SizedBox(height: 12),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        label: Text(isCasting ? 'Casting' : 'Cast'),
        icon: const Icon(Icons.cast),
        onPressed: () {
          if (isCasting) {
            _stopCasting();
          } else {
            ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('No device selected')));
          }
        },
      ),
    );
  }
}

class Device {
  final String name;
  final String type;
  bool connected;

  Device({required this.name, required this.type, this.connected = false});
}
