/// Broad category of a spot.
enum SpotCategory { cafe, library, coworking, publicSpace }

/// Amenities a spot may provide.
enum Facility { wifi, powerOutlet, ac, parking, prayerRoom }

/// How loud a spot typically is.
enum NoiseLevel { quiet, moderate, lively }

/// Coarse price bucket, derived from a spot's price range.
enum PriceTier { any, budget, moderate, premium }

/// "Find Your Vibe" intent used to filter spots.
enum Mood { study, wfc, groupDiscussion, quietFocus }
