// ignore_for_file: unreachable_from_main

import 'dart:convert' as convert;
import 'dart:io' as io;
import 'dart:typed_data' show Uint8List;

import 'package:codable/codable_json.dart';/*
    show
        Codable,
        CodableException,
        CodableKey,
        Decodable,
        Decoder,
        Encodable,
        Encoder,
        KeyOptions,
        KeyedCodable,
        KeyedEncoder*/
import 'package:protobuf/protobuf.dart'
    show
        CodedBufferReader,
        CodedBufferWriter,
        WIRETYPE_END_GROUP,
        WIRETYPE_LENGTH_DELIMITED,
        WIRETYPE_START_GROUP,
        WIRETYPE_VARINT,
        getTagFieldNumber,
        getTagWireType,
        makeTag;

part 'pwmd.g.dart';

// ================================================================================

final utf8JsonDecoder = convert.utf8.decoder.fuse(convert.json.decoder);

List<T> $map<T,E>(List<E>? list, T Function(E e) f) {
  return list == null ? <T>[] : list.map(f).toList(growable: true);
}
List<T> $list<T>(List<dynamic>? list) {
  return list == null ? <T>[] : List<T>.from(list);
}

void main(List<String> args) {
  final input = resolveInput(args);
  var elapsedMs = 0;
  switch (input.target) {
    case 'pwmd-cod-json':
      printHeader(input);
      elapsedMs = pwmdRunCodJson(input);
      break;
    case 'pwmd-raw-str-json':
      printHeader(input);
      elapsedMs = pwmdRunRawStrJson(input);
      break;
    case 'pwmd-raw-fused-json':
      printHeader(input);
      elapsedMs = pwmdRunRawFusedJson(input);
      break;
    case 'pwmd-mapped-str-json':
      printHeader(input);
      elapsedMs = pwmdRunMappedStrJson(input);
      break;
    case 'pwmd-mapped-fused-json':
      printHeader(input);
      elapsedMs = pwmdRunMappedFusedJson(input);
      break;
    case 'pwmd-ps':
      printHeader(input);
      elapsedMs = pwmdRunPs(input);
      break;
    default:
      io.stderr.writeln('Unknown target: ${input.target}');
      io.exit(1); 
  }
  if (elapsedMs != 0) printStats(input, elapsedMs);
}

int deriveWarmups(int iterations) {
    return iterations ~/ 10 * 2; // 20% of the iterations
}

bool isEnv(String key) => '1' == io.Platform.environment[key];

void printHeader(BenchInput input) {
  if (input.skipPrintln) return;
  io.stderr.writeln('Benchmarking ${input.target} -> dart with ${input.iterations} iterations (warmups: ${input.warmups})');
}

void printHelpMsg() {
  io.stderr.writeln('Execute with args: target path/to/json [iterations warmup]');
  io.exit(1);
}

void printStats(BenchInput input, int elapsedMs) {
  if (input.skipPrintln) return;
  final opsPerSec = (input.iterations * 1000) ~/ elapsedMs;
  io.stderr.writeln('Payload size: ${input.fileBytes.length} | elapsed time: $elapsedMs ms | ops/sec: $opsPerSec');
}

// ================================================================================

void pwmdBenchCodJson(Uint8List data) {
  final t = const MovieListCodable().decode(JsonCodableDecoder.fromBytes(data));
  if (354 != t.movies.length) {
    io.stderr.writeln('Failed on parsing pwmd codable json');
    io.exit(1);
  }
}

int pwmdRunCodJson(BenchInput input) {
  final data = input.fileBytes;
  for (var i = 0, len = input.warmups; i < len; i++) {
    pwmdBenchCodJson(data);
  }
  final stopwatch = Stopwatch()..start();
  for (var i = 0, len = input.iterations; i < len; i++) {
    pwmdBenchCodJson(data);
  }
  return stopwatch.elapsedMilliseconds;
}

void pwmdBenchRawStrJson(String json) {
  final map = convert.jsonDecode(json) as Map<String, dynamic>;
  final l = map['_1'] as List<dynamic>?;
  if (354 != l?.length) {
    io.stderr.writeln('Failed on parsing pwmd json');
    io.exit(1);
  }
}

