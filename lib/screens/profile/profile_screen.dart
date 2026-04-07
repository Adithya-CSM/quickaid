import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/theme.dart';
import '../../data/models/user_profile.dart';
import '../../providers/profile_provider.dart';

class ProfileScreen extends ConsumerStatefulWidget {
  const ProfileScreen({super.key});

  @override
  ConsumerState<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends ConsumerState<ProfileScreen> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _nameController;
  late TextEditingController _ageController;
  late TextEditingController _bloodGroupController;
  late TextEditingController _allergiesController;
  late TextEditingController _conditionsController;
  late TextEditingController _contactController;

  bool _medIdView = false;
  bool _isSaving = false;

  @override
  void initState() {
    super.initState();
    final profile = ref.read(profileProvider);
    _nameController = TextEditingController(text: profile.fullName);
    _ageController = TextEditingController(text: profile.age > 0 ? '${profile.age}' : '');
    _bloodGroupController = TextEditingController(text: profile.bloodGroup);
    _allergiesController = TextEditingController(text: profile.knownAllergies == 'None specified' ? '' : profile.knownAllergies);
    _conditionsController = TextEditingController(text: profile.medicalConditions == 'None specified' ? '' : profile.medicalConditions);
    _contactController = TextEditingController(text: profile.emergencyContact == '112' ? '' : profile.emergencyContact);
  }

