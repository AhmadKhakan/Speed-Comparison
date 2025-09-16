

A Flutter application that tracks and displays speed using two different location services: raw GPS data and Google's Fused Location Provider (FLP).

## Features

- **Dual Speed Tracking**: Compare speeds from two different sources:
  - Raw GPS Speed (using Geolocator package)
  - Fused Location Speed (using Google's Fused Location Provider)
- **Real-time Updates**: Live speed monitoring with automatic updates
- **High Accuracy**: Uses best navigation accuracy settings for precise measurements
- **Permission Handling**: Automatic location permission requests
- **Clean UI**: Simple and intuitive interface showing both speed readings

## Screenshots

The app displays two speed readings:
- Raw GPS Speed (Geolocator): Shows the direct GPS speed reading
- Fused Location Speed (Google FLP): Shows the enhanced speed reading from Google's location services

## Prerequisites

- Flutter SDK (version 3.9.0 or higher)
- Android/iOS device with GPS capabilities
- Location permissions enabled

## Installation

1. Clone the repository:
   ```bash
   git clone https://github.com/yourusername/speed_tracking.git
   cd speed_tracking
   ```

2. Install dependencies:
   ```bash
   flutter pub get
   ```

3. Run the app:
   ```bash
   flutter run
   ```

## Dependencies

- **geolocator**: ^12.0.0 - For raw GPS location and speed data
- **location**: ^8.0.1 - For Google's Fused Location Provider
- **sensors_plus**: ^5.0.0 - For additional sensor data (if needed)

## Usage

1. Launch the app
2. Tap "Start Tracking" to begin speed monitoring
3. Grant location permissions when prompted
4. The app will display real-time speed readings from both sources

## Technical Details

### Speed Sources

**Raw GPS Speed (Geolocator)**
- Uses direct GPS satellite data
- Provides unfiltered speed readings
- May show more fluctuations due to GPS signal variations

**Fused Location Speed (Google FLP)**
- Combines GPS, WiFi, cellular, and sensor data
- Provides smoother, more accurate readings
- Generally more reliable for navigation purposes

### Location Settings

The app uses the following configuration:
- Accuracy: `LocationAccuracy.bestForNavigation`
- Distance Filter: 0 (updates on every location change)
- Speed conversion: m/s to km/h (multiplied by 3.6)

## Permissions

The app requires the following permissions:

### Android
- `ACCESS_FINE_LOCATION`
- `ACCESS_COARSE_LOCATION`

### iOS
- `NSLocationWhenInUseUsageDescription`
- `NSLocationAlwaysAndWhenInUseUsageDescription`

## Platform Support

- ✅ Android
- ✅ iOS
- ✅ Web (with limitations)
- ✅ Windows
- ✅ macOS
- ✅ Linux

## Contributing

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/amazing-feature`)
3. Commit your changes (`git commit -m 'Add some amazing feature'`)
4. Push to the branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request

## License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## Troubleshooting

### Common Issues

1. **Location permission denied**
   - Ensure location services are enabled on your device
   - Check app permissions in device settings

2. **Speed readings showing 0**
   - Make sure you're outdoors or in an area with good GPS signal
   - Try moving to a different location

3. **App crashes on startup**
   - Verify all dependencies are properly installed
   - Check Flutter version compatibility

## Future Enhancements

- [ ] Speed history and analytics
- [ ] Customizable speed units (mph, km/h, m/s)
- [ ] Speed alerts and notifications
- [ ] Map integration
- [ ] Export speed data
- [ ] Dark mode support
- [ ] Speed calibration options



---

**Note**: This app is for educational and testing purposes. Always follow local traffic laws and use appropriate safety measures when testing speed-related applications.