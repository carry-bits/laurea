module UsersLeague
  LEAGUES = [
    { name: "Bronze I", slug: "bronze_I", min_exp: 0, max_exp: 200 },
    { name: "Bronze II", slug: "bronze_II", min_exp: 201, max_exp: 400 },
    { name: "Bronze III", slug: "bronze_III", min_exp: 401, max_exp: 600 },
    { name: "Silver I", slug: "silver_I", min_exp: 601, max_exp: 800 },
    { name: "Silver II", slug: "silver_II", min_exp: 801, max_exp: 1000 },
    { name: "Silver III", slug: "silver_III", min_exp: 1001, max_exp: 1200 },
    { name: "Gold I", slug: "gold_I", min_exp: 1201, max_exp: 1400 },
    { name: "Gold II", slug: "gold_II", min_exp: 1401, max_exp: 1600 },
    { name: "Gold III", slug: "gold_III", min_exp: 1601, max_exp: 1800 },
    { name: "Platinum I", slug: "platinum_I", min_exp: 1801, max_exp: 2000 },
    { name: "Platinum II", slug: "platinum_II", min_exp: 2001, max_exp: 2200 },
    { name: "Platinum III", slug: "platinum_III", min_exp: 2201, max_exp: 2400 },
    { name: "Diamond I", slug: "diamond_I", min_exp: 2401, max_exp: 2600 },
    { name: "Diamond II", slug: "diamond_II", min_exp: 2601, max_exp: 2800 },
    { name: "Diamond III", slug: "diamond_III", min_exp: 2801, max_exp: 3000 },
    { name: "Legend", slug: "legend", min_exp: 3001, max_exp: Float::INFINITY }
  ]
end