int pwmdRunRawStrJson(BenchInput input) {
  final json = String.fromCharCodes(input.fileBytes);
  for (var i = 0, len = input.warmups; i < len; i++) {
    pwmdBenchRawStrJson(json);
  }

  final stopwatch = Stopwatch()..start();
  for (var i = 0, len = input.iterations; i < len; i++) {
    pwmdBenchRawStrJson(json);
  }
  return stopwatch.elapsedMilliseconds;
}

void pwmdBenchRawFusedJson(Uint8List data) {
  final map = utf8JsonDecoder.convert(data) as Map<String, dynamic>;
  final l = map['_1'] as List<dynamic>?;
  if (354 != l?.length) {
    io.stderr.writeln('Failed on parsing pwmd json');
    io.exit(1);
  }
}

int pwmdRunRawFusedJson(BenchInput input) {
  final data = input.fileBytes;
  for (var i = 0, len = input.warmups; i < len; i++) {
    pwmdBenchRawFusedJson(data);
  }

  final stopwatch = Stopwatch()..start();
  for (var i = 0, len = input.iterations; i < len; i++) {
    pwmdBenchRawFusedJson(data);
  }
  return stopwatch.elapsedMilliseconds;
}

void pwmdBenchMappedStrJson(String json) {
  final t = MovieList.$from(convert.jsonDecode(json));
  if (354 != t.movies.length) {
    io.stderr.writeln('Failed on parsing pwmd json');
    io.exit(1);
  }
}

int pwmdRunMappedStrJson(BenchInput input) {
  final json = String.fromCharCodes(input.fileBytes);
  for (var i = 0, len = input.warmups; i < len; i++) {
    pwmdBenchMappedStrJson(json);
  }

  final stopwatch = Stopwatch()..start();
  for (var i = 0, len = input.iterations; i < len; i++) {
    pwmdBenchMappedStrJson(json);
  }
  return stopwatch.elapsedMilliseconds;
}

void pwmdBenchMappedFusedJson(Uint8List data) {
  final t = MovieList.$from(utf8JsonDecoder.convert(data));
  if (354 != t.movies.length) {
    io.stderr.writeln('Failed on parsing pwmd json');
    io.exit(1);
  }
}

int pwmdRunMappedFusedJson(BenchInput input) {
  final data = input.fileBytes;
  for (var i = 0, len = input.warmups; i < len; i++) {
    pwmdBenchMappedFusedJson(data);
  }

  final stopwatch = Stopwatch()..start();
  for (var i = 0, len = input.iterations; i < len; i++) {
    pwmdBenchMappedFusedJson(data);
  }
  return stopwatch.elapsedMilliseconds;
}

void pwmdBenchPs(Uint8List data) {
  final t = MovieList.fromBytes(data);
  if (354 != t.movies.length) {
    io.stderr.writeln('Failed on parsing pwmd ps');
    io.exit(1);
  }
}

int pwmdRunPs(BenchInput input) {
  final data = input.fileBytes;
  for (var i = 0, len = input.warmups; i < len; i++) {
    pwmdBenchPs(data);
  }
  final stopwatch = Stopwatch()..start();
  for (var i = 0, len = input.iterations; i < len; i++) {
    pwmdBenchPs(data);
  }
  return stopwatch.elapsedMilliseconds;
}

// ================================================================================

BenchInput resolveInput(List<String> args) {
  var input = BenchInput();
  switch (args.length) {
    case 0:
    case 1:
      printHelpMsg();
      break;
    default:
      input.target = args[0];
      input.filePath = args[1];
      input.fileBytes = io.File(input.filePath).readAsBytesSync();
      input.iterations = args.length > 2 ? int.parse(args[2], radix: 10) : 1000;
      input.warmups = args.length > 3 ? int.parse(args[3], radix: 10) : deriveWarmups(input.iterations);
      break;
  }
  return input;
}

void _addEnumsTo<T>(List<T> list, {
  required CodedBufferReader reader, 
  required T Function(int) mapFn,
  T? exclude,
}) {
  while (!reader.isAtEnd()) {
    final parsed = mapFn(reader.readEnum());
    if (parsed != exclude) list.add(parsed);
  }
}

// ================================================================================

// const DEFAULT_ITERATIONS = 1000;

class BenchInput {
  String target = '';
  String filePath = '';
  Uint8List fileBytes = Uint8List.fromList([]);
  int iterations = 0;
  int warmups = 0;
  // flags
  bool skipPrintln = isEnv('SKIP_PRINTLN');

