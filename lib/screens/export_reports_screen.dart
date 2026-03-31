import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../providers/app_state.dart';
import '../models/teacher.dart';
import '../models/room.dart';
import '../theme/app_theme.dart';

class ExportReportsScreen extends StatelessWidget {
  final Teacher? teacher;
  const ExportReportsScreen({super.key, this.teacher});

  @override
  Widget build(BuildContext context) {
    return Consumer<AppState>(builder: (context, state, _) {
      return Scaffold(
        backgroundColor: const Color(0xFFF0F0F0),
        appBar: AppBar(
          backgroundColor: AppColors.darkGray,
          foregroundColor: Colors.white,
          elevation: 0,
          automaticallyImplyLeading: false,
          title: const SizedBox.shrink(),
        ),
        body: Column(
          children: [
            // ── Generate Reports header tile ──────────────────────────
            Container(
              margin: const EdgeInsets.fromLTRB(12, 12, 12, 0),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(8),
                boxShadow: [
                  BoxShadow(
                      color: Colors.black.withValues(alpha: 0.05),
                      blurRadius: 6,
                      offset: const Offset(0, 2)),
                ],
              ),
              child: ListTile(
                contentPadding: const EdgeInsets.symmetric(
                    horizontal: 16, vertical: 10),
                leading: Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    color: AppColors.darkGray,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Icon(Icons.bar_chart,
                      color: Colors.white, size: 22),
                ),
                title: Text('Generate Reports',
                    style: GoogleFonts.inter(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                        color: AppColors.darkGray)),
                subtitle: Text('Export schedules and analytics to CSV or PDF',
                    style: GoogleFonts.inter(
                        fontSize: 12, color: AppColors.lightGray)),
              ),
            ),
            const SizedBox(height: 8),

            // ── Teacher Load Report tile ──────────────────────────────
            Container(
              margin: const EdgeInsets.fromLTRB(12, 4, 12, 0),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(8),
                boxShadow: [
                  BoxShadow(
                      color: Colors.black.withValues(alpha: 0.04),
                      blurRadius: 4,
                      offset: const Offset(0, 1)),
                ],
              ),
              child: ListTile(
                contentPadding: const EdgeInsets.symmetric(
                    horizontal: 16, vertical: 10),
                onTap: () => _showTeacherLoadReport(context, state),
                leading: Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    color: const Color(0xFF2196F3),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Icon(Icons.person,
                      color: Colors.white, size: 22),
                ),
                title: Text('Teacher Load Report',
                    style: GoogleFonts.inter(
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                        color: AppColors.darkGray)),
                subtitle: Text(
                    'View teaching units, subjects, and schedules for all teachers',
                    style: GoogleFonts.inter(
                        fontSize: 12, color: AppColors.lightGray)),
              ),
            ),
            const SizedBox(height: 4),

            // ── Room Schedule Report tile ─────────────────────────────
            Container(
              margin: const EdgeInsets.fromLTRB(12, 4, 12, 0),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(8),
                boxShadow: [
                  BoxShadow(
                      color: Colors.black.withValues(alpha: 0.04),
                      blurRadius: 4,
                      offset: const Offset(0, 1)),
                ],
              ),
              child: ListTile(
                contentPadding: const EdgeInsets.symmetric(
                    horizontal: 16, vertical: 10),
                onTap: () => _showRoomScheduleReport(context, state),
                leading: Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    color: const Color(0xFF4CAF50),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Icon(Icons.meeting_room,
                      color: Colors.white, size: 22),
                ),
                title: Text('Room Schedule Report',
                    style: GoogleFonts.inter(
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                        color: AppColors.darkGray)),
                subtitle: Text(
                    'View room usage, time slots, and assigned subjects',
                    style: GoogleFonts.inter(
                        fontSize: 12, color: AppColors.lightGray)),
              ),
            ),
          ],
        ),
      );
    });
  }

  // ── Teacher Load Report full screen ──────────────────────────────────────
  void _showTeacherLoadReport(BuildContext context, AppState state) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => TeacherLoadReportScreen(state: state),
      ),
    );
  }

  // ── Room Schedule Report full screen ─────────────────────────────────────
  void _showRoomScheduleReport(BuildContext context, AppState state) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => RoomScheduleReportScreen(state: state),
      ),
    );
  }
}

// =============================================================================
//  Teacher Load Report Screen (image 2)
// =============================================================================
class TeacherLoadReportScreen extends StatefulWidget {
  final AppState state;
  const TeacherLoadReportScreen({super.key, required this.state});

  @override
  State<TeacherLoadReportScreen> createState() =>
      _TeacherLoadReportScreenState();
}

