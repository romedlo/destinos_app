import 'package:cached_network_image/cached_network_image.dart';
import 'package:destinos_app/data/repositories/app_database.dart';
import 'package:destinos_app/ui/feat/place_details/map_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';

class PlaceDetails extends StatefulWidget {
  final PlaceData place;

  const PlaceDetails({super.key, required this.place});

  @override
  State<PlaceDetails> createState() => _PlaceDetailsState();
}

class _PlaceDetailsState extends State<PlaceDetails> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _buildAppBar(context),
      body: SafeArea(child: _buildDetailsCard(context)),
    );
  }

  AppBar _buildAppBar(BuildContext context) {
    final blurHeight = MediaQuery.of(context).padding.top;
    const imageHeight = 300.0;

    return AppBar(
      systemOverlayStyle: .light,
      backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      automaticallyImplyLeading: false,
      toolbarHeight: imageHeight - blurHeight,
      flexibleSpace: Stack(
        children: [
          Hero(
            tag: widget.place.id,
            child: SizedBox(
              width: .infinity,
              height: imageHeight,
              child: widget.place.photoRef != null
                  ? CachedNetworkImage(
                      imageUrl: _getPlaceImage(),
                      fit: .cover,
                      placeholder: (context, url) =>
                          _buildPlaceholderImage(),
                      errorWidget: (context, url, error) =>
                          _buildPlaceholderImage(),
                    )
                  : _buildPlaceholderImage(),
            ),
          ),

          ClipRRect(
            child: SizedBox(
              width: .infinity,
              height: blurHeight,
              child: BackdropFilter(
                filter: .blur(sigmaX: 10, sigmaY: 10),
                child: Container(color: Colors.black.withValues(alpha: .25)),
              ),
            ),
          ),

          Padding(
            padding: .only(top: blurHeight),
            child: _buildActions(context),
          ),

          Align(
            alignment: .bottomCenter,
            child: Container(
              height: 50,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: .bottomCenter,
                  end: .topCenter,
                  colors: [
                    Colors.black.withValues(alpha: .90),
                    Colors.transparent,
                  ],
                ),
              ),
            ),
          ),

          Align(
            alignment: .bottomLeft,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              child: Text(
                widget.place.name,
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                  shadows: [Shadow(color: Colors.black87, blurRadius: 10)],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPlaceholderImage() {
    return Image.asset('assets/images/placeholder.jpg', fit: .cover);
  }

  Row _buildActions(BuildContext context) {
    return Row(
      children: [
        IconButton(
          icon: Icon(
            Icons.chevron_left,
            shadows: [Shadow(color: Colors.black87, blurRadius: 10)],
          ),
          color: Colors.white,
          iconSize: 30,
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        Spacer(),
        IconButton(
          icon: Icon(
            Icons.share,
            shadows: [Shadow(color: Colors.black87, blurRadius: 10)],
          ),
          color: Colors.white,
          iconSize: 24,
          onPressed: _sharePlace,
        ),
      ],
    );
  }

  Container _buildDetailsCard(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      decoration: BoxDecoration(
        border: Border.all(color: Theme.of(context).primaryColor),
        borderRadius: BorderRadius.circular(10),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(10),
        child: Column(
          children: [
            Expanded(
              child: MapScreen(lat: widget.place.lat, lng: widget.place.lon),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              child: Text(widget.place.address),
            ),
            TextButton(onPressed: openMap, child: Text('Ver en Google Maps')),
          ],
        ),
      ),
    );
  }

  String _getPlaceImage() {
    final key = dotenv.env['MAPS_API_KEY'];
    return 'https://maps.googleapis.com/maps/api/place/photo?maxwidth=1000&photo_reference=${widget.place.photoRef}&key=$key';
  }

  void _sharePlace() {
    SharePlus.instance.share(ShareParams(uri: _getMapsLink()));
  }

  Future<void> openMap() async {
    final url = _getMapsLink();

    if (await canLaunchUrl(url)) {
      await launchUrl(url, mode: LaunchMode.externalApplication);
    } else if (mounted) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('No se pudo abrir el mapa')));
    }
  }

  Uri _getMapsLink() {
    return Uri.parse(
      'https://www.google.com/maps/search/?api=1&query=${widget.place.lat},${widget.place.lon}',
    );
  }
}
