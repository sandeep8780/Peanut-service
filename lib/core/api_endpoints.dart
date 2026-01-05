class ApiEndpoints {
  static const baseUrl = "https://peanut.ifxdb.com/api";

  static const login =
      "$baseUrl/ClientCabinetBasic/IsAccountCredentialsCorrect";

  static const accountInfo =
      "$baseUrl/ClientCabinetBasic/GetAccountInformation";

  static const phone =
      "$baseUrl/ClientCabinetBasic/GetLastFourNumbersPhone";

  static const trades =
      "$baseUrl/ClientCabinetBasic/GetOpenTrades";
}