  @override
  String toString() => '$target | $filePath | $iterations | $warmups';
}

enum Genre {
  none(0),
  action(1),
  adventure(2),
  animated(3),
  biography(4),
  comedy(5),
  crime(6),
  dance(7),
  disaster(8),
  documentary(9),
  drama(10),
  erotic(11),
  family(12),
  fantasy(13),
  foundFootage(14),
  historical(15),
  horror(16),
  independent(17),
  legal(18),
  liveAction(19),
  martialArts(20),
  musical(21),
  mystery(22),
  noir(23),
  performance(24),
  political(25),
  romance(26),
  satire(27),
  scienceFiction(28),
  short(29),
  silent(30),
  slasher(31),
  sports(32),
  spy(33),
  superhero(34),
  supernatural(35),
  suspense(36),
  teen(37),
  thriller(38),
  war(39),
  western(40);

  final int value;
  const Genre(this.value);
  
  factory Genre.fromString(String v, [ Genre def = Genre.none ]) => v.isEmpty ? def : $aliasMap[v] ?? def;
  factory Genre.fromValue(int v, [ Genre def = Genre.none ]) => $get(v, def);
  factory Genre.fromJson(dynamic v) => $from(v);
  String toJson() => alias;
  
  String get alias => _$aliasList[index];
  bool get isEmpty => value == 0;
  static const _$aliasList = <String>[
    "",
    'Action',
    'Adventure',
    'Animated',
    'Biography',
    'Comedy',
    'Crime',
    'Dance',
    'Disaster',
    'Documentary',
    'Drama',
    'Erotic',
    'Family',
    'Fantasy',
    'Found Footage',
    'Historical',
    'Horror',
    'Independent',
    'Legal',
    'Live Action',
    'Martial Arts',
    'Musical',
    'Mystery',
    'Noir',
    'Performance',
    'Political',
    'Romance',
    'Satire',
    'Science Fiction',
    'Short',
    'Silent',
    'Slasher',
    'Sports',
    'Spy',
    'Superhero',
    'Supernatural',
    'Suspense',
    'Teen',
    'Thriller',
    'War',
    'Western',
  ];
  static final $aliases = _$aliasList.sublist(1);
  static final $aliasMap = Map.fromIterables(_$aliasList, Genre.values);
  
  static bool $isEmpty(Genre item) => item.isEmpty;
  static int $valueOf(Genre item) => item.value;
  static String $aliasOf(Genre item) => item.alias;
  
  static Genre $get(int v, Genre def) {
    /*
    return switch (v) {
      1 => Genre.action,
      2 => Genre.adventure,
      3 => Genre.animated,
      4 => Genre.biography,
      5 => Genre.comedy,
      6 => Genre.crime,
      7 => Genre.dance,
      8 => Genre.disaster,
      9 => Genre.documentary,
      10 => Genre.drama,
      11 => Genre.erotic,
      12 => Genre.family,
      13 => Genre.fantasy,
      14 => Genre.foundFootage,
      15 => Genre.historical,
      16 => Genre.horror,
      17 => Genre.independent,
      18 => Genre.legal,
      19 => Genre.liveAction,
      20 => Genre.martialArts,
      21 => Genre.musical,
      22 => Genre.mystery,
      23 => Genre.noir,
      24 => Genre.performance,
      25 => Genre.political,
      26 => Genre.romance,
      27 => Genre.satire,
      28 => Genre.scienceFiction,
      29 => Genre.short,
      30 => Genre.silent,
      31 => Genre.slasher,
      32 => Genre.sports,
      33 => Genre.spy,
      34 => Genre.superhero,
      35 => Genre.supernatural,
      36 => Genre.suspense,
      37 => Genre.teen,
      38 => Genre.thriller,
      39 => Genre.war,
      40 => Genre.western,
      _ => def,
    };
    */
    return v > 0 && v < Genre.values.length ? Genre.values[v] : def;
  }
  static Genre $from(dynamic v, [ Genre def = Genre.none ]) => v is int ? $get(v, def) : Genre.fromString(v.toString(), def);
}

