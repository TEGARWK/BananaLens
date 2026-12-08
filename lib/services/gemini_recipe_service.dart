import 'dart:convert';
import 'dart:math' as math;

import 'package:firebase_ai/firebase_ai.dart';
import 'package:fruitlens/data/models/recipe.dart';

/// Contract for generating structured recipes from scan results via LLM.
abstract class LiveRecipeGenerator {
  Future<List<Recipe>> generate({
    required String fruitId,
    required String fruitNameId,
    required RipenessBucket bucket,
    required double confidence,
    RecipePreference preference = RecipePreference.any,
  });
}

/// Generates structured recipe suggestions through the injected AI transport.
class GeminiRecipeService implements LiveRecipeGenerator {
  GeminiRecipeService(this._generate);

  final Future<String?> Function(String) _generate;
  final List<String> _recentNames = <String>[];
  final math.Random _random = math.Random();

  static final responseSchema = Schema.object(
    properties: {
      'fruit': Schema.string(),
      'ripeness_bucket': Schema.string(),
      'recipes': Schema.array(
        minItems: 1,
        maxItems: 2,
        items: Schema.object(
          properties: {
            'name': Schema.string(),
            'type': Schema.enumString(enumValues: ['food', 'drink']),
            'prep_time': Schema.string(),
            'difficulty': Schema.string(),
            'ingredients': Schema.array(items: Schema.string(), minItems: 1),
            'steps': Schema.array(items: Schema.string(), minItems: 1),
            'safety_notes': Schema.string(nullable: true),
          },
        ),
      ),
    },
  );

  static const List<String> _themeAngles = <String>[
    'sarapan praktis & mengenyangkan',
    'camilan tradisional Nusantara yang unik',
    'dessert atau hidangan penutup segar kekinian',
    'minuman sehat rendah gula & menyegarkan',
    'olahan panggang/kukus sehat tanpa banyak minyak',
    'kreasi bekal atau snack anak sekolah yang menarik',
  ];

  @override
  Future<List<Recipe>> generate({
    required String fruitId,
    required String fruitNameId,
    required RipenessBucket bucket,
    required double confidence,
    RecipePreference preference = RecipePreference.any,
  }) async {
    final pct = (confidence * 100).toStringAsFixed(0);
    final angle = _themeAngles[_random.nextInt(_themeAngles.length)];
    final prompt = _buildPrompt(
      fruitId: fruitId,
      fruitNameId: fruitNameId,
      bucket: bucket,
      percentageText: '$pct%',
      themeAngle: angle,
      preference: preference,
      avoidNames: _recentNames,
    );

    final response = await _generate(prompt);
    if (response == null || response.trim().isEmpty) {
      throw const FormatException('Empty recipe result');
    }
    final recipes = parseAndValidateResponse(
      response,
      fruitId: fruitId,
      bucket: bucket,
      preference: preference,
    );
    _recentNames.addAll(recipes.map((recipe) => recipe.title));
    if (_recentNames.length > 10) {
      _recentNames.removeRange(0, _recentNames.length - 10);
    }
    return recipes;
  }

  static List<Recipe> parseAndValidateResponse(
    String rawJson, {
    required String fruitId,
    required RipenessBucket bucket,
    RecipePreference preference = RecipePreference.any,
  }) {
    final cleaned = rawJson
        .replaceAll(RegExp(r'^```json\s*', multiLine: true), '')
        .replaceAll(RegExp(r'^```\s*', multiLine: true), '')
        .trim();

    final decoded = jsonDecode(cleaned);
    if (decoded is! Map<String, Object?> ||
        decoded['fruit'] != fruitId ||
        decoded['ripeness_bucket'] != bucket.dbValue) {
      throw const FormatException('Recipe result does not match the scan');
    }
    final rawRecipes = decoded['recipes'];
    if (rawRecipes is! List<Object?> ||
        rawRecipes.isEmpty ||
        rawRecipes.length > 2) {
      throw const FormatException('Invalid recipe list size');
    }

    final now = DateTime.now();
    final results = <Recipe>[];

    for (var i = 0; i < rawRecipes.length; i++) {
      final item = rawRecipes[i];
      if (item is! Map<String, Object?>) {
        throw const FormatException('Invalid recipe item');
      }

      final name = (item['name'] as String?)?.trim();
      final typeStr = (item['type'] as String?)?.trim().toLowerCase();
      final ingredients = (item['ingredients'] as List<Object?>?)
          ?.map((e) => (e as String).trim())
          .toList(growable: false);
      final steps = (item['steps'] as List<Object?>?)
          ?.map((e) => (e as String).trim())
          .toList(growable: false);
      final safetyNotes = (item['safety_notes'] as String?)?.trim();

      if (name == null ||
          name.isEmpty ||
          (typeStr != 'food' && typeStr != 'drink') ||
          (preference == RecipePreference.food && typeStr != 'food') ||
          (preference == RecipePreference.drink && typeStr != 'drink') ||
          ingredients == null ||
          ingredients.isEmpty ||
          ingredients.any((item) => item.isEmpty) ||
          steps == null ||
          steps.isEmpty ||
          steps.any((item) => item.isEmpty)) {
        throw const FormatException('Invalid recipe contents');
      }

      if (bucket == RipenessBucket.unripe &&
          (safetyNotes == null || safetyNotes.isEmpty)) {
        throw const FormatException('Missing unripe fruit safety notes');
      }

      final type = typeStr == 'drink' ? RecipeType.drink : RecipeType.food;
      results.add(
        Recipe(
          id: 10000 + i,
          title: name,
          fruitLabel: fruitId,
          suitableRipeness: <String>[
            bucket == RipenessBucket.veryRipe ? 'overripe' : bucket.dbValue,
          ],
          ingredients: ingredients,
          steps: steps,
          prepTime: (item['prep_time'] as String?)?.trim() ?? '15 menit',
          difficulty: (item['difficulty'] as String?)?.trim() ?? 'Mudah',
          ripenessBucket: bucket,
          type: type,
          safetyNotes: safetyNotes == null || safetyNotes.isEmpty
              ? null
              : safetyNotes,
          isReviewed: false,
          source: RecipeSource.ai,
          createdAt: now,
          updatedAt: now,
        ),
      );
    }

    return results;
  }

