enum StorageKeys {
  // Declare all storage keys here & create corresponding setters & getters
  accessToken("accessToken"),
  activeLocale("ACTIVE_LOCAL"),
  userId("USER_ID");

  final String key;
  const StorageKeys(this.key);
}
