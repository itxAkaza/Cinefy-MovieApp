
import 'package:get/get.dart';

class myLanguagesLocal extends Translations{

  @override
  Map<String,Map<String,String>> get keys=>{
    "en_US":{
      "UpperMessageDialog":"getx Dialog alert",
      "LowerMessegeDialog":"custom dialog",
      "UpperMessageBottomSheet":"getx Bottom sheet",
      "LowerMessegeBottomSheet":"Light and Dark Mode",
      "greeting":"Hello, @name"

    },
    "ur_PK":{
      "UpperMessageDialog":"getx ڈائیلاگ الرٹ",
      "LowerMessegeDialog":"اپنی مرضی کے مطابق ڈائیلاگ",
      "UpperMessageBottomSheet":"getx نیچے کی شیٹ",
      "LowerMessegeBottomSheet":"لائٹ اور ڈارک موڈ",
      "greeting":"@name ,ہیلو"

    }

  };

}