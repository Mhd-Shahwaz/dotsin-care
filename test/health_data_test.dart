import 'package:dotsin_care/data/models/health_data.dart';
import 'package:dotsin_care/data/models/health_status.dart';
import 'package:dotsin_care/data/models/metric_detail.dart';
import 'package:dotsin_care/data/models/organ.dart';
import 'package:flutter/painting.dart';
import 'package:flutter_test/flutter_test.dart';

/// A minimal fixture that exercises the same code paths as the shipped JSON.
Map<String, dynamic> _fixture() => <String, dynamic>{
      'overview': <String, dynamic>{
        'title': 'Phenotype',
        'conditionTitle': 'Health Conditions Overview',
        'bodyCallouts': <dynamic>[
          <String, dynamic>{'text': 'Knee Problems', 'tone': 'bad', 'side': 'left', 'bias': 0.6},
        ],
        'medication': <String, dynamic>{
          'title': 'Dopamine',
          'yAxisLabel': 'Mediation Stats',
          'series': <dynamic>[
            <String, dynamic>{
              'id': 'dopamine',
              'label': 'Dopamine',
              'points': <dynamic>[
                <String, dynamic>{'x': 0, 'y': 78},
                <String, dynamic>{'x': 10, 'y': 92},
              ],
            },
          ],
          'legend': <dynamic>[],
        },
        'dna': <String, dynamic>{'title': 'Score', 'percent': 95},
        'immune': <String, dynamic>{'title': 'Immune', 'score': 30},
      },
      'organs': <dynamic>[
        <String, dynamic>{
          'id': 'heart',
          'name': 'Heart',
          'accent': '#29D06A',
          'score': 76,
          'callouts': <dynamic>[],
          'recommendation': <String, dynamic>{'title': 'Heart', 'bullets': <dynamic>['a', 'b']},
          'strengths': <dynamic>[
            <String, dynamic>{'value': '0.05', 'label': 'HCV Antibody'},
          ],
          'weaknesses': <dynamic>[],
          'riskMetrics': <dynamic>[
            <String, dynamic>{
              'name': 'Mentzer',
              'subtitle': '12.3 - 15.5 secs',
              'value': '16.7',
              'status': 'moderate',
              'detail': 'mentzer',
            },
          ],
        },
      ],
      'metricDetails': <String, dynamic>{
        'mentzer': <String, dynamic>{
          'name': 'Mentzer',
          'value': 36.7,
          'unit': 'mcg/dl',
          'status': 'moderate',
          'min': 0,
          'max': 100,
          'ranges': <dynamic>[
            <String, dynamic>{'color': '#FF5C55', 'value': '< 4.46 mcg/dL', 'name': 'VERY LOW'},
          ],
        },
      },
    };

void main() {
  group('HealthData parsing', () {
    late HealthData data;

    setUp(() => data = HealthData.fromJson(_fixture()));

    test('parses organs and looks them up by id', () {
      expect(data.organs, hasLength(1));
      final Organ heart = data.organById('heart');
      expect(heart.name, 'Heart');
      expect(heart.score, 76);
      expect(heart.accent, const Color(0xFF29D06A));
    });

    test('risk metric links to its detail', () {
      final Organ heart = data.organById('heart');
      expect(heart.riskMetrics.single.detailId, 'mentzer');
      expect(heart.riskMetrics.single.hasDetail, isTrue);
      expect(heart.riskMetrics.single.status, HealthStatus.moderate);
    });

    test('metric detail normalizes value across its range', () {
      final MetricDetail? m = data.metricById('mentzer');
      expect(m, isNotNull);
      expect(m!.normalized, closeTo(0.367, 0.001));
    });

    test('missing organ id falls back to the first organ', () {
      expect(data.organById('does-not-exist').id, 'heart');
    });

    test('unknown metric id returns null', () {
      expect(data.metricById('nope'), isNull);
    });
  });

  group('HealthStatus', () {
    test('maps positivity correctly', () {
      expect(HealthStatus.good.isPositive, isTrue);
      expect(HealthStatus.optimal.isPositive, isTrue);
      expect(HealthStatus.risk.isPositive, isFalse);
      expect(HealthStatus.veryLow.isPositive, isFalse);
    });
  });
}