  @override
  void dispose() {
    _nameController.dispose();
    _ageController.dispose();
    _bloodGroupController.dispose();
    _allergiesController.dispose();
    _conditionsController.dispose();
    _contactController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final profile = ref.watch(profileProvider);

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: CustomScrollView(
          physics: const BouncingScrollPhysics(),
          slivers: [
            SliverToBoxAdapter(child: _buildHeader(profile)),
            if (_medIdView)
              SliverToBoxAdapter(child: _buildMedIdCard(profile))
            else
              SliverToBoxAdapter(child: _buildForm()),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(UserProfile profile) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 24, 20, 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text(
                      'My Profile',
                      style: TextStyle(
                        color: AppColors.textPrimary,
                        fontSize: 26,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    SizedBox(height: 4),
                    Text(
                      'Your health information card',
                      style: TextStyle(color: AppColors.textSecondary, fontSize: 14),
                    ),
                  ],
                ),
              ),
              // Med ID toggle
              GestureDetector(
                onTap: () => setState(() => _medIdView = !_medIdView),
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  decoration: BoxDecoration(
                    color: _medIdView ? AppColors.teal.withOpacity(0.2) : AppColors.surface,
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(
                      color: _medIdView ? AppColors.teal : AppColors.surfaceVariant,
                    ),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.badge, size: 16),
                      const SizedBox(width: 6),
                      Text(
                        _medIdView ? 'Edit' : 'Med ID',
                        style: TextStyle(
                          color: _medIdView ? AppColors.teal : AppColors.textPrimary,
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }

  Widget _buildMedIdCard(UserProfile profile) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [AppColors.surface, AppColors.surfaceVariant],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: AppColors.primary.withOpacity(0.4), width: 1.5),
          boxShadow: [
            BoxShadow(
              color: AppColors.primary.withOpacity(0.15),
              blurRadius: 20,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(Icons.local_hospital, color: AppColors.teal, size: 20),
                const SizedBox(width: 8),
                const Text('MEDICAL ID', style: TextStyle(color: AppColors.teal, fontSize: 11, fontWeight: FontWeight.w800, letterSpacing: 2)),
                const Spacer(),
                const Text('QuickAid', style: TextStyle(color: AppColors.textSecondary, fontSize: 12)),
              ],
            ),
            const Divider(color: AppColors.surfaceVariant, height: 24),
            if (profile.fullName.isNotEmpty) ...[
              Text(profile.fullName, style: const TextStyle(color: AppColors.textPrimary, fontSize: 22, fontWeight: FontWeight.w700)),
              const SizedBox(height: 6),
            ],
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                if (profile.age > 0) _medTag('Age: ${profile.age}', AppColors.teal),
                if (profile.bloodGroup.isNotEmpty) _medTag('🩸 ${profile.bloodGroup}', AppColors.critical),
              ],
            ),
            if (profile.knownAllergies.isNotEmpty && profile.knownAllergies != 'None specified') ...[
              const SizedBox(height: 16),
              _medSection('⚠ Allergies', profile.knownAllergies, AppColors.high),
            ],
            if (profile.medicalConditions.isNotEmpty && profile.medicalConditions != 'None specified') ...[
              const SizedBox(height: 12),
              _medSection('Medical Conditions', profile.medicalConditions, AppColors.textSecondary),
            ],
            const SizedBox(height: 16),
            const Divider(color: AppColors.surfaceVariant, height: 1),
            const SizedBox(height: 12),
            Row(
              children: [
                const Icon(Icons.emergency, color: AppColors.sos, size: 16),
                const SizedBox(width: 6),
                Text(
                  'Emergency: ${profile.emergencyContact.isNotEmpty ? profile.emergencyContact : "112"}',
                  style: const TextStyle(color: AppColors.sos, fontWeight: FontWeight.w600, fontSize: 14),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _medTag(String label, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: color.withOpacity(0.15),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Text(label, style: TextStyle(color: color, fontSize: 13, fontWeight: FontWeight.w600)),
    );
  }

  Widget _medSection(String title, String value, Color color) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: TextStyle(color: color, fontSize: 12, fontWeight: FontWeight.w700)),
        const SizedBox(height: 4),
        Text(value, style: const TextStyle(color: AppColors.textPrimary, fontSize: 14, height: 1.4)),
      ],
    );
  }

  Widget _buildForm() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 40),
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _sectionLabel('Personal Information'),
            const SizedBox(height: 12),
            _buildField(
              controller: _nameController,
              label: 'Full Name',
              hint: 'e.g. Karumuri Adithya',
              icon: Icons.person,
              inputType: TextInputType.name,
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: _buildField(
                    controller: _ageController,
                    label: 'Age',
                    hint: 'e.g. 20',
                    icon: Icons.cake,
                    inputType: TextInputType.number,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _buildField(
                    controller: _bloodGroupController,
                    label: 'Blood Group',
                    hint: 'e.g. O+',
                    icon: Icons.bloodtype,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),
            _sectionLabel('Medical Information'),
            const SizedBox(height: 12),
            _buildField(
              controller: _allergiesController,
              label: 'Known Allergies',
              hint: 'e.g. Penicillin, Peanuts',
              icon: Icons.warning_amber,
              maxLines: 2,
            ),
            const SizedBox(height: 12),
            _buildField(
              controller: _conditionsController,
              label: 'Medical Conditions',
              hint: 'e.g. Type 2 Diabetes, Hypertension',
              icon: Icons.medical_information,
              maxLines: 2,
            ),
            const SizedBox(height: 24),
            _sectionLabel('Emergency Contact'),
            const SizedBox(height: 12),
            _buildField(
              controller: _contactController,
              label: 'Emergency Phone Number',
              hint: 'e.g. +91 9876543210',
              icon: Icons.phone,
              inputType: TextInputType.phone,
            ),
            const SizedBox(height: 32),
            _buildSaveButton(),
          ],
        ),
      ),
    );
  }

  Widget _sectionLabel(String label) {
    return Text(
      label.toUpperCase(),
      style: const TextStyle(
        color: AppColors.textSecondary,
        fontSize: 11,
        fontWeight: FontWeight.w700,
        letterSpacing: 1.2,
      ),
    );
  }

  Widget _buildField({
    required TextEditingController controller,
    required String label,
    required String hint,
    required IconData icon,
    TextInputType inputType = TextInputType.text,
    int maxLines = 1,
  }) {
    return TextFormField(
      controller: controller,
      keyboardType: inputType,
      maxLines: maxLines,
      style: const TextStyle(color: AppColors.textPrimary, fontSize: 15),
      decoration: InputDecoration(
        labelText: label,
        hintText: hint,
        prefixIcon: Icon(icon, color: AppColors.textSecondary, size: 20),
      ),
    );
  }

  Widget _buildSaveButton() {
    return SizedBox(
      width: double.infinity,
      height: 56,
      child: ElevatedButton.icon(
        icon: _isSaving
            ? const SizedBox(
                width: 20,
                height: 20,
                child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2),
              )
            : const Icon(Icons.save),
        label: Text(_isSaving ? 'Saving...' : 'Save Profile'),
        onPressed: _isSaving ? null : _saveProfile,
      ),
    );
  }

  Future<void> _saveProfile() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isSaving = true);

    final updatedProfile = UserProfile(
      fullName: _nameController.text.trim(),
      age: int.tryParse(_ageController.text.trim()) ?? 0,
      bloodGroup: _bloodGroupController.text.trim(),
      knownAllergies: _allergiesController.text.trim().isEmpty
          ? 'None specified'
          : _allergiesController.text.trim(),
      medicalConditions: _conditionsController.text.trim().isEmpty
          ? 'None specified'
          : _conditionsController.text.trim(),
      emergencyContact: _contactController.text.trim().isEmpty
          ? '112'
          : _contactController.text.trim(),
    );

    await ref.read(profileProvider.notifier).updateProfile(updatedProfile);

    setState(() => _isSaving = false);

    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('✓ Profile saved successfully'),
          backgroundColor: AppColors.low,
          duration: Duration(seconds: 2),
        ),
      );
    }
  }
}