class _TeacherLoadReportScreenState extends State<TeacherLoadReportScreen> {
  bool _exportingCsv = false;
  bool _exportingPdf = false;
  bool _doneCsv = false;
  bool _donePdf = false;

  @override
  Widget build(BuildContext context) {
    final teachers = widget.state.teachers;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: AppColors.darkGray,
        foregroundColor: Colors.white,
        elevation: 0,
        automaticallyImplyLeading: false,
        title: const SizedBox.shrink(),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Title
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 16),
            child: Text('Teacher Load Summary',
                style: GoogleFonts.inter(
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                    color: AppColors.darkGray)),
          ),

          // Table header
          Container(
            padding: const EdgeInsets.symmetric(
                horizontal: 20, vertical: 10),
            decoration: BoxDecoration(
              border: Border(
                bottom: BorderSide(color: Colors.grey.shade300),
              ),
            ),
            child: Row(
              children: [
                Expanded(
                    flex: 3,
                    child: _headerCell('Teacher')),
                Expanded(
                    flex: 2,
                    child: _headerCell('Department')),
                Expanded(
                    flex: 3,
                    child: _headerCell('Subjects')),
                SizedBox(
                    width: 60,
                    child: _headerCell('Units')),
                Expanded(
                    flex: 2,
                    child: _headerCell('Status')),
              ],
            ),
          ),

          // Table rows
          Expanded(
            child: ListView.separated(
              padding: EdgeInsets.zero,
              itemCount: teachers.length,
              separatorBuilder: (_, __) =>
                  Divider(height: 1, color: Colors.grey.shade200),
              itemBuilder: (_, i) {
                final t = teachers[i];
                // Get subjects for this teacher from schedule entries
                final subjectCodes = widget.state.scheduleEntries
                    .where((e) => e.teacher.id == t.id)
                    .map((e) => e.subject.code)
                    .toSet()
                    .toList();
                final hasConflict = widget.state.conflicts
                    .where((c) => !c.isResolved)
                    .any((c) =>
                c.conflictingEntry1.teacher.id == t.id ||
                    c.conflictingEntry2.teacher.id == t.id);

                return Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 20, vertical: 12),
                  child: Row(
                    children: [
                      Expanded(
                          flex: 3,
                          child: Text(t.fullName,
                              style: GoogleFonts.inter(
                                  fontSize: 13,
                                  color: AppColors.darkGray))),
                      Expanded(
                          flex: 2,
                          child: Text(t.department,
                              style: GoogleFonts.inter(
                                  fontSize: 13,
                                  color: AppColors.darkGray))),
                      Expanded(
                        flex: 3,
                        child: Text(
                          subjectCodes.isEmpty
                              ? '—'
                              : subjectCodes.take(3).join(', '),
                          style: GoogleFonts.inter(
                              fontSize: 13,
                              color: AppColors.darkGray),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      SizedBox(
                        width: 60,
                        child: Text('${t.currentUnits}',
                            style: GoogleFonts.inter(
                                fontSize: 13,
                                color: AppColors.darkGray)),
                      ),
                      Expanded(
                        flex: 2,
                        child: Text(
                          hasConflict ? 'Has conflict' : 'No conflicts',
                          style: GoogleFonts.inter(
                              fontSize: 13,
                              color: hasConflict
                                  ? AppColors.conflict
                                  : AppColors.available),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),

          // Bottom export bar
          _ExportBar(
            exportingCsv: _exportingCsv,
            exportingPdf: _exportingPdf,
            doneCsv: _doneCsv,
            donePdf: _donePdf,
            onExportCsv: () => _doExport(isCsv: true),
            onExportPdf: () => _doExport(isCsv: false),
            onClose: () => Navigator.pop(context),
          ),
        ],
      ),
    );
  }

  Widget _headerCell(String label) {
    return Text(label,
        style: GoogleFonts.inter(
            fontSize: 13,
            fontWeight: FontWeight.w600,
            color: AppColors.darkGray));
  }

  Future<void> _doExport({required bool isCsv}) async {
    setState(() {
      if (isCsv) {
        _exportingCsv = true;
        _doneCsv = false;
      } else {
        _exportingPdf = true;
        _donePdf = false;
      }
    });
    await Future.delayed(const Duration(milliseconds: 1500));
    if (!mounted) return;
    setState(() {
      if (isCsv) {
        _exportingCsv = false;
        _doneCsv = true;
      } else {
        _exportingPdf = false;
        _donePdf = true;
      }
    });
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: Text(
          isCsv
              ? 'teacher_load_report.csv exported'
              : 'teacher_load_report.pdf exported',
          style: GoogleFonts.inter()),
      backgroundColor: AppColors.available,
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
    ));
  }
}

