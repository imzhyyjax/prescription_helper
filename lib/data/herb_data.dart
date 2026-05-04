import '../models/herb.dart';

class HerbData {
  static List<Herb> getDefaultHerbs() {
    return [
      // 补气类
      Herb(name: '黄芪', defaultDose: '15g', category: '补气'),
      Herb(name: '党参', defaultDose: '12g', category: '补气'),
      Herb(name: '白术', defaultDose: '10g', category: '补气'),
      Herb(name: '茯苓', defaultDose: '12g', category: '补气'),
      
      // 补血类
      Herb(name: '当归', defaultDose: '10g', category: '补血'),
      Herb(name: '熟地黄', defaultDose: '15g', category: '补血'),
      Herb(name: '白芍', defaultDose: '12g', category: '补血'),
      Herb(name: '川芎', defaultDose: '10g', category: '补血'),
      
      // 清热类
      Herb(name: '黄芩', defaultDose: '10g', category: '清热'),
      Herb(name: '黄连', defaultDose: '6g', category: '清热'),
      Herb(name: '栀子', defaultDose: '10g', category: '清热'),
      Herb(name: '连翘', defaultDose: '10g', category: '清热'),
      
      // 活血化瘀类
      Herb(name: '丹参', defaultDose: '15g', category: '活血'),
      Herb(name: '红花', defaultDose: '6g', category: '活血'),
      Herb(name: '桃仁', defaultDose: '10g', category: '活血'),
      Herb(name: '赤芍', defaultDose: '10g', category: '活血'),
      
      // 理气类
      Herb(name: '陈皮', defaultDose: '10g', category: '理气'),
      Herb(name: '枳壳', defaultDose: '10g', category: '理气'),
      Herb(name: '木香', defaultDose: '6g', category: '理气'),
      Herb(name: '香附', defaultDose: '10g', category: '理气'),
      
      // 温阳类
      Herb(name: '附子', defaultDose: '10g', category: '温阳'),
      Herb(name: '肉桂', defaultDose: '6g', category: '温阳'),
      Herb(name: '干姜', defaultDose: '6g', category: '温阳'),
      Herb(name: '巴戟天', defaultDose: '10g', category: '温阳'),
      
      // 祛风湿类
      Herb(name: '独活', defaultDose: '10g', category: '祛风湿'),
      Herb(name: '防风', defaultDose: '10g', category: '祛风湿'),
      Herb(name: '羌活', defaultDose: '10g', category: '祛风湿'),
      Herb(name: '桑寄生', defaultDose: '15g', category: '祛风湿'),
      
      // 化痰止咳类
      Herb(name: '半夏', defaultDose: '10g', category: '化痰'),
      Herb(name: '陈皮', defaultDose: '10g', category: '化痰'),
      Herb(name: '茯苓', defaultDose: '12g', category: '化痰'),
      Herb(name: '桔梗', defaultDose: '6g', category: '化痰'),
      
      // 安神类
      Herb(name: '酸枣仁', defaultDose: '15g', category: '安神'),
      Herb(name: '远志', defaultDose: '10g', category: '安神'),
      Herb(name: '柏子仁', defaultDose: '10g', category: '安神'),
      Herb(name: '龙骨', defaultDose: '30g', category: '安神'),
    ];
  }

  static List<String> getDoseOptions() {
    return ['3g', '6g', '10g', '12g', '15g', '20g', '30g'];
  }
}