  static String _buildPrompt({
    required String fruitId,
    required String fruitNameId,
    required RipenessBucket bucket,
    required String percentageText,
    required String themeAngle,
    required RecipePreference preference,
    required List<String> avoidNames,
  }) {
    final conditionDesc = switch (bucket) {
      RipenessBucket.unripe =>
        'masih mentah (wajib pengolahan dimasak/direbus/digoreng atau dibuang getahnya agar aman, WAJIB isi safety_notes secara jelas)',
      RipenessBucket.veryRipe =>
        'matang banget / sangat manis & lunak (cocok untuk smoothie, pancake, banana bread, bolu, selai)',
      RipenessBucket.ripe =>
        'matang pas (cocok dinikmati segar atau olahan ringan seperti salad buah, oatmeal topping, jus)',
    };
    final prefInstruction = switch (preference) {
      RecipePreference.any =>
        'Campurkan variasi kreatif sesuai tema "$themeAngle" (boleh makanan maupun minuman).',
      RecipePreference.food =>
        'WAJIB berupa MAKANAN atau CAMILAN ("type": "food"), jangan buat minuman.',
      RecipePreference.drink =>
        'WAJIB berupa MINUMAN segar atau hangat ("type": "drink"), misalnya jus, smoothie, es buah, latte, atau wedang buah.',
      RecipePreference.sweet =>
        'WAJIB bercita rasa MANIS atau hidangan dessert/pencuci mulut yang lezat.',
      RecipePreference.savory =>
        'WAJIB bercita rasa GURIH / ASIN / PEDAS (seperti camilan gorengan renyah, nugget gurih, sambal buah, tumisan, atau salad gurih), BUKAN dessert manis.',
      RecipePreference.quick =>
        'WAJIB SUPER PRAKTIS: waktu pembuatan maksimal 10–15 menit dengan maksimal 4 bahan sederhana yang mudah ditemukan di dapur.',
    };
    final avoidClause = avoidNames.isEmpty
        ? ''
        : '\n- JANGAN mengulang atau membuat resep yang mirip dengan daftar berikut: ${avoidNames.join(', ')}.';

    return '''
Hasil scan menunjukkan buah "$fruitNameId" ($fruitId) dengan kondisi "${bucket.labelId}" (keyakinan: $percentageText), yaitu $conditionDesc.

Buatkan 2 ide resep masakan/minuman Indonesia yang kreatif, praktis, dan bervariasi.
PREFERENSI PENGGUNA: $prefInstruction$avoidClause

KEMBALIKAN HANYA JSON VALID dengan schema persis seperti ini:
{
  "fruit": "$fruitId",
  "ripeness_bucket": "${bucket.dbValue}",
  "recipes": [
    {
      "name": "Nama Resep",
      "type": "food",
      "prep_time": "15 menit",
      "difficulty": "Mudah",
      "ingredients": ["bahan 1", "bahan 2"],
      "steps": ["Langkah 1.", "Langkah 2."],
      "safety_notes": null
    }
  ]
}

Aturan wajib:
- "type" hanya boleh "food" atau "drink".
- "ingredients" dan "steps" harus array string tidak kosong.
- Jelaskan alergen yang relevan di safety_notes. Jangan sarankan makan buah busuk atau berjamur.
- Jika ripeness_bucket adalah "unripe", "safety_notes" TIDAK BOLEH null dan harus berisi catatan keamanan pengolahan yang jelas.
''';
  }
}
