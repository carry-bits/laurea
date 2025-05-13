module UsersLeague
  LEAGUES = [
    { name: "bronze_I", min_exp: 0, max_exp: 200, next: "bronze_II" },
    { name: "bronze_II", min_exp: 201, max_exp: 400, next: "bronze_III" },
    { name: "bronze_III", min_exp: 401, max_exp: 600, next: "silver_I" },
    { name: "silver_I", min_exp: 601, max_exp: 800, next: "silver_II" },
    { name: "silver_II", min_exp: 801, max_exp: 1000, next: "silver_III" },
    { name: "silver_III", min_exp: 1001, max_exp: 1200, next: "gold_I" },
    { name: "gold_I", min_exp: 1201, max_exp: 1400, next: "gold_II" },
    { name: "gold_II", min_exp: 1401, max_exp: 1600, next: "gold_III" },
    { name: "gold_III", min_exp: 1601, max_exp: 1800, next: "platinum_I" },
    { name: "platinum_I", min_exp: 1801, max_exp: 2000, next: "platinum_II" },
    { name: "platinum_II", min_exp: 2001, max_exp: 2200, next: "platinum_III" },
    { name: "platinum_III", min_exp: 2201, max_exp: 2400, next: "diamond_I" },
    { name: "diamond_I", min_exp: 2401, max_exp: 2600, next: "diamond_II" },
    { name: "diamond_II", min_exp: 2601, max_exp: 2800, next: "diamond_III" },
    { name: "diamond_III", min_exp: 2801, max_exp: 3000, next: "legend" },
    { name: "legend", min_exp: 3001, max_exp: Float::INFINITY }
  ]
end
