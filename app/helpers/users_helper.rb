module UsersHelper
  def medal_image(rank)
    return unless rank
    medals = case rank
                when 1
                  "https://laurea-public.s3.amazonaws.com/images/gold_medal.svg"
                when 2
                  "https://laurea-public.s3.amazonaws.com/images/silver_medal.svg"
                when 3
                  "https://laurea-public.s3.amazonaws.com/images/bronze_medal.svg"
                else
                  "https://laurea-public.s3.amazonaws.com/images/medal.svg"
                end
    image_tag(medals, class: "size-5 lg:size-7") if medals
  end

  def league_classes(user)
    case user.league_name
      when /gold_/ then "league-gold"
      when /silver_/ then "league-silver"
      when /bronze_/ then "league-bronze"
      when /platinum_/ then "league-platinum"
      when /diamond_/ then "league-diamond"
      when "legend" then "league-legend"
    end
  end
end
