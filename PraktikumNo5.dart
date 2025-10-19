import 'dart:io';

void main() {
  // Input
  List<String> input1 = stdin.readLineSync()!.split(' ');
  int N = int.parse(input1[0]);
  int M = int.parse(input1[1]);

  List<int> trees = stdin.readLineSync()!.split(' ').map(int.parse).toList();

  int result = findMaxHeight(trees, N, M);
  print(result);
}

int findMaxHeight(List<int> trees, int N, int M) {
  int left = 0;
  int right = trees.reduce((a, b) => a > b ? a : b);
  int answer = -1;

  while (left <= right) {
    int mid = (left + right) ~/ 2;
    int wood = getWood(trees, mid);

    if (wood >= M) {
      answer = mid; // Mungkin ini jawabannya, cari yang lebih besar
      left = mid + 1;
    } else {
      right = mid - 1;
    }
  }

  return answer;
}

int getWood(List<int> trees, int cutHeight) {
  int total = 0;
  for (int height in trees) {
    if (height > cutHeight) {
      total += height - cutHeight;
    }
  }
  return total;
}
