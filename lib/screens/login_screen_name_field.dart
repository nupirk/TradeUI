/// Name input field (for signup)
Widget _buildNameField() {
  return TextFormField(
    controller: _nameController,
    style: const TextStyle(color: Colors.white),
    decoration: InputDecoration(
      labelText: 'Full Name',
      labelStyle: const TextStyle(color: Colors.white70),
      hintText: 'Enter your full name',
      hintStyle: const TextStyle(color: Colors.white38),
      prefixIcon: const Icon(Icons.person_outlined, color: Colors.white54),
      filled: true,
      fillColor: AppTheme.surfaceDark,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide.none,
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Colors.white12),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: AppTheme.primary, width: 2),
      ),
    ),
    validator: (value) {
      if (_isSignUp && (value == null || value.isEmpty)) {
        return 'Please enter your name';
      }
      return null;
    },
  );
}
