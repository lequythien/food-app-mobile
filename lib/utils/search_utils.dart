class SearchUtils {
  static String removeDiacritics(String str) {
    const withDiacritics = 'àáảãạâầấẩẫậăằắẳẵặèéẻẽẹêềếểễệìíỉĩịòóỏõọôồốổỗộơờớởỡợùúủũụưừứửữựỳýỷỹỵđ';
    const withoutDiacritics = 'aaaaaaaaaaaaaaaaaeeeeeeeeeeeiiiiiooooooooooooooooouuuuuuuuuuuyyyyyd';

    for (int i = 0; i < withDiacritics.length; i++) {
      str = str.replaceAll(withDiacritics[i], withoutDiacritics[i]);
      str = str.replaceAll(withDiacritics[i].toUpperCase(), withoutDiacritics[i].toUpperCase());
    }
    return str.toLowerCase().trim();
  }

  // So sánh không phân biệt hoa thường, không phân biệt dấu
  static bool contains(String text, String query) {
    if (query.isEmpty) return true;
    return removeDiacritics(text).contains(removeDiacritics(query));
  }
}