module UsersLeague
  LEAGUES = [
    { name: "bronze_I", min_exp: 0, max_exp: 200 },
    { name: "bronze_II", min_exp: 201, max_exp: 400 },
    { name: "bronze_III", min_exp: 401, max_exp: 600 },
    { name: "silver_I", min_exp: 601, max_exp: 800 },
    { name: "silver_II", min_exp: 801, max_exp: 1000 },
    { name: "silver_III", min_exp: 1001, max_exp: 1200 },
    { name: "gold_I", min_exp: 1201, max_exp: 1400 },
    { name: "gold_II", min_exp: 1401, max_exp: 1600 },
    { name: "gold_III", min_exp: 1601, max_exp: 1800 },
    { name: "platinum_I", min_exp: 1801, max_exp: 2000 },
    { name: "platinum_II", min_exp: 2001, max_exp: 2200 },
    { name: "platinum_III", min_exp: 2201, max_exp: 2400 },
    { name: "diamond_I", min_exp: 2401, max_exp: 2600 },
    { name: "diamond_II", min_exp: 2601, max_exp: 2800 },
    { name: "diamond_III", min_exp: 2801, max_exp: 3000 },
    { name: "legend", min_exp: 3001, max_exp: Float::INFINITY }
  ]
end
