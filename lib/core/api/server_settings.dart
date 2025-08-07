class ServerSettings {
  static var headers = {
    "Content-Type": "application/json",
    "X-Requested-With": "XMLHttpRequest",
    'Accept': '*/*',
  };

  static var headersURLEncoded = {
    "Content-Type": "application/x-www-form-urlencoded",
    'Accept': '*/*',
  };

  static Map<String, String> headerWithAuth(String bearerToken) {
    var headerWithAuth = {
      'Authorization': 'Bearer $bearerToken',
      'Accept': 'application/json',
    };
    return headerWithAuth;
  }

  static Map<String, String> dioHeaderWithAuth(String bearerToken) {
    var headerWithAuth = {
      "contentType": 'application/json',
      'Authorization': 'Bearer $bearerToken',
      "Accept": "*/*"
    };
    return headerWithAuth;
  }

  static Map<String, String> dioHeaderWithAuthMultipart(String bearerToken) {
    var headerWithAuth = {
      "contentType": 'multipart/form-data',
      'Authorization': 'Bearer $bearerToken',
      "Accept": "*/*"
    };
    return headerWithAuth;
  }

  static Map<String, String> dioHeaderPlain(String bearerToken) {
    var headerWithAuth = {
      'Authorization': 'Bearer $bearerToken',
      'Accept': 'application/json',
      'Content-Type': 'application/json; charset=utf-8'
    };
    return headerWithAuth;
  }

  static Map<String, String> dioHeaderWithAuthURLEncoded(String bearerToken) {
    var headerWithAuth = {
      "contentType": 'application/x-www-form-urlencoded',
      'Authorization': 'Bearer $bearerToken',
      "Accept": "application/json"
    };
    return headerWithAuth;
  }

  static Map<String, String> headerWithAuthJson(String bearerToken) {
    var headerWithAuth = {
      'Authorization': 'Bearer $bearerToken',
    };
    return headerWithAuth;
  }
}