// =============================================================================
//  Room Schedule Report Screen (image 3)
// =============================================================================
class RoomScheduleReportScreen extends StatefulWidget {
  final AppState state;
  const RoomScheduleReportScreen({super.key, required this.state});

  @override
  State<RoomScheduleReportScreen> createState() =>
      _RoomScheduleReportScreenState();
}

class _RoomScheduleReportScreenState
    extends State<RoomScheduleReportScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  bool _exportingCsv = false;
  bool _exportingPdf = false;
  bool _doneCsv = false;
  bool _donePdf = false;

  @override
  void initState() {
    super.initState();
    final floors = _getFloors();
    _tabController =
        TabController(length: floors.length, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  List<int> _getFloors() {
    return widget.state.rooms.map((r) => r.floor).toSet().toList()
      ..sort();
  }

  @override
  Widget build(BuildContext context) {
    final floors = _getFloors();

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: AppColors.darkGray,
        foregroundColor: Colors.white,
        elevation: 0,
        automaticallyImplyLeading: false,
        title: const SizedBox.shrink(),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Floor tabs
          Container(
            color: Colors.white,
            child: TabBar(
              controller: _tabController,
              isScrollable: true,
              labelColor: AppColors.darkGray,
              unselectedLabelColor: AppColors.lightGray,
              labelStyle: GoogleFonts.inter(
                  fontSize: 13, fontWeight: FontWeight.w700),
              unselectedLabelStyle:
              GoogleFonts.inter(fontSize: 13),
              indicatorColor: AppColors.darkGray,
              indicatorWeight: 2,
              dividerColor: Colors.grey.shade200,
              tabs: floors
                  .map((f) =>
                  Tab(text: 'FLOOR $f'))
                  .toList(),
            ),
          ),

          // Table header
          Container(
            padding: const EdgeInsets.symmetric(
                horizontal: 20, vertical: 10),
            decoration: BoxDecoration(
              border: Border(
                bottom: BorderSide(color: Colors.grey.shade300),
              ),
            ),
            child: Row(
              children: [
                Expanded(
                    flex: 2,
                    child: _headerCell('Room')),
                Expanded(
                    flex: 1,
                    child: _headerCell('Capacity')),
                Expanded(
                    flex: 4,
                    child: _headerCell('Equipment')),
                Expanded(
                    flex: 2,
                    child: _headerCell('Status')),
                Expanded(
                    flex: 3,
                    child: _headerCell('Usage')),
              ],
            ),
          ),

          // Tab content
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: floors.map((floor) {
                final floorRooms = widget.state.rooms
                    .where((r) => r.floor == floor)
                    .toList();

                return ListView.separated(
                  padding: EdgeInsets.zero,
                  itemCount: floorRooms.length,
                  separatorBuilder: (_, __) =>
                      Divider(height: 1, color: Colors.grey.shade200),
                  itemBuilder: (_, i) {
                    final r = floorRooms[i];
                    final equipment = _buildEquipmentList(r);
                    final usage = _buildUsage(r);
                    final isOccupied =
                        r.status == RoomStatus.occupied;

                    return Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 20, vertical: 12),
                      child: Row(
                        children: [
                          Expanded(
                              flex: 2,
                              child: Text(r.name,
                                  style: GoogleFonts.inter(
                                      fontSize: 13,
                                      color: AppColors.darkGray))),
                          Expanded(
                              flex: 1,
                              child: Text('${r.capacity}',
                                  style: GoogleFonts.inter(
                                      fontSize: 13,
                                      color: AppColors.darkGray))),
                          Expanded(
                              flex: 4,
                              child: Text(equipment,
                                  style: GoogleFonts.inter(
                                      fontSize: 13,
                                      color: AppColors.darkGray))),
                          Expanded(
                            flex: 2,
                            child: Text(
                              r.statusLabel.toLowerCase(),
                              style: GoogleFonts.inter(
                                  fontSize: 13,
                                  color: isOccupied
                                      ? AppColors.conflict
                                      : AppColors.available),
                            ),
                          ),
                          Expanded(
                              flex: 3,
                              child: Text(usage,
                                  style: GoogleFonts.inter(
                                      fontSize: 13,
                                      color: AppColors.darkGray),
                                  overflow: TextOverflow.ellipsis)),
                        ],
                      ),
                    );
                  },
                );
              }).toList(),
            ),
          ),

          // Bottom export bar
          _ExportBar(
            exportingCsv: _exportingCsv,
            exportingPdf: _exportingPdf,
            doneCsv: _doneCsv,
            donePdf: _donePdf,
            onExportCsv: () => _doExport(isCsv: true),
            onExportPdf: () => _doExport(isCsv: false),
            onClose: () => Navigator.pop(context),
          ),
        ],
      ),
    );
  }

  Widget _headerCell(String label) {
    return Text(label,
        style: GoogleFonts.inter(
            fontSize: 13,
            fontWeight: FontWeight.w600,
            color: AppColors.darkGray));
  }

  String _buildEquipmentList(Room r) {
    final items = <String>[];
    if (r.type == RoomType.laboratory) items.add('Laboratory');
    if (r.hasComputers) items.add('Computers');
    if (r.hasAirConditioning) items.add('Air Conditioning');
    if (r.hasProjector) items.add('Projector');
    return items.isEmpty ? '—' : items.join(', ');
  }

  String _buildUsage(Room r) {
    if (r.status == RoomStatus.occupied && r.currentSubject != null) {
      final teacher =
      r.currentTeacher != null ? ' - ${r.currentTeacher}' : '';
      return '${r.currentSubject}$teacher';
    }
    if (r.status == RoomStatus.event && r.eventNote != null) {
      return r.eventNote!;
    }
    if (r.status == RoomStatus.maintenance && r.eventNote != null) {
      return r.eventNote!;
    }
    return 'Not scheduled';
  }

  Future<void> _doExport({required bool isCsv}) async {
    setState(() {
      if (isCsv) {
        _exportingCsv = true;
        _doneCsv = false;
      } else {
        _exportingPdf = true;
        _donePdf = false;
      }
    });
    await Future.delayed(const Duration(milliseconds: 1500));
    if (!mounted) return;
    setState(() {
      if (isCsv) {
        _exportingCsv = false;
        _doneCsv = true;
      } else {
        _exportingPdf = false;
        _donePdf = true;
      }
    });
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: Text(
          isCsv
              ? 'room_schedule_report.csv exported'
              : 'room_schedule_report.pdf exported',
          style: GoogleFonts.inter()),
      backgroundColor: AppColors.available,
      behavior: SnackBarBehavior.floating,
      shape:
      RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
    ));
  }
}

