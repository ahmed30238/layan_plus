import 'dart:io';

/// Safely removes all comments from Dart source files while preserving:
/// - String content (including strings that contain comment-like patterns)
/// - Annotations and metadata
/// - Code logic and structure
///
/// Handles:
/// - Single-line comments (// ...)
/// - Multi-line comments (/* ... */)
/// - Documentation comments (/// ... and /** ... */)
void main(List<String> args) {
  if (args.isEmpty) {
    print('Usage: dart strip_comments.dart <directory> [directory2 ...]');
    exit(1);
  }

  var totalFiles = 0;
  var totalCommentsRemoved = 0;

  for (final dirPath in args) {
    final directory = Directory(dirPath);
    if (!directory.existsSync()) {
      print('Directory not found: $dirPath');
      continue;
    }

    final dartFiles = directory
        .listSync(recursive: true)
        .where((entity) => entity is File && entity.path.endsWith('.dart'))
        .cast<File>()
        .toList();

    for (final file in dartFiles) {
      final result = _processFile(file);
      totalFiles++;
      totalCommentsRemoved += result.commentsRemoved;
    }
  }

  print('\n✅ Complete!');
  print('Files processed: $totalFiles');
  print('Total comments removed: $totalCommentsRemoved');
}

({int commentsRemoved, int linesRemoved}) _processFile(File file) {
  final originalContent = file.readAsStringSync();
  final result = _stripComments(originalContent);
  file.writeAsStringSync(result.output);

  return (commentsRemoved: result.commentsRemoved, linesRemoved: result.linesRemoved);
}

({
  String output,
  int commentsRemoved,
  int linesRemoved,
}) _stripComments(String input) {
  final output = StringBuffer();
  int i = 0;
  int commentsRemoved = 0;
  int linesRemoved = 0;

  bool inSingleLineComment = false;
  bool inMultiLineComment = false;
  int? stringChar; // null = not in string, 34 = ", 39 = ', 96 = `
  bool inRawString = false;

  while (i < input.length) {
    final char = input[i];

    // Handle exiting multi-line comment
    if (inMultiLineComment) {
      if (char == '*' && i + 1 < input.length && input[i + 1] == '/') {
        inMultiLineComment = false;
        i += 2;
        commentsRemoved++;
        continue;
      }
      i++;
      continue;
    }

    // Handle exiting single-line comment
    if (inSingleLineComment) {
      if (char == '\n') {
        inSingleLineComment = false;
        output.write(char); // Keep the newline
      }
      i++;
      continue;
    }

    // Handle inside string
    if (stringChar != null) {
      output.write(char);

      if (inRawString) {
        // In raw string, only ended by matching quote
        if (char == stringChar) {
          stringChar = null;
        }
      } else {
        // Normal string: handle escape sequences
        if (char == '\\' && i + 1 < input.length) {
          // Skip next character as it's escaped
          i++;
          if (i < input.length) {
            output.write(input[i]);
          }
        } else if (char == stringChar) {
          // Check for triple-quote strings (''' or """)
          if (stringChar == 39 || stringChar == 34) {
            final remaining = input.substring(i);
            if (remaining.startsWith('${String.fromCharCode(stringChar)}${String.fromCharCode(stringChar)}${String.fromCharCode(stringChar)}')) {
              // This is a triple-quoted string start
              i += 2;
              continue;
            }
          }
          stringChar = null;
        }
      }
      i++;
      continue;
    }

    // Check for string start
    if (char == '"' || char == "'" || char == '`') {
      // Check for triple-quoted string
      if (i + 2 < input.length) {
        final nextThree = input.substring(i, i + 3);
        if (nextThree == '"""' || nextThree == "'''" || nextThree == 'r"""' || nextThree == "r'''") {
          output.write(char);
          stringChar = char == 'r' ? null : (char == '"' ? 34 : 39);
          if (char == 'r') {
            output.write(input[i + 1]);
            i += 2;
          }
          i++;
          continue;
        }
      }

      // Check for raw string prefix
      if (i + 1 < input.length) {
        final nextChar = input[i + 1];
        if ((char == 'r' || char == 'R') && (nextChar == '"' || nextChar == "'")) {
          inRawString = true;
          output.write(char);
          i++;
          continue;
        }
      }

      stringChar = char.codeUnitAt(0);
      output.write(char);
      i++;
      continue;
    }

    // Check for single-line comment start (must not be inside string)
    if (char == '/' && i + 1 < input.length && input[i + 1] == '/') {
      // Skip until end of line
      inSingleLineComment = true;
      // Find start of current line
      int startLine = 0;
      for (int j = i - 1; j >= 0; j--) {
        if (input[j] == '\n') {
          startLine = j + 1;
          break;
        }
      }
      // Find end of line
      int? endLine = input.indexOf('\n', i);
      if (endLine == -1) endLine = input.length;
      final commentLine = input.substring(startLine, endLine);
      commentsRemoved++;
      linesRemoved++;
      i++;
      continue;
    }

    // Check for multi-line comment start
    if (char == '/' && i + 1 < input.length && input[i + 1] == '*') {
      inMultiLineComment = true;
      i += 2;
      commentsRemoved++;
      continue;
    }

    // Check for documentation comment (/// or /**)
    if (char == '/' && i + 2 < input.length) {
      final nextTwo = input.substring(i + 1, i + 3);
      if (nextTwo == '//' || nextTwo == '**') {
        // It's a doc comment - treat as single or multi-line
        if (nextTwo == '//') {
          inSingleLineComment = true;
          // Find start of current line
          int startLine = 0;
          for (int j = i - 1; j >= 0; j--) {
            if (input[j] == '\n') {
              startLine = j + 1;
              break;
            }
          }
          commentsRemoved++;
          linesRemoved++;
        } else {
          inMultiLineComment = true;
          commentsRemoved++;
        }
        i++;
        continue;
      }
    }

    output.write(char);
    i++;
  }

  return (
    output: output.toString(),
    commentsRemoved: commentsRemoved,
    linesRemoved: linesRemoved,
  );
}
