export type MealType = "breakfast" | "lunch" | "snack" | "dinner";
export type OptionChosen = "a" | "b" | "c" | "skip";

export interface Profile {
  id: string;
  created_at: string;
  name: string;
  birth_date: string;
  weight_kg: number;
  height_cm: number;
  wake_time: string;
  sleep_time: string;
}

export interface Meal {
  id: string;
  day_of_week: number;
  meal_type: MealType;
  meal_time: string;
  option_a: string;
  option_b: string;
  option_c: string;
  calories_est: number | null;
  protein_g: number | null;
  notes: string | null;
  tags: string[] | null;
  created_at: string;
}

export interface MealLog {
  id: string;
  log_date: string;
  meal_type: MealType;
  option_chosen: OptionChosen | null;
  no_appetite: boolean;
  notes: string | null;
  calories_actual: number | null;
  protein_actual: number | null;
  created_at: string;
}

export interface WaterLog {
  id: string;
  log_date: string;
  ml_consumed: number;
  goal_ml: number;
  is_training_day: boolean;
  created_at: string;
}

export interface LabResult {
  id: string;
  exam_id: string;
  marker: string;
  value: number;
  unit: string;
  ref_min: number | null;
  ref_max: number | null;
  status: "low" | "high" | "normal";
  category: string | null;
}