/*
class Genre$Codable implements Codable<Genre?> {
  const Genre$Codable._();
  static const Genre$Codable instance = Genre$Codable._();

  @override
  Genre? decode(Decoder decoder) {
    return Genre.fromValue(decoder.singleValue().readInt());
  }

  @override
  void encode(Genre? value, Encoder encoder) {
    encoder.singleValue().encodeInt(value?.value ?? 0);
  }
}
*/
class Genre$Codable implements Codable<Genre> {
  static const Genre$Codable instance = Genre$Codable._();
  const Genre$Codable._();

  @override
  Genre decode(Decoder decoder) {
    return Genre.fromValue(decoder.singleValue().readInt());
  }

  @override
  void encode(Genre value, Encoder encoder) {
    encoder.singleValue().encodeInt(value.value);
  }
}

@Codable()
class GenreList {
  @CodableKey(name: '_1')//, codable: Genre$Codable.instance)
  final List<Genre> genres;

  const GenreList({this.genres = const []});
  
  static const $DEFAULT_INSTANCE = GenreList();
  
  static GenreList $copy(GenreList src, {
    List<Genre>? genres,
  }) {
    return GenreList(
      genres: genres ?? src.genres,
    );
  }
  static GenreList $fromMap(Map<String, dynamic> map) {
    return GenreList(
      genres: $map(map["_1"] as List<dynamic>?, Genre.$from),
    );
  }
  static GenreList $from(dynamic data) {
    if (data == null) return $DEFAULT_INSTANCE;
    if (data is Map) return $fromMap(data as Map<String, dynamic>);

    throw data;
  }
  static Map<String,dynamic> $toMap(GenreList item) => {
    "_1": $map(item.genres, Genre.$valueOf),
  };
  
  factory GenreList.fromBytes(Uint8List bytes) => GenreList.fromReader(CodedBufferReader(bytes));

  factory GenreList.fromReader(CodedBufferReader reader, {int? endGroupField}) {
    final genres = <Genre>[];
    var genre = Genre.none;

    while (!reader.isAtEnd()) {
      final tag = reader.readTag();
      final fieldNumber = getTagFieldNumber(tag);
      final wireType = getTagWireType(tag);
      if (wireType == WIRETYPE_END_GROUP) {
        if (fieldNumber == endGroupField) break;
        throw StateError('Unexpected end-group tag with the field: $fieldNumber');
      }
      if (fieldNumber != 1) {
        reader.skipField(tag);
      } else if (wireType == WIRETYPE_LENGTH_DELIMITED) {
        _addEnumsTo(genres, 
          reader: CodedBufferReader(reader.readBytesAsView()),
          mapFn: Genre.fromValue,
          exclude: Genre.none,
        );
      } else if (wireType != WIRETYPE_VARINT) {
        reader.skipField(tag);
      } else if (!(genre = Genre.fromValue(reader.readEnum())).isEmpty) {
        genres.add(genre!);
      }
    }

    return GenreList(genres: genres);
  }
  
  factory GenreList.fromJson(Map<String, dynamic> map) => $fromMap(map);
  
  Map<String, dynamic> toJson() => $toMap(this);

  Uint8List toBytes() {
    final writer = CodedBufferWriter();
    writeTo(writer);
    return writer.toBuffer();
  }

  void writeTo(CodedBufferWriter writer) {
    // Field 1: repeated Genre genres = 1 (EXPANDED)
    for (final genre in genres) {
      writer.putInt32(1, genre.value);
    }
  }
}

@Codable()
class Movie {
  @CodableKey(name: '_1')
  final List<String> cast;
  @CodableKey(name: '_2')
  final String extract;
  @CodableKey(name: '_3')//, codable: Genre$Codable.instance)
  final List<Genre> genres;
  @CodableKey(name: '_4')
  final String href;
  @CodableKey(name: '_5')
  final String thumbnail;
  @CodableKey(name: '_6')
  final int thumbnailHeight;
  @CodableKey(name: '_7')
  final int thumbnailWidth;
  @CodableKey(name: '_8')
  final String title;
  @CodableKey(name: '_9')
  final int year;

  const Movie({
    this.cast = const [],
    this.extract = '',
    this.genres = const [],
    this.href = '',
    this.thumbnail = '',
    this.thumbnailHeight = 0,
    this.thumbnailWidth = 0,
    this.title = '',
    this.year = 0,
  });
  
  static const $DEFAULT_INSTANCE = Movie();
  
