import 'package:flutter/material.dart';
import 'package:flutter_tex/flutter_tex.dart';
import 'package:get/get.dart';
import '../../../core/theme/app_colors.dart';
import '../controllers/bookmarked_questions_controller.dart';
class QuestionOptionsWidget extends GetView<BookmarkedQuestionsController> {
  const QuestionOptionsWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final question = controller.question;

    return Padding(
      padding: const EdgeInsets.fromLTRB(32, 24, 32, 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          /// Question label
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: BoxDecoration(
              color: AppColors.primary.withOpacity(0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              'Question ${question.number}',
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: AppColors.primary,
              ),
            ),
          ),

          const SizedBox(height: 12),

          /// Render LaTeX if available
          if (controller.isLatex(question.questionHtml ?? ""))
            texText(
              question.questionHtml ?? "",
              fontSize: 14,
            ),

          /// Render normal question widget
          _buildQuestionWidget(question, controller),

        ],
      ),
    );
  }



  Widget _buildQuestionWidget(Question question,BookmarkedQuestionsController controller) {
    switch (question.type) {
      case QuestionType.mcqSingle:
        return _buildMCQSingle(question,controller);
      case QuestionType.mcqMultiple:
        return _buildMCQMultiple(question,controller);
      case QuestionType.matchTheFollowing:
        return _buildMAQ(question,controller);
      case QuestionType.numerical:
        return _buildNumerical(question,controller);
      case QuestionType.trueFalse:
        return _buildTrueFalse(question,controller);
      case QuestionType.singleDropdown:
        return _buildSingleDropdown(question);
      case QuestionType.multiDropdown:
        return _buildMultiDropdown(question);
      case QuestionType.textType:
        return _buildTextType(question);
      case QuestionType.subjective:
        return _buildSubjective(question,controller);
    }
  }

  // MCQ - Single Answer
  Widget _buildMCQSingle(Question question,BookmarkedQuestionsController controller) {
    return TeXView(style: const TeXViewStyle(
      backgroundColor: Colors.transparent, padding: TeXViewPadding.all(0),),
      child: TeXViewColumn(children: [
        TeXViewDocument(question.questionHtml ?? "", style: TeXViewStyle.fromCSS(
          'font-size:14px; margin-bottom:16px;',),),
        ...question.options.asMap().entries.map((entry) {
          final index = entry.key;
          final option = entry.value;
          final label = String.fromCharCode(65 + index); // A, B, C, D
          final isSelected = false;
          return TeXViewInkWell(
            id: 'option_$index',
            // onTap: (_) => controller.selectAnswer(label),
            child: TeXViewDocument(
              '''
      <div style="display:flex; align-items:flex-start; gap:12px;">
        
        <!-- LABEL CIRCLE -->
        <div style="
          width:24px;
          height:24px;
          border-radius:50%;
          display:flex;
          align-items:center;
          justify-content:center;
          font-size:10px;
          font-weight:700;
          color:${isSelected ? '#ffffff' : '#374151'};
          background-color:${isSelected ? '#2563eb' : '#d1d5db'};
          flex-shrink:0;
        ">
          $label
        </div>

        <!-- OPTION TEXT -->
        <div style="
          flex:1;
          font-size:14px;
          font-weight:${isSelected ? '600' : '500'};
        ">
          $option
        </div>

      </div>
      ''',
              style: TeXViewStyle.fromCSS(
                  '''
        padding:12px;
        margin-bottom:8px;
        border-radius:8px;
        cursor:pointer;
        border:${isSelected ? '2px solid #2563eb' : '1px solid #e5e7eb'};
        background-color:${isSelected ? '#eff6ff' : 'transparent'};
        transition: all 0.2s ease;
        '''
              ),
            ),
          );
        }),
      ],),);
    // :  Column(
    //   crossAxisAlignment: CrossAxisAlignment.start,
    //   children: question.options
    //       .map((option) => _buildOption(
    //     controller: controller,
    //     label: String.fromCharCode(65 + question.options.indexOf(option)),
    //     text: option,
    //     isSelected: question.selectedAnswer == option,
    //     onTap: () => controller.selectAnswer(option),
    //   )).toList(),
    // );
  }


  // MCQ - Multiple Answer
  Widget _buildMCQMultiple(Question question,BookmarkedQuestionsController controller) {
    return controller.isLatex(question.questionHtml ?? "") ? TeXView(
      style: const TeXViewStyle(
        backgroundColor: Colors.transparent,
        padding: TeXViewPadding.all(0),
      ),
      child: TeXViewColumn(
        children: [
          TeXViewDocument( question.questionHtml ?? "", style: TeXViewStyle.fromCSS( 'font-size:14px; margin-bottom:16px;', ), ),
          ...question.options.asMap().entries.map((entry) {
            final index = entry.key;
            final option = entry.value;
            final isSelected = false;

            return TeXViewInkWell(
              id: 'multi_$index',
              child: TeXViewDocument(
                option,
                style: TeXViewStyle.fromCSS(
                  '''
                padding:12px;
                margin-bottom:8px;
                border-radius:8px;
                cursor:pointer;
                border:${'1px solid #e5e7eb'};
                font-size:14px;
                ''',
                ),
              ),
            );
          }),
        ],
      ),
    ) : Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.all(12),
          margin: const EdgeInsets.only(bottom: 16),
          decoration: BoxDecoration(
            color: const Color(0xFFF59E0B).withOpacity(0.1),
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: const Color(0xFFF59E0B).withOpacity(0.3)),
          ),
          child: Row(
            children: const [
              Icon(Icons.info_outline, color: Color(0xFFF59E0B), size: 18),
              SizedBox(width: 8),
              Text(
                'Select all correct answers',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFFF59E0B),
                ),
              ),
            ],
          ),
        ),
        ...question.options
            .map((option) => _buildMultiOption(
          controller: controller,
          label: String.fromCharCode(65 + question.options.indexOf(option)),
          text: option,
          isSelected: question.selectedAnswers?.contains(option) ?? false,
          onTap: () => {},
        )),
      ],
    );
  }

  Widget _buildMultiOption({
    required String label,
    required String text,
    required bool isSelected,
    required VoidCallback onTap,
    required BookmarkedQuestionsController controller
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 6),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(12),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: isSelected
                  ? AppColors.primary.withOpacity(0.08)
                  : Colors.grey.shade50,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: isSelected ? AppColors.primary : Colors.grey.shade300,
                width: isSelected ? 2 : 1,
              ),
            ),
            child: Row(
              children: [
                Container(
                  width: 24,
                  height: 24,
                  decoration: BoxDecoration(
                    color: isSelected ? AppColors.primary : Colors.grey.shade300,
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Center(
                    child: Text(
                      label,
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color: isSelected ? Colors.white : Colors.grey.shade700,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Obx(() => Text(
                    text,
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
                      color: AppColors.textPrimary,
                    ),
                  )),
                ),
                if (isSelected)
                  Icon(
                    Icons.check_box_rounded,
                    color: AppColors.primary,
                    size: 24,
                  )
                else
                  Icon(
                    Icons.check_box_outline_blank_rounded,
                    color: Colors.grey.shade400,
                    size: 24,
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildMAQ(
      Question question,
      BookmarkedQuestionsController controller,
      ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Instruction
        Container(
          padding: const EdgeInsets.all(12),
          margin: const EdgeInsets.only(bottom: 16),
          decoration: BoxDecoration(
            color: AppColors.primary.withOpacity(0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Row(
            children: const [
              Icon(Icons.compare_arrows_rounded,
                  color: AppColors.primary, size: 18),
              SizedBox(width: 8),
              Text(
                'Match the following',
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: AppColors.primary,
                ),
              ),
            ],
          ),
        ),
        // Wrap(
        //   spacing: 16,
        //   children: question.matchPairs!.map((pair) {
        //     final selectedValue = question.matchAnswers?[pair.left];
        //
        //     return Container(
        //       margin: const EdgeInsets.only(bottom: 12),
        //       padding: const EdgeInsets.all(12),
        //       decoration: BoxDecoration(
        //         color: Colors.grey.shade50,
        //         borderRadius: BorderRadius.circular(12),
        //         border: Border.all(color: Colors.grey.shade300),
        //       ),
        //       child: Column(
        //
        //         crossAxisAlignment: CrossAxisAlignment.start,
        //         children: [
        //           // LEFT ITEM
        //           Text(
        //             pair.left,
        //             style: TextStyle(
        //               fontSize: 14,
        //               fontWeight: FontWeight.w600,
        //             ),
        //           ),
        //           const SizedBox(height: 12),
        //
        //           // RIGHT OPTIONS (Chips)
        //           Wrap(
        //             spacing: 8,
        //             runSpacing: 8,
        //             children: pair.rightOptions.map((option) {
        //               final isSelected = selectedValue == option;
        //               return ChoiceChip(
        //                 label: Text(
        //                   option,
        //                   style: TextStyle(
        //                     fontSize: 14 - 1,
        //                     color:
        //                     isSelected ? Colors.white : AppColors.textPrimary,
        //                   ),
        //                 ),
        //                 selected: isSelected,
        //                 selectedColor: AppColors.primary,
        //                 backgroundColor: Colors.grey.shade200,
        //                 onSelected: (_) {
        //                 },
        //               );
        //             }).toList(),
        //           ),
        //         ],
        //       ),
        //     );
        //   }).toList(),
        // )

        // ...question.matchPairs!.map((pair) {
        //   final selectedValue = question.matchAnswers?[pair.left];
        //
        //   return Container(
        //     margin: const EdgeInsets.only(bottom: 12),
        //     padding: const EdgeInsets.all(12),
        //     decoration: BoxDecoration(
        //       color: Colors.grey.shade50,
        //       borderRadius: BorderRadius.circular(12),
        //       border: Border.all(color: Colors.grey.shade300),
        //     ),
        //     child: Column(
        //
        //       crossAxisAlignment: CrossAxisAlignment.start,
        //       children: [
        //         // LEFT ITEM
        //         Text(
        //           pair.left,
        //           style: TextStyle(
        //             fontSize: 14,
        //             fontWeight: FontWeight.w600,
        //           ),
        //         ),
        //         const SizedBox(height: 12),
        //
        //         // RIGHT OPTIONS (Chips)
        //         Wrap(
        //           spacing: 8,
        //           runSpacing: 8,
        //           children: pair.rightOptions.map((option) {
        //             final isSelected = selectedValue == option;
        //
        //             return ChoiceChip(
        //               label: Text(
        //                 option,
        //                 style: TextStyle(
        //                   fontSize: 14 - 1,
        //                   color:
        //                   isSelected ? Colors.white : AppColors.textPrimary,
        //                 ),
        //               ),
        //               selected: isSelected,
        //               selectedColor: AppColors.primary,
        //               backgroundColor: Colors.grey.shade200,
        //               onSelected: (_) {
        //                 controller.selectMatch(pair.left, option);
        //               },
        //             );
        //           }).toList(),
        //         ),
        //       ],
        //     ),
        //   );
        // }),
      ],
    );
  }


  // Numerical Answer
  Widget _buildNumerical(Question question,BookmarkedQuestionsController controller) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TeXView(child:  TeXViewColumn(
            children: [
              TeXViewDocument(question.questionHtml ?? "", style: TeXViewStyle.fromCSS(
                'font-size:14px; margin-bottom:16px;',),),
              // TeXViewDocument("Enter numerical value${question.minRange != null ? " (Range: ${question.minRange} - ${question.maxRange})" : ""}", style: TeXViewStyle.fromCSS(
              //   'font-size:${controller
              //       .getQuestionFontSize()}px; margin-bottom:16px;',),),
            ]
        ),
          // controller.isLatex(question.questionHtml ?? "") ? TeXView(child:  TeXViewColumn(
          //     children: [
          //       TeXViewDocument(question.questionHtml ?? "", style: TeXViewStyle.fromCSS(
          //         'font-size:${controller
          //             .getQuestionFontSize()}px; margin-bottom:16px;',),),
          //       // TeXViewDocument("Enter numerical value${question.minRange != null ? " (Range: ${question.minRange} - ${question.maxRange})" : ""}", style: TeXViewStyle.fromCSS(
          //       //   'font-size:${controller
          //       //       .getQuestionFontSize()}px; margin-bottom:16px;',),),
          //     ]
          // ),) : Column(
          //   children: [
          //
          //     Text(
          //       question.questionHtml ?? "",
          //       style: TextStyle(
          //         fontSize: controller.getQuestionFontSize(),
          //         height: 1.6,
          //         color: AppColors.textPrimary,
          //         fontWeight: FontWeight.w500,
          //       ),
          //     ),
          //     SizedBox(height: 20,),
          //     // Text(
          //     //   'Enter numerical value${question.minRange != null ? " (Range: ${question.minRange} - ${question.maxRange})" : ""}',
          //     //   style: const TextStyle(
          //     //     fontSize: 12,
          //     //     fontWeight: FontWeight.w600,
          //     //     color: Color(0xFF10B981),
          //     //   ),
          //     // ),
          //   ],
        ),
      ],
    );
  }

  // True/False
  Widget _buildTrueFalse(Question question,  BookmarkedQuestionsController controller
      ) {
    return Row(
      children: question.options.map((option) {
        final isTrue = option == 'True';
        final isSelected = question.selectedAnswer == option;
        return Expanded(
          child: Container(
            margin: EdgeInsets.only(right: isTrue ? 12 : 0),
            child: Material(
              color: Colors.transparent,
              child: InkWell(
                borderRadius: BorderRadius.circular(12),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    color: isSelected
                        ? (isTrue ? const Color(0xFF10B981) : const Color(0xFFEF4444))
                        : Colors.grey.shade50,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: isSelected
                          ? (isTrue ? const Color(0xFF10B981) : const Color(0xFFEF4444))
                          : Colors.grey.shade300,
                      width: 2,
                    ),
                  ),
                  child: Column(
                    children: [
                      Icon(
                        isTrue ? Icons.check_circle_rounded : Icons.cancel_rounded,
                        size: 48,
                        color: isSelected ? Colors.white : Colors.grey.shade400,
                      ),
                      const SizedBox(height: 12),
                      Obx(() => Text(
                        option,
                        style: TextStyle(
                          fontSize: 14 + 2,
                          fontWeight: FontWeight.w700,
                          color: isSelected ? Colors.white : AppColors.textPrimary,
                        ),
                      )),
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      }).toList(),
    );
  }

  // Single Dropdown
  Widget _buildSingleDropdown(Question question) {
    return GetBuilder<BookmarkedQuestionsController>(
      builder: (controller) {
        return Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.grey.shade50,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.grey.shade300),
          ),
          child: DropdownButtonFormField<String>(
            value: question.selectedAnswer,
            decoration: const InputDecoration(
              labelText: 'Select your answer',
              border: OutlineInputBorder(),
              contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            ),
            items: question.options.map((option) {
              return DropdownMenuItem(
                value: option,
                child: Obx(() => Text(
                  option,
                  style: TextStyle(fontSize: 14),
                )),
              );
            }).toList(),
            onChanged: (value) {
              if (value != null) {
              }
            },
          ),
        );
      },
    );
  }

  // Multi Dropdown
  Widget _buildMultiDropdown(Question question) {
    return GetBuilder<BookmarkedQuestionsController>(
      builder: (controller) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              margin: const EdgeInsets.only(bottom: 16),
              decoration: BoxDecoration(
                color: AppColors.primary.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: AppColors.primary.withOpacity(0.3)),
              ),
              child: Row(
                children: const [
                  Icon(Icons.checklist_rounded, color: AppColors.primary, size: 18),
                  SizedBox(width: 8),
                  Text(
                    'Select multiple options from dropdown',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: AppColors.primary,
                    ),
                  ),
                ],
              ),
            ),
            ...question.options.map((option) {
              final isSelected = question.selectedAnswers?.contains(option) ?? false;
              return CheckboxListTile(
                title: Obx(() => Text(
                  option,
                  style: TextStyle(fontSize: 14),
                )),
                value: isSelected,
                onChanged: (value) => {},
                activeColor: AppColors.primary,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                tileColor: Colors.grey.shade50,
                contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
              );
            }),
          ],
        );
      },
    );
  }

  // Text Type
  Widget _buildTextType(Question question) {
    return GetBuilder<BookmarkedQuestionsController>(
      builder: (controller) {

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            controller.isLatex(question.questionHtml ?? "") ? TeXView(
              child:  TeXViewColumn(
                  children: [
                    TeXViewDocument(question.questionHtml ?? "", style: TeXViewStyle.fromCSS(
                      'font-size:14px; margin-bottom:16px;',),),
                    // TeXViewDocument("Enter numerical value${question.minRange != null ? " (Range: ${question.minRange} - ${question.maxRange})" : ""}", style: TeXViewStyle.fromCSS(
                    //   'font-size:${controller
                    //       .getQuestionFontSize()}px; margin-bottom:16px;',),),
                  ]
              ),) : Column(
              children: [
                Text(
                  question.questionHtml ?? "",
                  style: TextStyle(
                    fontSize: 14,
                    height: 1.6,
                    color: AppColors.textPrimary,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                // Text(
                //   'Enter numerical value${question.minRange != null ? " (Range: ${question.minRange} - ${question.maxRange})" : ""}',
                //   style: const TextStyle(
                //     fontSize: 12,
                //     fontWeight: FontWeight.w600,
                //     color: Color(0xFF10B981),
                //   ),
                // ),
              ],
            ),
          ],
        );
      },
    );
  }

  // Subjective
  Widget _buildSubjective(Question question,BookmarkedQuestionsController controller) {
    return GetBuilder<BookmarkedQuestionsController>(
      id: 'question',
      builder: (_) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              margin: const EdgeInsets.only(bottom: 16),
              decoration: BoxDecoration(
                color: const Color(0xFF8B5CF6).withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: const Color(0xFF8B5CF6).withOpacity(0.3)),
              ),
              child: Row(
                children: const [
                  Icon(Icons.edit_note_rounded, color: Color(0xFF8B5CF6), size: 18),
                  SizedBox(width: 8),
                  Text(
                    'Write detailed answer',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF8B5CF6),
                    ),
                  ),
                ],
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildOption({
    required String label,
    required String text,
    required bool isSelected,
    required VoidCallback onTap,
    required BookmarkedQuestionsController controller
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(12),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: isSelected
                  ? AppColors.primary.withOpacity(0.08)
                  : Colors.grey.shade50,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: isSelected ? AppColors.primary : Colors.grey.shade300,
                width: isSelected ? 2 : 1,
              ),
            ),
            child: Row(
              children: [
                Container(
                  width: 24,
                  height: 24,
                  decoration: BoxDecoration(
                    color: isSelected ? AppColors.primary : Colors.grey.shade300,
                    shape: BoxShape.circle,
                  ),
                  child: Center(
                    child: Text(
                      label,
                      style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.w700,
                        color: isSelected ? Colors.white : Colors.grey.shade700,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Obx(() => Text(
                    text,
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
                      color: AppColors.textPrimary,
                    ),
                  )),
                ),
                if (isSelected)
                  Icon(
                    Icons.check_circle_rounded,
                    color: AppColors.primary,
                    size: 24,
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget texText(
      String text, {
        required double fontSize,
        String extraCss = '',
      }) {
    return TeXView(
      style: const TeXViewStyle(
        backgroundColor: Colors.transparent,
        padding: TeXViewPadding.all(0),
      ),
      child: TeXViewColumn(
        children: [
          TeXViewDocument(
            text,
            style: TeXViewStyle.fromCSS(
              '''
            font-size:${fontSize}px;
            $extraCss
            ''',
            ),
          ),
        ],
      ),
    );
  }



}