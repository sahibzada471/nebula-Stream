
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:video_player/video_player.dart';
import 'package:chewie/chewie.dart';
import 'dart:io';

class UploadScreen extends StatefulWidget {
  const UploadScreen({super.key});

  @override
  State<UploadScreen> createState() => _UploadScreenState();
}

class _UploadScreenState extends State<UploadScreen> {
  File? _selectedVideo;
  final ImagePicker _picker = ImagePicker();
  bool _isUploading = false;
  double _uploadProgress = 0.0;
  bool _isVideoUploaded = false;
  bool _showUploadDetails = false;
  VideoPlayerController? _videoPlayerController;
  ChewieController? _chewieController;

  @override
  void dispose() {
    _videoPlayerController?.dispose();
    _chewieController?.dispose();
    super.dispose();
  }

  Future<void> _pickVideoFromGallery() async {
    try {
      final XFile? video = await _picker.pickVideo(
        source: ImageSource.gallery,
        maxDuration: const Duration(minutes: 10),
      );
      
      if (video != null) {
        setState(() {
          _selectedVideo = File(video.path);
        });
        _showUploadDetailsScreen();
      }
    } catch (e) {
      _showErrorSnackBar('Failed to pick video: $e');
    }
  }

  Future<void> _recordVideo() async {
    try {
      final XFile? video = await _picker.pickVideo(
        source: ImageSource.camera,
        maxDuration: const Duration(minutes: 10),
      );
      
      if (video != null) {
        setState(() {
          _selectedVideo = File(video.path);
        });
        _showUploadDetailsScreen();
      }
    } catch (e) {
      _showErrorSnackBar('Failed to record video: $e');
    }
  }

