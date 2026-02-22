import 'package:meta/meta.dart';

/// Represents a human-readable address resolved from geocoding
/// or reverse geocoding operations.
///
/// A [Placemark] contains structured address components such as
/// country, state, locality, street, and postal code.
///
/// Not all platforms provide every field. All properties are optional
/// and may be `null` depending on platform capabilities and the
/// level of accuracy available.
@immutable
class Placemark {
  /// Creates a [Placemark] with the given address components.
  ///
  /// All parameters are optional and may be `null`.
  const Placemark({
    this.name,
    this.street,
    this.isoCountryCode,
    this.country,
    this.postalCode,
    this.administrativeArea,
    this.subAdministrativeArea,
    this.locality,
    this.subLocality,
    this.thoroughfare,
    this.subThoroughfare,
  });

  /// The name associated with this placemark.
  ///
  /// This may represent a building name, landmark, or general label.
  final String? name;

  /// The formatted street address.
  ///
  /// This is often a combination of thoroughfare and subThoroughfare.
  final String? street;

  /// The two-letter ISO 3166-1 alpha-2 country code.
  ///
  /// Example: `"US"`, `"IN"`, `"DE"`.
  final String? isoCountryCode;

  /// The full country name.
  ///
  /// Example: `"United States"`, `"India"`.
  final String? country;

  /// The postal or ZIP code.
  final String? postalCode;

  /// The primary administrative division.
  ///
  /// Example: State or province.
  final String? administrativeArea;

  /// The secondary administrative division.
  ///
  /// Example: County or district.
  final String? subAdministrativeArea;

  /// The city or town name.
  final String? locality;

  /// A subdivision within a city.
  ///
  /// Example: Neighborhood or borough.
  final String? subLocality;

  /// The street name.
  final String? thoroughfare;

  /// Additional street-level information.
  ///
  /// Example: Building number or unit number.
  final String? subThoroughfare;

  // ---------------------------------------------------------------------------
  // Deserialization
  // ---------------------------------------------------------------------------

  /// Creates a [Placemark] instance from a platform-provided map.
  ///
  /// The [map] must contain string values corresponding to the
  /// placemark fields. Missing keys are interpreted as `null`.
  ///
  /// This method is typically used when converting data returned
  /// from a [MethodChannel] into a strongly typed [Placemark].
  factory Placemark.fromMap(Map<String, dynamic> map) {
    return Placemark(
      name: map['name'] as String?,
      street: map['street'] as String?,
      isoCountryCode: map['isoCountryCode'] as String?,
      country: map['country'] as String?,
      postalCode: map['postalCode'] as String?,
      administrativeArea: map['administrativeArea'] as String?,
      subAdministrativeArea: map['subAdministrativeArea'] as String?,
      locality: map['locality'] as String?,
      subLocality: map['subLocality'] as String?,
      thoroughfare: map['thoroughfare'] as String?,
      subThoroughfare: map['subThoroughfare'] as String?,
    );
  }

  /// Converts a dynamic platform response into a list of [Placemark] objects.
  ///
  /// The [maps] parameter is expected to be:
  /// - `null`, in which case an empty list is returned, or
  /// - A `List` of map objects compatible with [Placemark.fromMap].
  ///
  /// The returned list is non-growable.
  static List<Placemark> fromMaps(dynamic maps) {
    if (maps == null) {
      return const <Placemark>[];
    }

    return (maps as List)
        .map(
          (dynamic entry) =>
              Placemark.fromMap(Map<String, dynamic>.from(entry as Map)),
        )
        .toList(growable: false);
  }

  // ---------------------------------------------------------------------------
  // Equality
  // ---------------------------------------------------------------------------

  /// Compares two [Placemark] instances for value equality.
  ///
  /// Two instances are considered equal if all of their fields match.
  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is Placemark &&
            other.name == name &&
            other.street == street &&
            other.isoCountryCode == isoCountryCode &&
            other.country == country &&
            other.postalCode == postalCode &&
            other.administrativeArea == administrativeArea &&
            other.subAdministrativeArea == subAdministrativeArea &&
            other.locality == locality &&
            other.subLocality == subLocality &&
            other.thoroughfare == thoroughfare &&
            other.subThoroughfare == subThoroughfare);
  }

  /// Returns a hash code based on all address fields.
  @override
  int get hashCode => Object.hash(
    name,
    street,
    isoCountryCode,
    country,
    postalCode,
    administrativeArea,
    subAdministrativeArea,
    locality,
    subLocality,
    thoroughfare,
    subThoroughfare,
  );

  /// Returns a readable string representation of this [Placemark].
  ///
  /// Useful for debugging and logging purposes.
  @override
  String toString() {
    return 'Placemark('
        'name: $name, '
        'street: $street, '
        'isoCountryCode: $isoCountryCode, '
        'country: $country, '
        'postalCode: $postalCode, '
        'administrativeArea: $administrativeArea, '
        'subAdministrativeArea: $subAdministrativeArea, '
        'locality: $locality, '
        'subLocality: $subLocality, '
        'thoroughfare: $thoroughfare, '
        'subThoroughfare: $subThoroughfare'
        ')';
  }

  /// Converts this [Placemark] into a serializable map.
  ///
  /// The returned map contains keys that match the expected
  /// platform channel contract:
  ///
  /// - `name`
  /// - `street`
  /// - `isoCountryCode`
  /// - `country`
  /// - `postalCode`
  /// - `administrativeArea`
  /// - `subAdministrativeArea`
  /// - `locality`
  /// - `subLocality`
  /// - `thoroughfare`
  /// - `subThoroughfare`
  ///
  /// Fields with `null` values are included in the map to preserve
  /// structural consistency across platforms.
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'street': street,
      'isoCountryCode': isoCountryCode,
      'country': country,
      'postalCode': postalCode,
      'administrativeArea': administrativeArea,
      'subAdministrativeArea': subAdministrativeArea,
      'locality': locality,
      'subLocality': subLocality,
      'thoroughfare': thoroughfare,
      'subThoroughfare': subThoroughfare,
    };
  }
}
