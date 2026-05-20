import 'dart:math';
import 'dart:io';
import 'dart:convert';
Future<void> main() async {
  final random = Random();

  File scriptFile = File(Platform.script.toFilePath());
  Directory currentFolder = scriptFile.parent;
  String filePath = '${currentFolder.path}/word.txt';
  File file = File(filePath);
  List<String> dictionary = await file.readAsLines(encoding: utf8);

  print("귀하의 성함을 기재하여 주십시오: ");
  String? name = stdin.readLineSync(encoding: utf8);
  
  print("$name 동지, 당신은 끝말잇기를 실행했읍니다.");
  print("귀하께서는 단어를 제시하신 후, 프로그람이 답변한 단어의 마지막 글자로 시작하는 단어를 지속적으로 제시하여야 합니다.");
  print("만약 귀하가 제시할 단어가 없는 경우, totoro를 입력하면 게임을 종료할 수 있읍니다.");
  print("귀하의 행운을 빕니다.");
  print("----------끝말잇기를 시작합니다----------");
  
  print("시작 단어를 입력하십시오: ");
  String word_b;
  String? word_now;
  while(true){
    word_now = stdin.readLineSync(encoding: utf8);
    
    if (word_now != null){
      word_now = word_now.trim();
      if (dictionary.contains(word_now) && word_now.length>1){
        word_b = word_now;
        break;
      }
    }
    print("유효하지 아니한 단어입니다.");
    print("다른 단어를 입력해주세요: ");
  }
  
  String lastletter;
  while(true){
    while(true){
      lastletter = word_b[word_b.length - 1];
      List<String> candidate = dictionary.where((a) => a.startsWith(lastletter)).toList();
      
      if(candidate.isEmpty){
        print("$name 동지께서 승리하셨소!");
        exit(1);
      }
      int rand = random.nextInt(candidate.length);
      if (candidate.isNotEmpty && candidate[rand].length>1){
        print("기계: ");
        print(candidate[rand]);

        word_b = candidate[rand];
        break;
      }
      else if (candidate.isEmpty){
        print("$name 동지께서 승리하셨소!");
        exit(1);
      }
    }

    while(true){
      lastletter = word_b[word_b.length - 1];
      print("다음 단어를 입력하세요: ");
      word_now = stdin.readLineSync(encoding: utf8);
      if(word_now != null && dictionary.contains(word_now) && word_now[0] == lastletter && word_now.length>1){
        word_b = word_now;
        break;
      }
      else if (word_now == 'totoro'){
        print("동무께서 패배하시었소!");
        exit(1);
      }
      else{
        print("유효하지 아니한 단어입니다.");
      }
    }
  }
}