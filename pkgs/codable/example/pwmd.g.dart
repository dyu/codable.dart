// GENERATED CODE - DO NOT MODIFY BY HAND

// ignore_for_file: lines_longer_than_80_chars, unnecessary_lambdas, deprecated_member_use, unused_element

part of 'pwmd.dart';

// **************************************************************************
// CodableGenerator
// **************************************************************************

// ignore_for_file: omit_local_variable_types

// =============================================================================
// 1. Unified Schema Descriptor for GenreList
// =============================================================================
extension type const _$GenreListSchema(int _value) {
  // String Name Constants
  static const String nameGenres = '_1';

  // Key Indices for selectKeyIndex()
  static const int keyGenres = 0;

  // KeyOptions Table
  static final KeyOptions options = KeyOptions.of(const [
    _$GenreListSchema.nameGenres,
  ]);
  static final KeyOptions keyOptions = options;

  // Enum Options for Genre
  static final KeyOptions enumGenreKeyOptions = KeyOptions.of(const [
    'none',
    'action',
    'adventure',
    'animated',
    'biography',
    'comedy',
    'crime',
    'dance',
    'disaster',
    'documentary',
    'drama',
    'erotic',
    'family',
    'fantasy',
    'foundFootage',
    'historical',
    'horror',
    'independent',
    'legal',
    'liveAction',
    'martialArts',
    'musical',
    'mystery',
    'noir',
    'performance',
    'political',
    'romance',
    'satire',
    'scienceFiction',
    'short',
    'silent',
    'slasher',
    'sports',
    'spy',
    'superhero',
    'supernatural',
    'suspense',
    'teen',
    'thriller',
    'war',
    'western',
  ]);

  // Bitmask Flags strictly for Required Fields
  static const _$GenreListSchema none = _$GenreListSchema(0);

  @pragma('vm:prefer-inline')
  _$GenreListSchema operator |(_$GenreListSchema other) =>
      _$GenreListSchema(_value | other._value);

  /// Validates required fields in 1 CPU test instruction on the fast path.
  @pragma('vm:prefer-inline')
  void validate() {}
}

// =============================================================================
// 2. Companion Codable for GenreList
// =============================================================================
final class GenreListCodable implements KeyedCodable<GenreList> {
  const GenreListCodable();

  @override
  GenreList decode(Decoder decoder) {
    final keyed = decoder.keyed(options: _$GenreListSchema.keyOptions);

    List<Genre> genres = const [];
    var seen = _$GenreListSchema.none;

    while (keyed.moveNextKey()) {
      switch (keyed.selectKeyIndex(_$GenreListSchema.keyOptions)) {
        case _$GenreListSchema.keyGenres:
          genres = keyed.decodeList(
            Decodable.fromFunction((d) {
              final raw = d.singleValue().readString();
              final idx = _$GenreListSchema.enumGenreKeyOptions.indexOf(raw);
              if (idx < 0) {
                throw CodableException(
                  'Unknown Genre value: "$raw"',
                  actualValue: raw,
                );
              }
              return Genre.values[idx];
            }),
          );
          break;
        default:
          keyed.skipValue();
          break;
      }
    }

    // Inlined fast-path check
    seen.validate();

    return GenreList(genres: genres);
  }

  @override
  int encodedFieldCount(GenreList instance) => 1;

  @override
  void encodeFields(GenreList instance, KeyedEncoder keyed) {
    keyed.encodeList(
      _$GenreListSchema.nameGenres,
      instance.genres,
      Encodable.fromFunction((Genre item, e) {
        e.singleValue().encodeString(item.name);
      }),
    );
  }

  @override
  void encode(GenreList instance, Encoder encoder) {
    encodeFields(instance, encoder.keyed(length: 1));
  }
}

// =============================================================================
// 1. Unified Schema Descriptor for Movie
// =============================================================================
extension type const _$MovieSchema(int _value) {
  // String Name Constants
  static const String nameCast = '_1';
  static const String nameExtract = '_2';
  static const String nameGenres = '_3';
  static const String nameHref = '_4';
  static const String nameThumbnail = '_5';
  static const String nameThumbnailHeight = '_6';
  static const String nameThumbnailWidth = '_7';
  static const String nameTitle = '_8';
  static const String nameYear = '_9';

