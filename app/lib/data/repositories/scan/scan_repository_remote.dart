// Copyright 2026 Christian Delicaat. All rights reserved.

import 'dart:typed_data';

import 'package:app/data/repositories/scan/scan_repository.dart';
import 'package:app/data/services/local/remote_data_service.dart';
import 'package:app/data/services/local/scan_quota.dart';
import 'package:app/domain/models/scan/scan_match.dart';
import 'package:app/tmp/shared/models/tcg.dart';
import 'package:app/utils/result.dart';

/// Scans go to the API, which has Magic Sorter recognize them and finds the card. At most
/// [ScanQuota.perDay] a day: each scan the server answers counts, found or not; one that doesn't
/// reach it doesn't.
class ScanRepositoryRemote implements ScanRepository {
  ScanRepositoryRemote({required this._remoteDataService});

  final RemoteDataService _remoteDataService;
  final _quota = ScanQuota();

  @override
  Future<Result<ScanMatch>> scan(Tcg game, Uint8List jpeg) async {
    if (!game.canScan) return const Result.error(ScanException(ScanFailure.unsupported));
    if (!await _quota.canScan()) return const Result.error(ScanException(ScanFailure.limitReached));
    try {
      final match = await _remoteDataService.scanCard(game, jpeg);
      await _quota.use();
      return Result.ok(match);
    } on ScanException catch (error) {
      if (error.failure != ScanFailure.unavailable && error.failure != ScanFailure.unsupported) {
        await _quota.use();
      }
      return Result.error(error);
    } on Exception {
      return const Result.error(ScanException(ScanFailure.unavailable));
    }
  }
}
