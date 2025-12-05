class CategoryDetector {
  static String detectCategory(String title) {
    final lowerTitle = title.toLowerCase();

    // Transport keywords
    if (lowerTitle.contains('petrol') ||
        lowerTitle.contains('diesel') ||
        lowerTitle.contains('fuel') ||
        lowerTitle.contains('uber') ||
        lowerTitle.contains('taxi') ||
        lowerTitle.contains('bus') ||
        lowerTitle.contains('train') ||
        lowerTitle.contains('metro') ||
        lowerTitle.contains('auto') ||
        lowerTitle.contains('ride') ||
        lowerTitle.contains('transport')) {
      return 'Transport';
    }

    // Food keywords
    if (lowerTitle.contains('restaurant') ||
        lowerTitle.contains('hotel') ||
        lowerTitle.contains('dinner') ||
        lowerTitle.contains('lunch') ||
        lowerTitle.contains('breakfast') ||
        lowerTitle.contains('kfc') ||
        lowerTitle.contains('mcdonald') ||
        lowerTitle.contains('pizza') ||
        lowerTitle.contains('food') ||
        lowerTitle.contains('cafe') ||
        lowerTitle.contains('noodles') ||
        lowerTitle.contains('dosa') ||
        lowerTitle.contains('idly') ||
        lowerTitle.contains('idli') ||
        lowerTitle.contains('grill chicken') ||
        lowerTitle.contains('grilled chicken') ||
        lowerTitle.contains('chicken grill') ||
        lowerTitle.contains('chicken rice') ||
        lowerTitle.contains('chicken biriyani') ||
        lowerTitle.contains('chicken curry') ||
        lowerTitle.contains('chicken soup') ||
        lowerTitle.contains('chicken salad') ||
        lowerTitle.contains('chicken wrap') ||
        lowerTitle.contains('chicken sandwich') ||
        lowerTitle.contains('chicken pizza') ||
        lowerTitle.contains('chicken burger') ||
        lowerTitle.contains('chicken fries') ||
        lowerTitle.contains('chicken wings') ||
        lowerTitle.contains('chicken nuggets') ||
        lowerTitle.contains('chicken tenders') ||
        lowerTitle.contains('chicken strips') ||
        lowerTitle.contains('chicken pieces') ||
        lowerTitle.contains('chicken chunks') ||
        lowerTitle.contains('chicken') ||
        lowerTitle.contains('burger') ||
        lowerTitle.contains('sandwich') ||
        lowerTitle.contains('wrap') ||
        lowerTitle.contains('salad') ||
        lowerTitle.contains('soup') ||
        lowerTitle.contains('drink') ||
        lowerTitle.contains('coffee') ||
        lowerTitle.contains('tea') ||
        lowerTitle.contains('juice') ||
        lowerTitle.contains('water') ||
        lowerTitle.contains('soft drink') ||
        lowerTitle.contains('soft drinks') ||
        lowerTitle.contains('coke') ||
        lowerTitle.contains('pepsi') ||
        lowerTitle.contains('sprite') ||
        lowerTitle.contains('fanta') ||
        lowerTitle.contains('7up') ||
        lowerTitle.contains('mirinda') ||
        lowerTitle.contains('parota') ||
        lowerTitle.contains('chapathi') ||
        lowerTitle.contains('vada') ||
        lowerTitle.contains('pongal') ||
        lowerTitle.contains('uttapam') ||
        lowerTitle.contains('pani poori') ||
        lowerTitle.contains('bhel') ||
        lowerTitle.contains('bhel puri') ||
        lowerTitle.contains('sambar vadai') ||
        lowerTitle.contains('sambar vada') ||
        lowerTitle.contains('sambar rice') ||
        lowerTitle.contains('sambar idli') ||
        lowerTitle.contains('sambar dosa') ||
        lowerTitle.contains('sambar idly') ||
        lowerTitle.contains('curd rice') ||
        lowerTitle.contains('shawarma')) {
      return 'Food';
    }

    // Snacks keywords
    if (lowerTitle.contains('biscuit') ||
        lowerTitle.contains('chips') ||
        lowerTitle.contains('chocolate') ||
        lowerTitle.contains('snacks') ||
        lowerTitle.contains('candy') ||
        lowerTitle.contains('namkeen')) {
      return 'Snacks';
    }

    // Shopping keywords
    if (lowerTitle.contains('shopping') ||
        lowerTitle.contains('mall') ||
        lowerTitle.contains('store') ||
        lowerTitle.contains('market') ||
        lowerTitle.contains('buy') ||
        lowerTitle.contains('purchase')) {
      return 'Shopping';
    }

    // Default
    return 'Others';
  }

  static List<String> getAllCategories() {
    return ['All', 'Transport', 'Food', 'Snacks', 'Shopping', 'Others'];
  }
}

