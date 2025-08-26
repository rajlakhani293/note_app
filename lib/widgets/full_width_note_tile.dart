import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';

class FullWidthNoteTile extends StatefulWidget {
  final Map<String, dynamic> note;
  final DateTime date;
  final bool isDark;
  final String formattedDate;
  final VoidCallback? onTap;
  final VoidCallback? onPin;
  final VoidCallback? onDelete;
  final VoidCallback? onShare;

  const FullWidthNoteTile({
    super.key,
    required this.note,
    required this.date,
    required this.isDark,
    required this.formattedDate,
    this.onTap,
    this.onPin,
    this.onDelete,
    this.onShare,
  });

  @override
  State<FullWidthNoteTile> createState() => _FullWidthNoteTileState();
}

class _FullWidthNoteTileState extends State<FullWidthNoteTile> {
  @override
  Widget build(BuildContext context) {
    return Slidable(
      key: ValueKey(widget.note['title']),
      startActionPane: ActionPane(
        motion: const DrawerMotion(),
        extentRatio: 0.25,
        children: [
          CustomSlidableAction(
            onPressed: (_) => widget.onPin?.call(),
            backgroundColor: Colors.orange,
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(8),
              bottomLeft: Radius.circular(8),
            ),
            child: SizedBox(
              height: 72,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: const [
                  Icon(Icons.push_pin, color: Colors.white, size: 20),
                  SizedBox(height: 2),
                  Text("Pin", style: TextStyle(color: Colors.white, fontSize: 11)),
                ],
              ),
            ),
          ),
        ],
      ),

      endActionPane: ActionPane(
        motion: const DrawerMotion(),
        extentRatio: 0.5,
        children: [
          CustomSlidableAction(
            onPressed: (_) => widget.onShare?.call(),
            backgroundColor: Colors.blue,
            child: SizedBox(
              height: 72,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: const [
                  Icon(Icons.share, color: Colors.white, size: 20),
                  SizedBox(height: 2),
                  Text("Share", style: TextStyle(color: Colors.white, fontSize: 11)),
                ],
              ),
            ),
          ),
          CustomSlidableAction(
            onPressed: (_) => widget.onDelete?.call(),
            backgroundColor: Colors.red,
            borderRadius: const BorderRadius.only(
              topRight: Radius.circular(8),
              bottomRight: Radius.circular(8),
            ),
            padding: EdgeInsets.zero,
            child: Container(
              alignment: Alignment.center,
              constraints:  BoxConstraints(
                minHeight: 60,
                maxHeight: 60,
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: const [
                  Icon(Icons.delete, color: Colors.white, size: 20),
                  SizedBox(height: 2),
                  Text("Delete", style: TextStyle(color: Colors.white, fontSize: 11)),
                ],
              ),
            ),
          ),

        ],
      ),

      child: GestureDetector(
        onTap: widget.onTap,
        child: Container(
          height: 72,
          margin: const EdgeInsets.only(bottom: 10),
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: widget.isDark ? const Color(0xff292929) : Colors.white,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      widget.note['title'],
                      style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '${widget.formattedDate}   ${widget.note['subtitle']?.toString().trim().isNotEmpty == true ? widget.note['subtitle'] : 'No additional text'}',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(color: Colors.grey[600], fontSize: 14),
                    ),
                  ],
                ),
              ),
              if (widget.note['image'] != null) ...[
                const SizedBox(width: 12),
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.asset(
                    widget.note['image'],
                    width: 42,
                    height: 42,
                    fit: BoxFit.cover,
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