  // Key Indices for selectKeyIndex()
  static const int keyCast = 0;
  static const int keyExtract = 1;
  static const int keyGenres = 2;
  static const int keyHref = 3;
  static const int keyThumbnail = 4;
  static const int keyThumbnailHeight = 5;
  static const int keyThumbnailWidth = 6;
  static const int keyTitle = 7;
  static const int keyYear = 8;

  // KeyOptions Table
  static final KeyOptions options = KeyOptions.of(const [
    _$MovieSchema.nameCast,
    _$MovieSchema.nameExtract,
    _$MovieSchema.nameGenres,
    _$MovieSchema.nameHref,
    _$MovieSchema.nameThumbnail,
    _$MovieSchema.nameThumbnailHeight,
    _$MovieSchema.nameThumbnailWidth,
    _$MovieSchema.nameTitle,
    _$MovieSchema.nameYear,
  ]);
  static final KeyOptions keyOptions = options;

  // Enum Options for Genre
  static final KeyOptions enumGenreKeyOptions = KeyOptions.of(const [
    'none',
    'action',
    'adventure',
    'animated',
    'biography',
    'comedy',
    'crime',
    'dance',
    'disaster',
    'documentary',
    'drama',
    'erotic',
    'family',
    'fantasy',
    'foundFootage',
    'historical',
    'horror',
    'independent',
    'legal',
    'liveAction',
    'martialArts',
    'musical',
    'mystery',
    'noir',
    'performance',
    'political',
    'romance',
    'satire',
    'scienceFiction',
    'short',
    'silent',
    'slasher',
    'sports',
    'spy',
    'superhero',
    'supernatural',
    'suspense',
    'teen',
    'thriller',
    'war',
    'western',
  ]);

  // Bitmask Flags strictly for Required Fields
  static const _$MovieSchema none = _$MovieSchema(0);

  @pragma('vm:prefer-inline')
  _$MovieSchema operator |(_$MovieSchema other) =>
      _$MovieSchema(_value | other._value);

  /// Validates required fields in 1 CPU test instruction on the fast path.
  @pragma('vm:prefer-inline')
  void validate() {}
}

// =============================================================================
// 2. Companion Codable for Movie
// =============================================================================
final class MovieCodable implements KeyedCodable<Movie> {
  const MovieCodable();

  @override
  Movie decode(Decoder decoder) {
    final keyed = decoder.keyed(options: _$MovieSchema.keyOptions);

    List<String> cast = const [];
    String extract = '';
    List<Genre> genres = const [];
    String href = '';
    String thumbnail = '';
    int thumbnailHeight = 0;
    int thumbnailWidth = 0;
    String title = '';
    int year = 0;
    var seen = _$MovieSchema.none;

    while (keyed.moveNextKey()) {
      switch (keyed.selectKeyIndex(_$MovieSchema.keyOptions)) {
        case _$MovieSchema.keyCast:
          cast = keyed.decodeStringList();
          break;
        case _$MovieSchema.keyExtract:
          extract = keyed.readString();
          break;
        case _$MovieSchema.keyGenres:
          genres = keyed.decodeList(
            Decodable.fromFunction((d) {
              final raw = d.singleValue().readString();
              final idx = _$MovieSchema.enumGenreKeyOptions.indexOf(raw);
              if (idx < 0) {
                throw CodableException(
                  'Unknown Genre value: "$raw"',
                  actualValue: raw,
                );
              }
              return Genre.values[idx];
            }),
          );
          break;
        case _$MovieSchema.keyHref:
          href = keyed.readString();
          break;
        case _$MovieSchema.keyThumbnail:
          thumbnail = keyed.readString();
          break;
        case _$MovieSchema.keyThumbnailHeight:
          thumbnailHeight = keyed.readInt();
          break;
        case _$MovieSchema.keyThumbnailWidth:
          thumbnailWidth = keyed.readInt();
          break;
        case _$MovieSchema.keyTitle:
          title = keyed.readString();
          break;
        case _$MovieSchema.keyYear:
          year = keyed.readInt();
          break;
        default:
          keyed.skipValue();
          break;
      }
    }

    // Inlined fast-path check
    seen.validate();

    return Movie(
      cast: cast,
      extract: extract,
      genres: genres,
      href: href,
      thumbnail: thumbnail,
      thumbnailHeight: thumbnailHeight,
      thumbnailWidth: thumbnailWidth,
      title: title,
      year: year,
    );
  }