  static Movie $copy(Movie src, {
    List<String>? cast,
    String? extract,
    List<Genre>? genres,
    String? href,
    String? thumbnail,
    int? thumbnailHeight,
    int? thumbnailWidth,
    String? title,
    int? year,
  }) {
    return Movie(
      cast: cast ?? src.cast,
      extract: extract ?? src.extract,
      genres: genres ?? src.genres,
      href: href ?? src.href,
      thumbnail: thumbnail ?? src.thumbnail,
      thumbnailHeight: thumbnailHeight ?? src.thumbnailHeight,
      thumbnailWidth: thumbnailWidth ?? src.thumbnailWidth,
      title: title ?? src.title,
      year: year ?? src.year,
    );
  }
  static Movie $fromMap(Map<String, dynamic> map) {
    return Movie(
      cast: $list(map["_1"] as List<dynamic>?),
      extract: map["_2"] ?? '',
      genres: $map(map["_3"] as List<dynamic>?, Genre.$from),
      href: map["_4"] ?? '',
      thumbnail: map["_5"] ?? '',
      thumbnailHeight: map["_6"] ?? 0,
      thumbnailWidth: map["_7"] ?? 0,
      title: map["_8"] ?? '',
      year: map["_9"] ?? 0,
    );
  }
  static Movie $from(dynamic data) {
    if (data == null) return $DEFAULT_INSTANCE;
    if (data is Map) return $fromMap(data as Map<String, dynamic>);

    throw data;
  }
  static Map<String,dynamic> $toMap(Movie item) => {
    "_1": item.cast,
    "_2": item.extract,
    "_3": $map(item.genres, Genre.$valueOf),
    "_4": item.href,
    "_5": item.thumbnail,
    "_6": item.thumbnailHeight,
    "_7": item.thumbnailWidth,
    "_8": item.title,
    "_9": item.year,
  };
  
  factory Movie.fromBytes(Uint8List bytes) => Movie.fromReader(CodedBufferReader(bytes));

  factory Movie.fromReader(CodedBufferReader reader, {int? endGroupField}) {
    final cast = <String>[];
    var extract = '';
    final genres = <Genre>[];
    var genre = Genre.none;
    var href = '';
    var thumbnail = '';
    var thumbnailHeight = 0;
    var thumbnailWidth = 0;
    var title = '';
    var year = 0;
    
    while (!reader.isAtEnd()) {
      final tag = reader.readTag();
      final fieldNumber = getTagFieldNumber(tag);
      final wireType = getTagWireType(tag);
      if (wireType == WIRETYPE_END_GROUP) {
        if (fieldNumber == endGroupField) break;
        throw StateError('Unexpected end-group tag with the field: $fieldNumber');
      }
      switch (fieldNumber) {
        case 1:
          cast.add(reader.readString());
        case 2:
          extract = reader.readString();
        case 3:
          if (wireType == WIRETYPE_LENGTH_DELIMITED) {
            _addEnumsTo(genres, 
              reader: CodedBufferReader(reader.readBytesAsView()),
              mapFn: Genre.fromValue,
              exclude: Genre.none,
            );
          } else if (wireType != WIRETYPE_VARINT) {
            reader.skipField(tag);
          } else if (!(genre = Genre.fromValue(reader.readEnum())).isEmpty) {
            genres.add(genre!);
          }
        case 4:
          href = reader.readString();
        case 5:
          thumbnail = reader.readString();
        case 6:
          thumbnailHeight = reader.readInt32();
        case 7:
          thumbnailWidth = reader.readInt32();
        case 8:
          title = reader.readString();
        case 9:
          year = reader.readInt32();
        default:
          reader.skipField(tag);
      }
    }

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
  
  factory Movie.fromJson(Map<String, dynamic> map) => $fromMap(map);
  
  Map<String, dynamic> toJson() => $toMap(this);

  Uint8List toBytes() {
    final writer = CodedBufferWriter();
    writeTo(writer);
    return writer.toBuffer();
  }

  void writeTo(CodedBufferWriter writer) {
    // Field 1: repeated string cast = 1
    for (final member in cast) {
      writer.putString(1, member);
    }
    // Field 2: string extract = 2 (IMPLICIT presence)
    if (extract.isNotEmpty) {
      writer.putString(2, extract);
    }
    // Field 3: repeated Genre genres = 3 (EXPANDED)
    for (final genre in genres) {
      writer.putInt32(3, genre.value);
    }
    // Field 4: string href = 4 (IMPLICIT presence)
    if (href.isNotEmpty) {
      writer.putString(4, href);
    }
    // Field 5: string thumbnail = 5 (IMPLICIT presence)
    if (thumbnail.isNotEmpty) {
      writer.putString(5, thumbnail);
    }
    // Field 6: int32 thumbnail_height = 6 (IMPLICIT presence)
    if (thumbnailHeight != 0) {
      writer.putInt32(6, thumbnailHeight);
    }
    // Field 7: int32 thumbnail_width = 7 (IMPLICIT presence)
    if (thumbnailWidth != 0) {
      writer.putInt32(7, thumbnailWidth);
    }
    // Field 8: string title = 8 (IMPLICIT presence)
    if (title.isNotEmpty) {
      writer.putString(8, title);
    }
    // Field 9: int32 year = 9 (IMPLICIT presence)
    if (year != 0) {
      writer.putInt32(9, year);
    }
  }
}

@Codable()
class MovieList {
  @CodableKey(name: '_1')
  final List<Movie> movies;

