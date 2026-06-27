import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/flashcard_provider.dart';
import '../widgets/flashcard_widget.dart';
import '../widgets/manage_card_dialog.dart';

class StudyScreen extends StatelessWidget {
  const StudyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Consumer<FlashcardProvider>(
      builder: (context, provider, child) {
        if (provider.isLoading) {
          return const Scaffold(
            body: Center(
              child: CircularProgressIndicator(),
            ),
          );
        }

        final cards = provider.cards;
        final currentCard = provider.currentCard;

        return Scaffold(
          body: SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const SizedBox(height: 10),
                  // Progress and Header
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Active Study Session',
                            style: theme.textTheme.titleMedium?.copyWith(
                              color: theme.colorScheme.outline,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            cards.isNotEmpty
                                ? 'Card ${provider.currentIndex + 1} of ${cards.length}'
                                : 'No cards available',
                            style: theme.textTheme.headlineSmall?.copyWith(
                              fontWeight: FontWeight.bold,
                              color: theme.colorScheme.onSurface,
                            ),
                          ),
                        ],
                      ),
                      // Quick action to add a card from here too
                      IconButton.filledTonal(
                        onPressed: () {
                          showDialog(
                            context: context,
                            builder: (context) => const ManageCardDialog(),
                          );
                        },
                        icon: const Icon(Icons.add_card),
                        tooltip: 'Quick Add Card',
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),

                  // Deck Linear Progress Indicator
                  if (cards.isNotEmpty)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 24.0),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: LinearProgressIndicator(
                          value: (provider.currentIndex + 1) / cards.length,
                          minHeight: 8,
                          backgroundColor: theme.colorScheme.surfaceVariant,
                          valueColor: AlwaysStoppedAnimation<Color>(theme.colorScheme.primary),
                        ),
                      ),
                    ),

                  // Main Flashcard Viewer
                  if (cards.isEmpty)
                    _buildEmptyState(context, theme)
                  else if (currentCard != null)
                    Column(
                      children: [
                        // The interactive card
                        FlashcardWidget(
                          card: currentCard,
                          isFlipped: provider.isFlipped,
                          onTap: provider.toggleFlip,
                        ),
                        const SizedBox(height: 28),

                        // Visible "Show Answer" / "Show Question" toggle (FR-1.2)
                        ElevatedButton.icon(
                          onPressed: provider.toggleFlip,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: provider.isFlipped
                                ? theme.colorScheme.secondary
                                : theme.colorScheme.primary,
                            foregroundColor: provider.isFlipped
                                ? theme.colorScheme.onSecondary
                                : theme.colorScheme.onPrimary,
                            padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16),
                            ),
                            elevation: 2,
                          ),
                          icon: Icon(
                            provider.isFlipped ? Icons.visibility_off : Icons.visibility,
                          ),
                          label: Text(
                            provider.isFlipped ? 'Show Question' : 'Show Answer',
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              letterSpacing: 0.5,
                            ),
                          ),
                        ),
                        const SizedBox(height: 24),

                        // Navigation cycling controls (FR-1.3)
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            OutlinedButton.icon(
                              onPressed: cards.length > 1 ? provider.previousCard : null,
                              style: OutlinedButton.styleFrom(
                                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(16),
                                ),
                                side: BorderSide(
                                  color: theme.colorScheme.primary.withOpacity(0.5),
                                  width: 1.5,
                                ),
                              ),
                              icon: const Icon(Icons.arrow_back_rounded),
                              label: const Text(
                                'Previous',
                                style: TextStyle(fontWeight: FontWeight.bold),
                              ),
                            ),
                            OutlinedButton.icon(
                              onPressed: cards.length > 1 ? provider.nextCard : null,
                              style: OutlinedButton.styleFrom(
                                padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 14),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(16),
                                ),
                                side: BorderSide(
                                  color: theme.colorScheme.primary.withOpacity(0.5),
                                  width: 1.5,
                                ),
                              ),
                              icon: const Text(
                                'Next',
                                style: TextStyle(fontWeight: FontWeight.bold),
                              ),
                              label: const Icon(Icons.arrow_forward_rounded),
                            ),
                          ],
                        ),
                      ],
                    ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildEmptyState(BuildContext context, ThemeData theme) {
    return Container(
      padding: const EdgeInsets.all(32),
      decoration: BoxDecoration(
        color: theme.colorScheme.surfaceVariant.withOpacity(0.3),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
          color: theme.colorScheme.outline.withOpacity(0.2),
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.library_books_outlined,
            size: 80,
            color: theme.colorScheme.primary.withOpacity(0.6),
          ),
          const SizedBox(height: 24),
          Text(
            'Your Deck is Empty',
            style: theme.textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            'Create custom flashcards to start learning. Add questions, definitions, formulas, or vocabulary terms.',
            textAlign: TextAlign.center,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
              height: 1.5,
            ),
          ),
          const SizedBox(height: 24),
          ElevatedButton.icon(
            onPressed: () {
              showDialog(
                context: context,
                builder: (context) => const ManageCardDialog(),
              );
            },
            style: ElevatedButton.styleFrom(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
            ),
            icon: const Icon(Icons.add),
            label: const Text('Add Your First Card'),
          ),
        ],
      ),
    );
  }
}
