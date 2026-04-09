import pandas as pd
import numpy as np

np.random.seed(42)

n = 10000

data = {
    "patient_id": np.arange(1, n + 1),
    "age": np.random.randint(1, 90, n),
    "gender": np.random.choice(["Male", "Female"], n),
    "admission_type": np.random.choice(["Emergency", "Urgent", "Elective"], n),
    "department": np.random.choice(
        ["Cardiology", "Neurology", "Orthopedics", "Pediatrics", "Oncology", "General Medicine"], n
    ),
    "length_of_stay_days": np.random.randint(1, 20, n),
    "treatment_cost": np.random.randint(2000, 50000, n),
    "insurance_type": np.random.choice(["Private", "Government", "Self-Pay"], n),
    "blood_pressure": np.random.randint(90, 170, n),
    "heart_rate": np.random.randint(60, 110, n),
}

df = pd.DataFrame(data)

# Introduce 10% missing values randomly in selected columns
for col in ["age", "gender", "treatment_cost", "blood_pressure", "insurance_type"]:
    df.loc[df.sample(frac=0.1).index, col] = np.nan

# Save to CSV
df.to_csv("hospital_10000_with_missing.csv", index=False)

print("File created: hospital_10000_with_missing.csv")
