import 'dart:async';
import 'package:flutter/material.dart';

import '../controllers/pou_controller.dart';
import '../controllers/inventory_controller.dart';
import '../controllers/sound_controller.dart';

import '../widgets/room/room_bottom_bar.dart';
import '../widgets/shop/medicine_cabinet_dialog.dart';

import '../constants/app_dimensions.dart';

class BathroomScreen extends StatefulWidget {
  final PouController pouController;
  final InventoryController inventoryController;
  final SoundController soundController;

  const BathroomScreen({
    super.key,
    required this.pouController,
    required this.inventoryController,
    required this.soundController,
  });

  @override
  State<BathroomScreen> createState() => _BathroomScreenState();
}

class _BathroomScreenState extends State<BathroomScreen> {
  final List<BubbleData> _bubbles = [];
  bool _showerTransitionInProgress = false;

  @override
  void initState() {
    super.initState();
    widget.pouController.addListener(_handleShowerStateChanged);
    _handleShowerStateChanged();
  }

  void _handleShowerStateChanged() {
    final isTakingShower = widget.pouController.pou?.isTakingShower ?? false;
    unawaited(
      isTakingShower
          ? widget.soundController.startShowerSound()
          : widget.soundController.stopShowerSound(),
    );
  }

  Future<void> _toggleShower() async {
    if (_showerTransitionInProgress) return;

    _showerTransitionInProgress = true;

    try {
      await widget.pouController.switchShowerState(null);
    } finally {
      _showerTransitionInProgress = false;
    }
  }

  @override
  void dispose() {
    widget.pouController.removeListener(_handleShowerStateChanged);
    unawaited(widget.soundController.stopShowerSound());
    super.dispose();
  }

  void _addBubble(Offset globalPosition) {
    // Bubbles are positioned inside this screen, below the upper bar.
    final renderBox = context.findRenderObject() as RenderBox;
    final localPosition = renderBox.globalToLocal(globalPosition);
    final bubblePosition = localPosition + const Offset(15, 15);

    if (_bubbles.isNotEmpty) {
      final lastBubblePos = _bubbles.last.position;
      final distance = (lastBubblePos - bubblePosition).distance;
      if (distance < 25) return;
    }

    final newBubble = BubbleData(
      id: DateTime.now().microsecondsSinceEpoch.toString(),
      position: bubblePosition,
    );

    setState(() {
      _bubbles.add(newBubble);
      unawaited(widget.soundController.playEffect('soap.mp3'));
      if (_bubbles.length == 1) {
        widget.pouController.setBubblesState(true);
      }
    });

    Timer(const Duration(seconds: 10), () {
      if (mounted) {
        setState(() {
          _bubbles.removeWhere((b) => b.id == newBubble.id);
          if (_bubbles.isEmpty) {
            if (widget.pouController.pou?.isTakingShower != true) {
              widget.pouController.setBubblesState(false);
            }
          }
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: widget.pouController,
      builder: (context, _) {
        final isTakingShower = widget.pouController.pou!.isTakingShower;

        return Stack(
          fit: StackFit.expand,
          children: [
            Image.asset(
              'assets/images/screens/bathroom.png',
              fit: BoxFit.cover,
              alignment: Alignment.center,
              filterQuality: FilterQuality.high,
            ),

            if (isTakingShower)
              Positioned.fill(
                child: IgnorePointer(
                  child: Image.asset(
                    'assets/images/student/student_bathtub.png',
                    fit: BoxFit.cover,
                    alignment: Alignment.center,
                    filterQuality: FilterQuality.high,
                  ),
                ),
              ),

            Column(
              children: [
                Expanded(
                  child: DragTarget<String>(
                    onAcceptWithDetails: (details) {},
                    onMove: (details) {
                      if (details.data == 'soap' && !isTakingShower) {
                        _addBubble(details.offset);
                      }
                    },
                    builder: (context, candidateData, rejectedData) {
                      return Center(
                        child: SizedBox(
                          width: 200,
                          height: 300,
                          child: Stack(
                            alignment: Alignment.center,
                            fit: StackFit.expand,
                            children: [
                              if (!isTakingShower)
                                ...widget.pouController.getStudentLayers(),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),

                RoomBottomBar(
                  left: IconButton(
                    onPressed: () {
                      unawaited(_toggleShower());
                    },
                    icon: Image.asset(
                      'assets/icons/room/shower.png',
                      width: 50,
                      height: 50,
                    ),
                  ),
                  center: Draggable<String>(
                    data: 'soap',
                    feedback: Image.asset(
                      'assets/icons/room/soap.png',
                      width: 60,
                      height: 60,
                    ),
                    childWhenDragging: Opacity(
                      opacity: 0.0,
                      child: Padding(
                        padding: const EdgeInsets.all(
                          AppDimensions.iconsPadding,
                        ),
                        child: Image.asset(
                          'assets/icons/room/soap.png',
                          width: 50,
                          height: 50,
                        ),
                      ),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(AppDimensions.iconsPadding),
                      child: Image.asset(
                        'assets/icons/room/soap.png',
                        width: 50,
                        height: 50,
                      ),
                    ),
                  ),
                  right: IconButton(
                    onPressed: () {
                      showDialog(
                        context: context,
                        builder: (context) => MedicineCabinetDialog(
                          pouController: widget.pouController,
                        ), // (lub z context.read jeśli używasz providera)
                      );
                    },
                    icon: Image.asset(
                      'assets/icons/room/first_aid.png',
                      width: 50,
                      height: 50,
                    ),
                  ),
                ),
              ],
            ),

            if (!isTakingShower)
              ..._bubbles.map((bubble) {
                return Positioned(
                  left: bubble.position.dx,
                  top: bubble.position.dy,
                  child: IgnorePointer(
                    child: Image.asset(
                      'assets/icons/bubble.png',
                      width: 30,
                      height: 30,
                    ),
                  ),
                );
              }),
          ],
        );
      },
    );
  }
}

//bubble class
class BubbleData {
  final String id;
  final Offset position;

  BubbleData({required this.id, required this.position});
}
