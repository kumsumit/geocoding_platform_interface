import 'package:meta/meta.dart';

/// Describes a location on Earth represented by geographical coordinates.
///
/// A [Location] contains the latitude and longitude values of a geographic
/// position. Optionally, it may include a UTC timestamp representing when the
/// coordinates were requested or determined.
///
/// Platform-specific implementations may extend this class to add additional
/// metadata if required.
@immutable
class Location {
  /// Creates a [Location] with the provided geographic coordinates.
  ///
  /// The [latitude] and [longitude] must not be null.
  ///
  /// The optional [timestamp] represents the UTC time at which the location
  /// was determined or requested by the platform. If `null`, the platform
  /// either does not provide this information or it is unknown.
  const Location({
    required this.latitude,
    required this.longitude,
    this.timestamp,
  });

  /// The latitude component of this location in decimal degrees.
  ///
  /// Valid values are typically between -90.0 and 90.0.
  final double latitude;

  /// The longitude component of this location in decimal degrees.
  ///
  /// Valid values are typically between -180.0 and 180.0.
  final double longitude;

  /// The UTC timestamp representing when these coordinates were requested.
  ///
  /// If `null`, the platform did not provide timing information.
  ///
  /// The timestamp, when available, is expected to be in UTC.
  final DateTime? timestamp;

  // ---------------------------------------------------------------------------
  // Serialization
  // ---------------------------------------------------------------------------

  /// Converts this [Location] into a serializable map.
  ///
  /// The returned map contains:
  /// - `'latitude'` (double)
  /// - `'longitude'` (double)
  /// - `'timestamp'` (milliseconds since epoch in UTC, or null)
  ///
  /// This map format is compatible with [Location.fromMap].
  ///
  /// If [includeNulls] is `false`, fields with `null` values
  /// will be omitted from the returned map.
  Map<String, dynamic> toMap({bool includeNulls = true}) {
    final map = <String, dynamic>{
      'latitude': latitude,
      'longitude': longitude,
      'timestamp': timestamp?.millisecondsSinceEpoch,
    };

    if (!includeNulls) {
      map.removeWhere((key, value) => value == null);
    }

    return map;
  }

  /// Converts a list of [Location] objects into a list of maps.
  ///
  /// The returned list is non-growable.
  static List<Map<String, dynamic>> toMaps(
    List<Location> locations, {
    bool includeNulls = true,
  }) {
    return locations
        .map((location) => location.toMap(includeNulls: includeNulls))
        .toList(growable: false);
  }

  // ---------------------------------------------------------------------------
  // Deserialization
  // ---------------------------------------------------------------------------

  /// Creates a [Location] instance from a platform-provided map.
  ///
  /// The [map] must contain:
  /// - `'latitude'` (numeric, required)
  /// - `'longitude'` (numeric, required)
  /// - `'timestamp'` (numeric milliseconds since epoch, optional)
  ///
  /// The `'latitude'` and `'longitude'` values may be either `int` or `double`
  /// and will be converted to `double`.
  ///
  /// The `'timestamp'`, when present, must be the number of milliseconds since
  /// the Unix epoch (UTC). It will be converted into a [DateTime] instance.
  ///
  /// Throws a [TypeError] if required fields are missing or not numeric.
  factory Location.fromMap(Map<String, dynamic> map) {
    return Location(
      latitude: (map['latitude'] as num).toDouble(),
      longitude: (map['longitude'] as num).toDouble(),
      timestamp: _parseTimestamp(map['timestamp']),
    );
  }

  /// Converts a platform response into a list of [Location] objects.
  ///
  /// The [maps] parameter is expected to be:
  /// - `null`, in which case an empty list is returned, or
  /// - A `List` of map objects compatible with [Location.fromMap].
  ///
  /// The returned list is non-growable.
  static List<Location> fromMaps(dynamic maps) {
    if (maps == null) {
      return const <Location>[];
    }

    return (maps as List)
        .map(
          (dynamic entry) =>
              Location.fromMap(Map<String, dynamic>.from(entry as Map)),
        )
        .toList(growable: false);
  }

  /// Parses a timestamp value from a platform response.
  ///
  /// The [value] must either be:
  /// - `null`, in which case `null` is returned, or
  /// - A numeric value representing milliseconds since Unix epoch (UTC).
  ///
  /// Returns a UTC [DateTime] if conversion succeeds.
  static DateTime? _parseTimestamp(dynamic value) {
    if (value == null) {
      return null;
    }

    return DateTime.fromMillisecondsSinceEpoch(
      (value as num).toInt(),
      isUtc: true,
    );
  }

  // ---------------------------------------------------------------------------
  // Equality
  // ---------------------------------------------------------------------------

  /// Compares two [Location] objects for value equality.
  ///
  /// Two [Location] instances are considered equal if their
  /// [latitude], [longitude], and [timestamp] values are identical.
  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is Location &&
            other.latitude == latitude &&
            other.longitude == longitude &&
            other.timestamp == timestamp);
  }

  /// Returns a hash code based on [latitude], [longitude], and [timestamp].
  @override
  int get hashCode => Object.hash(latitude, longitude, timestamp);

  /// Returns a readable string representation of this [Location].
  ///
  /// Useful for debugging and logging purposes.
  @override
  String toString() {
    return 'Location('
        'latitude: $latitude, '
        'longitude: $longitude, '
        'timestamp: $timestamp'
        ')';
  }
}
