class PlayerStats {
  double hunger;
  double maxHunger;

  PlayerStats({
    this.hunger = 100,
    this.maxHunger = 100,
  });

  // gagner de la faim
  void restoreHunger(double amount) {
    hunger = (hunger + amount).clamp(0, maxHunger);
  }

  // perdre de la faim
  void lostHunger(double amount) {
    hunger = (hunger - amount).clamp(0, maxHunger);
  }
}