  @override
  int encodedFieldCount(Movie instance) => 9;

  @override
  void encodeFields(Movie instance, KeyedEncoder keyed) {
    keyed.encodeStringList(_$MovieSchema.nameCast, instance.cast);
    keyed.encodeString(_$MovieSchema.nameExtract, instance.extract);
    keyed.encodeList(
      _$MovieSchema.nameGenres,
      instance.genres,
      Encodable.fromFunction((Genre item, e) {
        e.singleValue().encodeString(item.name);
      }),
    );
    keyed.encodeString(_$MovieSchema.nameHref, instance.href);
    keyed.encodeString(_$MovieSchema.nameThumbnail, instance.thumbnail);
    keyed.encodeInt(
      _$MovieSchema.nameThumbnailHeight,
      instance.thumbnailHeight,
    );
    keyed.encodeInt(_$MovieSchema.nameThumbnailWidth, instance.thumbnailWidth);
    keyed.encodeString(_$MovieSchema.nameTitle, instance.title);
    keyed.encodeInt(_$MovieSchema.nameYear, instance.year);
  }

  @override
  void encode(Movie instance, Encoder encoder) {
    encodeFields(instance, encoder.keyed(length: 9));
  }
}

// =============================================================================
// 1. Unified Schema Descriptor for MovieList
// =============================================================================
extension type const _$MovieListSchema(int _value) {
  // String Name Constants
  static const String nameMovies = '_1';

  // Key Indices for selectKeyIndex()
  static const int keyMovies = 0;

  // KeyOptions Table
  static final KeyOptions options = KeyOptions.of(const [
    _$MovieListSchema.nameMovies,
  ]);
  static final KeyOptions keyOptions = options;

  // Bitmask Flags strictly for Required Fields
  static const _$MovieListSchema none = _$MovieListSchema(0);

  @pragma('vm:prefer-inline')
  _$MovieListSchema operator |(_$MovieListSchema other) =>
      _$MovieListSchema(_value | other._value);

  /// Validates required fields in 1 CPU test instruction on the fast path.
  @pragma('vm:prefer-inline')
  void validate() {}
}

// =============================================================================
// 2. Companion Codable for MovieList
// =============================================================================
final class MovieListCodable implements KeyedCodable<MovieList> {
  const MovieListCodable();

  @override
  MovieList decode(Decoder decoder) {
    final keyed = decoder.keyed(options: _$MovieListSchema.keyOptions);

    List<Movie> movies = const [];
    var seen = _$MovieListSchema.none;

    while (keyed.moveNextKey()) {
      switch (keyed.selectKeyIndex(_$MovieListSchema.keyOptions)) {
        case _$MovieListSchema.keyMovies:
          movies = const MovieCodable().decodeList(keyed.nestedDecoder());
          break;
        default:
          keyed.skipValue();
          break;
      }
    }

    // Inlined fast-path check
    seen.validate();

    return MovieList(movies: movies);
  }

  @override
  int encodedFieldCount(MovieList instance) => 1;

  @override
  void encodeFields(MovieList instance, KeyedEncoder keyed) {
    keyed.encodeList(
      _$MovieListSchema.nameMovies,
      instance.movies,
      const MovieCodable(),
    );
  }

  @override
  void encode(MovieList instance, Encoder encoder) {
    encodeFields(instance, encoder.keyed(length: 1));
  }
}