  const MovieList({this.movies = const []});
  
  static const $DEFAULT_INSTANCE = MovieList();
  
  static MovieList $copy(MovieList src, {
    List<Movie>? movies,
  }) {
    return MovieList(
      movies: movies ?? src.movies,
    );
  }
  static MovieList $fromMap(Map<String, dynamic> map) {
    return MovieList(
      movies: $map(map["_1"] as List<dynamic>?, Movie.$from),
    );
  }
  static MovieList $from(dynamic data) {
    if (data == null) return $DEFAULT_INSTANCE;
    if (data is Map) return $fromMap(data as Map<String, dynamic>);

    throw data;
  }
  static Map<String,dynamic> $toMap(MovieList item) => {
    "_1": $map(item.movies, Movie.$toMap),
  };

  factory MovieList.fromBytes(Uint8List bytes) => MovieList.fromReader(CodedBufferReader(bytes));

  factory MovieList.fromReader(CodedBufferReader reader, {int? endGroupField}) {
    final movies = <Movie>[];

    while (!reader.isAtEnd()) {
      final tag = reader.readTag();
      final fieldNumber = getTagFieldNumber(tag);
      final wireType = getTagWireType(tag);
      if (wireType == WIRETYPE_END_GROUP) {
        if (fieldNumber == endGroupField) break;
        throw StateError('Unexpected end-group tag with the field: $fieldNumber');
      }
      if (fieldNumber != 1) {
        reader.skipField(tag);
      } else if (wireType == WIRETYPE_START_GROUP) {
        movies.add(Movie.fromReader(reader, endGroupField: 1));
      } else if (wireType != WIRETYPE_LENGTH_DELIMITED) {
        reader.skipField(tag);
      } else {
        movies.add(Movie.fromReader(CodedBufferReader(reader.readBytesAsView())));
      }
    }

    return MovieList(movies: movies);
  }
  
  factory MovieList.fromJson(Map<String, dynamic> map) => $fromMap(map);
  
  Map<String, dynamic> toJson() => $toMap(this);

  Uint8List toBytes() {
    final writer = CodedBufferWriter();
    writeTo(writer);
    return writer.toBuffer();
  }

  void writeTo(CodedBufferWriter writer) {
    // Field 1: repeated Movie movies = 1 (DELIMITED / group wire format)
    for (final movie in movies) {
      writer.putTag(1, WIRETYPE_START_GROUP);
      movie.writeTo(writer);
      writer.putTag(1, WIRETYPE_END_GROUP);
    }
  }
}

extension _CodedBufferWriterExt on CodedBufferWriter {
  void putInt32(int fieldNumber, int value) {
    putTag(fieldNumber, WIRETYPE_VARINT);
    writeInt32NoTag(value);
  }

  void putString(int fieldNumber, String value) {
    final encoded = convert.utf8.encode(value);
    putTag(fieldNumber, WIRETYPE_LENGTH_DELIMITED);
    writeInt32NoTag(encoded.length);
    writeRawBytes(encoded);
  }

  void putTag(int fieldNumber, int wireType) {
    writeInt32NoTag(makeTag(fieldNumber, wireType));
  }
}