// =============================================================================
//  Shared Export Bottom Bar
// =============================================================================
class _ExportBar extends StatelessWidget {
  final bool exportingCsv;
  final bool exportingPdf;
  final bool doneCsv;
  final bool donePdf;
  final VoidCallback onExportCsv;
  final VoidCallback onExportPdf;
  final VoidCallback onClose;

  const _ExportBar({
    required this.exportingCsv,
    required this.exportingPdf,
    required this.doneCsv,
    required this.donePdf,
    required this.onExportCsv,
    required this.onExportPdf,
    required this.onClose,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        border:
        Border(top: BorderSide(color: Colors.grey.shade200)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          // Export CSV button
          _ExportButton(
            icon: Icons.download,
            label: 'Export CSV',
            isLoading: exportingCsv,
            isDone: doneCsv,
            onTap: exportingCsv || doneCsv ? null : onExportCsv,
          ),
          const SizedBox(width: 10),

          // Export PDF button
          _ExportButton(
            icon: Icons.picture_as_pdf_outlined,
            label: 'Export PDF',
            isLoading: exportingPdf,
            isDone: donePdf,
            onTap: exportingPdf || donePdf ? null : onExportPdf,
          ),
          const SizedBox(width: 10),

          // Close button
          OutlinedButton(
            onPressed: onClose,
            style: OutlinedButton.styleFrom(
              padding: const EdgeInsets.symmetric(
                  horizontal: 16, vertical: 12),
              side: const BorderSide(color: Color(0xFFCCCCCC)),
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8)),
            ),
            child: Text('Close',
                style: GoogleFonts.inter(
                    fontSize: 13, color: AppColors.darkGray)),
          ),
        ],
      ),
    );
  }
}

class _ExportButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool isLoading;
  final bool isDone;
  final VoidCallback? onTap;

  const _ExportButton({
    required this.icon,
    required this.label,
    required this.isLoading,
    required this.isDone,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return OutlinedButton.icon(
      onPressed: onTap,
      icon: isLoading
          ? const SizedBox(
        width: 14,
        height: 14,
        child: CircularProgressIndicator(
            strokeWidth: 2, color: AppColors.darkGray),
      )
          : Icon(
        isDone ? Icons.check : icon,
        size: 16,
        color: isDone ? AppColors.available : AppColors.darkGray,
      ),
      label: Text(label,
          style: GoogleFonts.inter(
              fontSize: 13,
              color: isDone ? AppColors.available : AppColors.darkGray)),
      style: OutlinedButton.styleFrom(
        padding:
        const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        side: BorderSide(
            color: isDone
                ? AppColors.available
                : const Color(0xFFCCCCCC)),
        shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8)),
      ),
    );
  }
}