  void _showUploadDetailsScreen() {
    if (_selectedVideo != null) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => UploadDetailsScreen(
            videoFile: _selectedVideo!,
            onUpload: _startUpload,
          ),
        ),
      );
    }
  }

  void _showUploadDetailsAfterUpload() {
    setState(() {
      _showUploadDetails = true;
    });
  }

  void _hideUploadDetails() {
    setState(() {
      _showUploadDetails = false;
    });
  }

  void _initializeVideoPlayer(String videoPath) async {
    _videoPlayerController = VideoPlayerController.file(File(videoPath));
    await _videoPlayerController!.initialize();

    _chewieController = ChewieController(
      videoPlayerController: _videoPlayerController!,
      autoPlay: true, // This should make it play automatically
      looping: false,
      allowFullScreen: true,
      allowMuting: true,
      showControls: true,
      materialProgressColors: ChewieProgressColors(
        playedColor: Colors.lightBlueAccent,
        handleColor: Colors.lightBlueAccent,
        backgroundColor: Colors.grey,
        bufferedColor: Colors.grey,
      ),
      placeholder: Container(
        color: Colors.black,
        child: const Center(
          child: CircularProgressIndicator(color: Colors.lightBlueAccent),
        ),
      ),
      errorBuilder: (context, errorMessage) {
        return Center(
          child: Text(
            errorMessage,
            style: const TextStyle(color: Colors.white),
          ),
        );
      },
    );

    // Force play the video
    _videoPlayerController!.play();

    setState(() {});
  }

  void _startUpload() {
    setState(() {
      _isUploading = true;
      _uploadProgress = 0.0;
    });

    // Simulate upload progress
    _simulateUpload();
  }

  void _simulateUpload() {
    Future.delayed(const Duration(milliseconds: 100), () {
      if (_uploadProgress < 1.0) {
        setState(() {
          _uploadProgress += 0.1;
        });
        _simulateUpload();
      } else {
        setState(() {
          _isUploading = false;
          _isVideoUploaded = true;
        });
        // Initialize video player after upload
        if (_selectedVideo != null) {
          _initializeVideoPlayer(_selectedVideo!.path);
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Center(
          child: LayoutBuilder(
            builder: (context, constraints) {
              final screenWidth = constraints.maxWidth;
              final screenHeight = constraints.maxHeight;
              final isPortrait = screenHeight > screenWidth;
              
              double containerWidth, containerHeight;
              
              if (isPortrait) {
                containerWidth = screenWidth * 0.85;
                containerHeight = screenHeight * 0.25;
              } else {
                containerWidth = screenWidth * 0.6;
                containerHeight = screenHeight * 0.5;
              }
              
              final maxWidth = 500.0;
              final maxHeight = 400.0;
              final minWidth = 280.0;
              final minHeight = 180.0;

              return SingleChildScrollView(
                padding: EdgeInsets.all(_responsiveWidth(16, context)),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    if (_showUploadDetails)
                      _buildUploadDetailsAfterUpload(context)
                    else if (_isVideoUploaded && _chewieController != null)
                      _buildVideoPlayerSection(context)
                    else
                      // Upload Container
                      GestureDetector(
                        onTap: _pickVideoFromGallery,
                        child: Container(
                          width: containerWidth.clamp(minWidth, maxWidth),
                          height: containerHeight.clamp(minHeight, maxHeight),
                          decoration: BoxDecoration(
                            color: Colors.black,
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(
                              color: Colors.lightBlueAccent,
                              width: 3,
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.white.withOpacity(0.3),
                                blurRadius: 10,
                                spreadRadius: 2,
                              ),
                            ],
                          ),
                          child: _isUploading
                              ? Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    SizedBox(
                                      width: _responsiveIconSize(60, context),
                                      height: _responsiveIconSize(60, context),
                                      child: CircularProgressIndicator(
                                        value: _uploadProgress,
                                        backgroundColor: Colors.grey[800],
                                        valueColor: const AlwaysStoppedAnimation<Color>(Colors.lightBlueAccent),
                                        strokeWidth: 4,
                                      ),
                                    ),
                                    SizedBox(height: _responsiveHeight(20, context)),
                                    Text(
                                      'Uploading... ${(_uploadProgress * 100).toStringAsFixed(0)}%',
                                      style: TextStyle(
                                        fontSize: _responsiveTextSize(16, context),
                                        color: Colors.white,
                                      ),
                                    ),
                                  ],
                                )
                              : Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Icon(
                                      Icons.cloud_upload,
                                      size: _responsiveIconSize(64, context),
                                      color: Colors.white,
                                    ),
                                    SizedBox(height: _responsiveHeight(16, context)),
                                    Text(
                                      _selectedVideo == null ? 'Upload File' : 'Video Selected!',
                                      style: TextStyle(
                                        fontSize: _responsiveTextSize(18, context),
                                        fontWeight: FontWeight.w500,
                                        color: Colors.white,
                                      ),
                                    ),
                                    if (_selectedVideo != null)
                                      Padding(
                                        padding: EdgeInsets.only(top: _responsiveHeight(8, context)),
                                        child: Text(
                                          'Tap to change',
                                          style: TextStyle(
                                            fontSize: _responsiveTextSize(14, context),
                                            color: Colors.grey[400],
                                          ),
                                        ),
                                      ),
                                  ],
                                ),
                        ),
                      ),
                    
                    // Additional Options
                    if (_selectedVideo != null && !_isUploading && !_isVideoUploaded)
                      Container(
                        width: containerWidth.clamp(minWidth, maxWidth),
                        margin: EdgeInsets.only(top: _responsiveHeight(20, context)),
                        child: _buildActionButtons(context),
                      ),

                    // Next Button after upload
                    if (_isVideoUploaded && !_showUploadDetails)
                      Container(
                        margin: EdgeInsets.only(top: _responsiveHeight(20, context)),
                        child: ElevatedButton.icon(
                          icon: const Icon(Icons.navigate_next),
                          label: const Text('Add Video Details'),
                          onPressed: _showUploadDetailsAfterUpload,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.lightBlueAccent,
                            foregroundColor: Colors.black,
                            padding: EdgeInsets.symmetric(
                              horizontal: _responsiveWidth(24, context),
                              vertical: _responsiveHeight(16, context),
                            ),
                          ),
                        ),
                      ),

                    // Upload Another Video Button
                    if (_isVideoUploaded && _showUploadDetails)
                      Container(
                        margin: EdgeInsets.only(top: _responsiveHeight(20, context)),
                        child: ElevatedButton.icon(
                          icon: const Icon(Icons.add),
                          label: const Text('Upload Another Video'),
                          onPressed: () {
                            setState(() {
                              _isVideoUploaded = false;
                              _selectedVideo = null;
                              _showUploadDetails = false;
                              _videoPlayerController?.dispose();
                              _chewieController?.dispose();
                              _videoPlayerController = null;
                              _chewieController = null;
                            });
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.lightBlueAccent,
                            foregroundColor: Colors.black,
                            padding: EdgeInsets.symmetric(
                              horizontal: _responsiveWidth(24, context),
                              vertical: _responsiveHeight(16, context),
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _buildVideoPlayerSection(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: EdgeInsets.all(_responsiveWidth(16, context)),
      decoration: BoxDecoration(
        color: Colors.black,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.white.withOpacity(0.1),
            blurRadius: 10,
            spreadRadius: 2,
          ),
        ],
      ),
      child: Column(
        children: [
          Padding(
            padding: EdgeInsets.all(_responsiveWidth(16, context)),
            child: Row(
              children: [
                Icon(Icons.check_circle, color: Colors.green, size: _responsiveIconSize(24, context)),
                SizedBox(width: _responsiveWidth(8, context)),
                Text(
                  'Video Uploaded Successfully!',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: _responsiveTextSize(18, context),
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
          Container(
            height: 300,
            margin: EdgeInsets.all(_responsiveWidth(16, context)),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              color: Colors.black,
            ),
            child: _chewieController != null && 
                   _chewieController!.videoPlayerController.value.isInitialized
                ? ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: Chewie(controller: _chewieController!),
                  )
                : const Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        CircularProgressIndicator(color: Colors.lightBlueAccent),
                        SizedBox(height: 16),
                        Text(
                          'Loading video...',
                          style: TextStyle(color: Colors.white),
                        ),
                      ],
                    ),
                  ),
          ),
          Container(
            padding: EdgeInsets.all(_responsiveWidth(16, context)),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildVideoActionButton(
                  icon: Icons.fullscreen,
                  text: 'Full Screen',
                  onTap: _showFullScreenVideo,
                  context: context,
                ),
                _buildVideoActionButton(
                  icon: Icons.share,
                  text: 'Share',
                  onTap: () => _showInfoSnackBar('Share functionality would be implemented here'),
                  context: context,
                ),
                _buildVideoActionButton(
                  icon: Icons.play_arrow,
                  text: _videoPlayerController != null && 
                        _videoPlayerController!.value.isPlaying 
                        ? 'Pause' 
                        : 'Play',
                  onTap: _togglePlayPause,
                  context: context,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void _togglePlayPause() {
    if (_videoPlayerController != null) {
      if (_videoPlayerController!.value.isPlaying) {
        _videoPlayerController!.pause();
      } else {
        _videoPlayerController!.play();
      }
      setState(() {});
    }
  }

  Widget _buildUploadDetailsAfterUpload(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: EdgeInsets.all(_responsiveWidth(16, context)),
      padding: EdgeInsets.all(_responsiveWidth(20, context)),
      decoration: BoxDecoration(
        color: Colors.grey[900],
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey[700]!),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Add Video Details',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: _responsiveTextSize(20, context),
                  fontWeight: FontWeight.bold,
                ),
              ),
              IconButton(
                icon: Icon(Icons.close, color: Colors.grey[400]),
                onPressed: _hideUploadDetails,
              ),
            ],
          ),
          SizedBox(height: _responsiveHeight(20, context)),
          
          // Video Thumbnail and Basic Info
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Video Thumbnail
              Container(
                width: 120,
                height: 90,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  color: Colors.grey[800],
                ),
                child: _videoPlayerController != null && 
                       _videoPlayerController!.value.isInitialized
                    ? ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: VideoPlayer(_videoPlayerController!),
                      )
                    : const Center(
                        child: CircularProgressIndicator(color: Colors.blue),
                      ),
              ),
              SizedBox(width: _responsiveWidth(16, context)),
              // Channel Info
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Sahibzada Afzaal',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 4),
                    Text(
                      '@SahibzadaAfzaal',
                      style: TextStyle(
                        color: Colors.grey,
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          
          SizedBox(height: _responsiveHeight(24, context)),
          
          // Title Section
          const Text(
            'Create a title (type @ to mention a channel)',
            style: TextStyle(
              color: Colors.grey,
              fontSize: 14,
            ),
          ),
          SizedBox(height: _responsiveHeight(8, context)),
          TextField(
            style: const TextStyle(color: Colors.white),
            decoration: InputDecoration(
              hintText: 'Add a title that describes your video',
              hintStyle: const TextStyle(color: Colors.grey),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: const BorderSide(color: Colors.grey),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: const BorderSide(color: Colors.blue),
              ),
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 12,
              ),
            ),
            maxLines: 2,
          ),
          
          SizedBox(height: _responsiveHeight(24, context)),
          const Divider(color: Colors.grey),
          SizedBox(height: _responsiveHeight(16, context)),
          
          // Description Section
          const Text(
            'Add description',
            style: TextStyle(
              color: Colors.white,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: _responsiveHeight(12, context)),
          TextField(
            style: const TextStyle(color: Colors.white),
            decoration: InputDecoration(
              hintText: 'Tell viewers about your video',
              hintStyle: const TextStyle(color: Colors.grey),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: const BorderSide(color: Colors.grey),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: const BorderSide(color: Colors.blue),
              ),
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 12,
              ),
            ),
            maxLines: 4,
          ),
          
          SizedBox(height: _responsiveHeight(24, context)),
          
          // Privacy Settings
          _buildUploadDetailItem(
            title: 'Visibility',
            subtitle: 'Public',
            icon: Icons.visibility,
            onTap: () => _showInfoSnackBar('Privacy settings'),
            context: context,
          ),
          
          _buildUploadDetailItem(
            title: 'Select audience',
            subtitle: 'Set age restrictions',
            icon: Icons.people,
            onTap: () => _showInfoSnackBar('Audience settings'),
            context: context,
          ),
          
          _buildUploadDetailItem(
            title: 'Location',
            subtitle: 'Add location',
            icon: Icons.location_on,
            onTap: () => _showInfoSnackBar('Location settings'),
            context: context,
          ),
          
          _buildUploadDetailItem(
            title: 'Add to playlists',
            subtitle: 'Select playlists',
            icon: Icons.playlist_play,
            onTap: () => _showInfoSnackBar('Playlist settings'),
            context: context,
          ),
          
          // Shorts Remixing
          Padding(
            padding: EdgeInsets.symmetric(vertical: _responsiveHeight(16, context)),
            child: Row(
              children: [
                const Icon(Icons.shortcut, color: Colors.grey, size: 24),
                SizedBox(width: _responsiveWidth(16, context)),
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Shorts remixing',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                        ),
                      ),
                      SizedBox(height: 4),
                      Text(
                        'Allow video and audio remixing',
                        style: TextStyle(
                          color: Colors.grey,
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),
                ),
                Switch(
                  value: true,
                  onChanged: (value) {},
                  activeColor: Colors.blue,
                ),
              ],
            ),
          ),
          
          SizedBox(height: _responsiveHeight(20, context)),
          
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {
                _showSuccessSnackBar('Video details saved successfully!');
                _hideUploadDetails();
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.lightBlueAccent,
                foregroundColor: Colors.black,
                padding: EdgeInsets.symmetric(
                  vertical: _responsiveHeight(16, context),
                ),
              ),
              child: Text(
                'Save Details',
                style: TextStyle(
                  fontSize: _responsiveTextSize(16, context),
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildUploadDetailItem({
    required String title,
    required String subtitle,
    required IconData icon,
    required VoidCallback onTap,
    required BuildContext context,
  }) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: _responsiveHeight(12, context)),
      child: InkWell(
        onTap: onTap,
        child: Row(
          children: [
            Icon(icon, color: Colors.grey, size: _responsiveIconSize(24, context)),
            SizedBox(width: _responsiveWidth(16, context)),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: _responsiveTextSize(16, context),
                    ),
                  ),
                  SizedBox(height: _responsiveHeight(4, context)),
                  Text(
                    subtitle,
                    style: TextStyle(
                      color: Colors.grey[400],
                      fontSize: _responsiveTextSize(14, context),
                    ),
                  ),
                ],
              ),
            ),
            Icon(Icons.arrow_forward_ios, color: Colors.grey, size: _responsiveIconSize(16, context)),
          ],
        ),
      ),
    );
  }

  Widget _buildVideoActionButton({
    required IconData icon,
    required String text,
    required VoidCallback onTap,
    required BuildContext context,
  }) {
    return Column(
      children: [
        IconButton(
          icon: Icon(icon, color: Colors.lightBlueAccent),
          iconSize: _responsiveIconSize(32, context),
          onPressed: onTap,
        ),
        Text(
          text,
          style: TextStyle(
            color: Colors.white, 
            fontSize: _responsiveTextSize(12, context)
          ),
        ),
      ],
    );
  }

  void _showFullScreenVideo() {
    if (_chewieController != null) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => Scaffold(
            backgroundColor: Colors.black,
            appBar: AppBar(
              backgroundColor: Colors.black,
              leading: IconButton(
                icon: const Icon(Icons.arrow_back, color: Colors.white),
                onPressed: () {
                  Navigator.pop(context);
                },
              ),
              title: const Text(
                'Your Video',
                style: TextStyle(color: Colors.white),
              ),
            ),
            body: Center(
              child: Chewie(controller: _chewieController!),
            ),
          ),
        ),
      );
    }
  }

  // Responsive helper methods
  double _responsiveWidth(double baseWidth, BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    if (screenWidth < 600) return baseWidth * 0.8;
    if (screenWidth < 1200) return baseWidth;
    return baseWidth * 1.2;
  }

  double _responsiveHeight(double baseHeight, BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    if (screenHeight < 600) return baseHeight * 0.7;
    if (screenHeight < 1200) return baseHeight;
    return baseHeight * 1.2;
  }

  double _responsiveTextSize(double baseSize, BuildContext context) {
    final shortestSide = MediaQuery.of(context).size.shortestSide;
    
    if (shortestSide < 400) return baseSize * 0.8;
    if (shortestSide < 600) return baseSize * 0.9;
    if (shortestSide < 900) return baseSize;
    return baseSize * 1.1;
  }

  double _responsiveIconSize(double baseSize, BuildContext context) {
    final shortestSide = MediaQuery.of(context).size.shortestSide;
    
    if (shortestSide < 400) return baseSize * 0.8;
    if (shortestSide < 600) return baseSize * 0.9;
    if (shortestSide < 900) return baseSize;
    return baseSize * 1.2;
  }

  void _showErrorSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        backgroundColor: Colors.red,
        content: Text(message),
        behavior: SnackBarBehavior.floating,
        margin: EdgeInsets.all(_responsiveWidth(16, context)),
      ),
    );
  }

  void _showSuccessSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        backgroundColor: Colors.green,
        content: Text(message),
        behavior: SnackBarBehavior.floating,
        margin: EdgeInsets.all(_responsiveWidth(16, context)),
      ),
    );
  }

  void _showInfoSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        backgroundColor: Colors.blue,
        content: Text(message),
        behavior: SnackBarBehavior.floating,
        margin: EdgeInsets.all(_responsiveWidth(16, context)),
      ),
    );
  }

  Widget _buildActionButtons(BuildContext context) {
    final isSmallScreen = MediaQuery.of(context).size.shortestSide < 600;
    
    if (isSmallScreen) {
      return Column(
        children: [
          _buildActionButton(
            icon: Icons.videocam,
            text: 'Record Video',
            onTap: _recordVideo,
            context: context,
          ),
          SizedBox(height: _responsiveHeight(12, context)),
          _buildActionButton(
            icon: Icons.upload,
            text: 'Upload Now',
            onTap: _startUpload,
            context: context,
          ),
        ],
      );
    } else {
      return Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          _buildActionButton(
            icon: Icons.videocam,
            text: 'Record',
            onTap: _recordVideo,
            context: context,
          ),
          _buildActionButton(
            icon: Icons.upload,
            text: 'Upload',
            onTap: _startUpload,
            context: context,
          ),
        ],
      );
    }
  }

  Widget _buildActionButton({
    required IconData icon,
    required String text,
    required VoidCallback onTap,
    required BuildContext context,
  }) {
    final isSmallScreen = MediaQuery.of(context).size.shortestSide < 600;
    
    if (isSmallScreen) {
      return SizedBox(
        width: double.infinity,
        child: ElevatedButton.icon(
          icon: Icon(icon, size: _responsiveIconSize(20, context)),
          label: Text(
            text,
            style: TextStyle(fontSize: _responsiveTextSize(16, context)),
          ),
          onPressed: onTap,
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.lightBlueAccent,
            foregroundColor: Colors.black,
            padding: EdgeInsets.symmetric(
              vertical: _responsiveHeight(16, context),
              horizontal: _responsiveWidth(24, context),
            ),
          ),
        ),
      );
    } else {
      return Column(
        children: [
          IconButton(
            icon: Icon(icon, color: Colors.lightBlueAccent),
            iconSize: _responsiveIconSize(32, context),
            onPressed: onTap,
          ),
          SizedBox(height: _responsiveHeight(4, context)),
          Text(
            text,
            style: TextStyle(
              color: Colors.white, 
              fontSize: _responsiveTextSize(14, context)
            ),
          ),
        ],
      );
    }
  }
}

