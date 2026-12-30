import 'package:flutter/material.dart';

import '../models/pet.dart';
import '../state/pawplan_state.dart';

class PetsScreen extends StatelessWidget {
  final PawPlanState state;

  const PetsScreen({super.key, required this.state});

  Future<void> _showPetForm(BuildContext context, {Pet? existing}) async {
    final nameController = TextEditingController(text: existing?.name ?? '');
    final breedController = TextEditingController(text: existing?.breed ?? '');
    final ageController = TextEditingController(
      text: existing != null ? '${existing.ageMonths}' : '12',
    );
    final weightController = TextEditingController(
      text: existing != null ? '${existing.weightKg}' : '10.0',
    );
    String species = existing?.species ?? 'Dog';

    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (sheetContext) {
        return StatefulBuilder(
          builder: (context, setModalState) {
            return Padding(
              padding: EdgeInsets.only(
                left: 20,
                right: 20,
                top: 20,
                bottom: MediaQuery.of(context).viewInsets.bottom + 20,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    existing == null ? 'Add Pet Profile' : 'Edit Pet Profile',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: nameController,
                    decoration: const InputDecoration(labelText: 'Pet Name'),
                  ),
                  const SizedBox(height: 8),
                  DropdownButtonFormField<String>(
                    value: species,
                    decoration: const InputDecoration(labelText: 'Species'),
                    items: const [
                      DropdownMenuItem(value: 'Dog', child: Text('Dog')),
                      DropdownMenuItem(value: 'Cat', child: Text('Cat')),
                    ],
                    onChanged: (value) {
                      if (value != null) {
                        setModalState(() => species = value);
                      }
                    },
                  ),
                  const SizedBox(height: 8),
                  TextField(
                    controller: breedController,
                    decoration: const InputDecoration(labelText: 'Breed'),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: ageController,
                          keyboardType: TextInputType.number,
                          decoration:
                              const InputDecoration(labelText: 'Age (months)'),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: TextField(
                          controller: weightController,
                          keyboardType: TextInputType.number,
                          decoration:
                              const InputDecoration(labelText: 'Weight (kg)'),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  FilledButton(
                    onPressed: () async {
                      final name = nameController.text.trim();
                      if (name.isEmpty) return;
                      final pet = Pet(
                        id: existing?.id ??
                            'pet-${DateTime.now().millisecondsSinceEpoch}',
                        name: name,
                        species: species,
                        breed: breedController.text.trim().isEmpty
                            ? 'Mixed'
                            : breedController.text.trim(),
                        ageMonths: int.tryParse(ageController.text) ?? 12,
                        weightKg: double.tryParse(weightController.text) ?? 10,
                        avatarEmoji: species == 'Cat' ? '🐱' : '🐶',
                      );
                      await state.addOrUpdatePet(pet);
                      if (sheetContext.mounted) {
                        Navigator.of(sheetContext).pop();
                      }
                    },
                    child: Text(
                      existing == null ? 'Save & Generate Routine' : 'Update',
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final pets = state.pets;

    return Scaffold(
      body: pets.isEmpty
          ? const Center(
              child: Text('No pets yet. Tap + to add your first pet!'),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: pets.length,
              itemBuilder: (context, index) {
                final pet = pets[index];
                return Card(
                  margin: const EdgeInsets.only(bottom: 12),
                  child: ListTile(
                    leading: CircleAvatar(
                      child: Text(
                        pet.avatarEmoji,
                        style: const TextStyle(fontSize: 22),
                      ),
                    ),
                    title: Text('${pet.name} · ${pet.species}'),
                    subtitle: Text(
                      '${pet.breed} · ${pet.ageMonths} mo · ${pet.weightKg} kg',
                    ),
                    trailing: IconButton(
                      icon: const Icon(Icons.edit_outlined),
                      onPressed: () => _showPetForm(context, existing: pet),
                    ),
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showPetForm(context),
        icon: const Icon(Icons.add),
        label: const Text('Add Pet'),
      ),
    );
  }
}
