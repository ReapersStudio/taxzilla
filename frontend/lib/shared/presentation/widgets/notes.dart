import 'package:flutter/material.dart';
import 'package:flutter_kit/util/types/text_field_state.dart';
import 'package:extension_kit/extension_kit.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/organizations/domain/entities/name.dart';
import 'package:taxzilla_app/shared/domain/entities/note.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:taxzilla_app/shared/presentation/widgets/inputs/labeled_text_field.dart';
import 'package:taxzilla_app/shared/presentation/widgets/no_content_message.dart';
import 'package:taxzilla_app/shared/presentation/widgets/profile_picture.dart';
import 'package:taxzilla_app/shared/presentation/widgets/section_title.dart';

class Notes extends StatelessWidget {
  final String? title;
  final TextFieldState noteState;
  final Function() onAddNote;
  final List<Note> notes;
  final bool isAddingNote;

  const Notes({
    super.key,
    required this.title,
    required this.noteState,
    required this.onAddNote,
    required this.notes,
    required this.isAddingNote,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SectionTitle(
          title: title ?? TrConstants.notes.tr,
        ),
        12.vspace,
        Padding(
          padding: 12.horizontalPadding,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                width: context.width,
                child: LabeledTextField(
                  showLabelName: false,
                  fieldHintText: TrConstants.addNote.tr,
                  textFieldState: noteState,
                  textInputAction: TextInputAction.send,
                  onFieldSubmitted: (_) => onAddNote(),
                  maxLines: 5,
                  minLines: 1,
                  suffixIcon: IconButton(
                    onPressed: onAddNote,
                    icon: isAddingNote
                        ? const SizedBox(
                            height: 16,
                            width: 16,
                            child: Center(child: CircularProgressIndicator()))
                        : const Icon(Icons.send),
                  ),
                ),
              ),
              16.vspace,
              if (notes.isNotEmpty)
                ListView.builder(
                  physics: const NeverScrollableScrollPhysics(),
                  shrinkWrap: true,
                  reverse: true,
                  itemCount: notes.length,
                  itemBuilder: (context, index) {
                    return Card(
                      margin: 8.allPadding,
                      child: Padding(
                        padding: 8.allPadding,
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            ProfilePicture.small(
                              image: notes[index].by?.profilePicture,
                            ),
                            16.hspace,
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Text(
                                    notes[index].by?.name.fullName ?? '',
                                    style: Get.textTheme.titleMedium?.copyWith(
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  4.vspace,
                                  Text(
                                    '${notes[index].on?.toLocal().toDDMMMYYYY ?? ''}, ${notes[index].on?.toLocal().toHrMin12HrWithPeriod ?? ''}',
                                    style: Get.textTheme.labelSmall,
                                  ),
                                  8.vspace,
                                  Text(notes[index].note ?? ''),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                )
              else
                const Center(
                  child: NoContentMessage(
                    title: 'No Notes found',
                    showBackButton: false,
                  ),
                )
            ],
          ),
        ),
      ],
    );
  }
}