// Upload Details Screen (keep the same as before for initial upload)
class UploadDetailsScreen extends StatefulWidget {
  final File videoFile;
  final VoidCallback onUpload;

  const UploadDetailsScreen({
    super.key,
    required this.videoFile,
    required this.onUpload,
  });

  @override
  State<UploadDetailsScreen> createState() => _UploadDetailsScreenState();
}

class _UploadDetailsScreenState extends State<UploadDetailsScreen> {
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();
  String _privacySetting = 'Public';
  bool _allowRemixing = true;
  VideoPlayerController? _thumbnailController;

  @override
  void initState() {
    super.initState();
    _initializeThumbnail();
  }

  void _initializeThumbnail() async {
    _thumbnailController = VideoPlayerController.file(widget.videoFile);
    await _thumbnailController!.initialize();
    // Set the video to show first frame as thumbnail
    _thumbnailController!.setVolume(0); // Mute the video
    _thumbnailController!.seekTo(Duration.zero); // Go to first frame
    setState(() {});
  }

  @override
  void dispose() {
    _thumbnailController?.dispose();
    _titleController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Upload Video',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: ElevatedButton(
              onPressed: () {
                widget.onUpload();
                Navigator.pop(context);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue,
                foregroundColor: Colors.white,
              ),
              child: const Text('Upload'),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Video Thumbnail and Basic Info
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Video Thumbnail
                Container(
                  width: 120,
                  height: 90,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    color: Colors.grey[900],
                  ),
                  child: _thumbnailController != null && _thumbnailController!.value.isInitialized
                      ? ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: VideoPlayer(_thumbnailController!),
                        )
                      : const Center(
                          child: CircularProgressIndicator(color: Colors.blue),
                        ),
                ),
                const SizedBox(width: 16),
                // Channel Info
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Sahibzada Afzaal',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 4),
                      Text(
                        '@SahibzadaAfzaal',
                        style: TextStyle(
                          color: Colors.grey,
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            
            const SizedBox(height: 24),
            
            // Title Section
            const Text(
              'Create a title (type @ to mention a channel)',
              style: TextStyle(
                color: Colors.grey,
                fontSize: 14,
              ),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: _titleController,
              style: const TextStyle(color: Colors.white),
              decoration: InputDecoration(
                hintText: 'Add a title that describes your video',
                hintStyle: const TextStyle(color: Colors.grey),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: const BorderSide(color: Colors.grey),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: const BorderSide(color: Colors.blue),
                ),
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 12,
                ),
              ),
              maxLines: 2,
            ),
            
            const SizedBox(height: 24),
            const Divider(color: Colors.grey),
            const SizedBox(height: 16),
            
            // Description Section
            const Text(
              'Add description',
              style: TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _descriptionController,
              style: const TextStyle(color: Colors.white),
              decoration: InputDecoration(
                hintText: 'Tell viewers about your video',
                hintStyle: const TextStyle(color: Colors.grey),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: const BorderSide(color: Colors.grey),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: const BorderSide(color: Colors.blue),
                ),
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 12,
                ),
              ),
              maxLines: 4,
            ),
            
            const SizedBox(height: 24),
            
            // Privacy Settings
            _buildSettingItem(
              title: 'Visibility',
              subtitle: _privacySetting,
              icon: Icons.visibility,
              onTap: _showPrivacySettings,
            ),
            
            _buildSettingItem(
              title: 'Select audience',
              subtitle: 'Set age restrictions',
              icon: Icons.people,
              onTap: () => _showInfoSnackBar('Audience settings'),
            ),
            
            _buildSettingItem(
              title: 'Location',
              subtitle: 'Add location',
              icon: Icons.location_on,
              onTap: () => _showInfoSnackBar('Location settings'),
            ),
            
            _buildSettingItem(
              title: 'Add to playlists',
              subtitle: 'Select playlists',
              icon: Icons.playlist_play,
              onTap: () => _showInfoSnackBar('Playlist settings'),
            ),
            
            // Shorts Remixing
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 16),
              child: Row(
                children: [
                  const Icon(Icons.shortcut, color: Colors.grey, size: 24),
                  const SizedBox(width: 16),
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Shorts remixing',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                          ),
                        ),
                        SizedBox(height: 4),
                        Text(
                          'Allow video and audio remixing',
                          style: TextStyle(
                            color: Colors.grey,
                            fontSize: 14,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Switch(
                    value: _allowRemixing,
                    onChanged: (value) {
                      setState(() {
                        _allowRemixing = value;
                      });
                    },
                    activeColor: Colors.blue,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSettingItem({
    required String title,
    required String subtitle,
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: InkWell(
        onTap: onTap,
        child: Row(
          children: [
            Icon(icon, color: Colors.grey, size: 24),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
                    style: const TextStyle(
                      color: Colors.grey,
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ),
            const Icon(Icons.arrow_forward_ios, color: Colors.grey, size: 16),
          ],
        ),
      ),
    );
  }

  void _showPrivacySettings() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: Colors.grey[900],
        title: const Text(
          'Privacy Settings',
          style: TextStyle(color: Colors.white),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _buildPrivacyOption('Public', 'Anyone can watch this video', Icons.public),
            _buildPrivacyOption('Private', 'Only you can watch', Icons.lock),
            _buildPrivacyOption('Unlisted', 'Anyone with the link can watch', Icons.link),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel', style: TextStyle(color: Colors.red)),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
            },
            child: const Text('Save', style: TextStyle(color: Colors.blue)),
          ),
        ],
      ),
    );
  }

  Widget _buildPrivacyOption(String title, String subtitle, IconData icon) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: Icon(icon, color: Colors.blue),
      title: Text(title, style: const TextStyle(color: Colors.white)),
      subtitle: Text(subtitle, style: const TextStyle(color: Colors.grey)),
      trailing: Radio(
        value: title,
        groupValue: _privacySetting,
        onChanged: (value) {
          setState(() {
            _privacySetting = value!;
          });
          Navigator.pop(context);
        },
      ),
    );
  }

  void _showInfoSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        backgroundColor: Colors.blue,
        content: Text(message),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }
}