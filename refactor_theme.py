import os

replacements = {
    "AppTheme.background": "Theme.of(context).scaffoldBackgroundColor",
    "AppTheme.surface": "Theme.of(context).colorScheme.surface",
    "AppTheme.primary": "Theme.of(context).primaryColor",
    "AppTheme.secondary": "Theme.of(context).colorScheme.secondary",
    "AppTheme.textPrimary": "Theme.of(context).textTheme.bodyLarge!.color!",
    "AppTheme.textSecondary": "Theme.of(context).textTheme.bodyMedium!.color!",
}

def process_file(filepath):
    with open(filepath, 'r') as f:
        content = f.read()
    
    original = content
    for old, new in replacements.items():
        content = content.replace(old, new)
        
    if content != original:
        # Check if flutter/material.dart is imported
        if "import 'package:flutter/material.dart';" not in content:
            content = "import 'package:flutter/material.dart';\n" + content
        with open(filepath, 'w') as f:
            f.write(content)
        print(f"Updated {filepath}")

for root, dirs, files in os.walk('lib'):
    for file in files:
        if file.endswith('.dart') and file not in ['theme.dart', 'constants.dart', 'responsive.dart']:
            process_file(os.path.join(root, file))
