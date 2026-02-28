# NYC Taxi ML Lab

## Core Philosophy

Each work cycle (not strictly weekly, but per focused work session):

1. Build and evaluate a new modeling component (offline notebook).
2. Integrate the previous cycle’s model into the Streamlit app.

This ensures:
- Continuous modeling growth
- Continuous product integration
- No abandoned experiments
- Practical ML engineering repetition


---

# Current Status

## Cycle 1 — Baseline Pricing Model (Completed)

### Model Work
- Loaded TLC Yellow Taxi January 2023 data
- Investigated structured missingness
- Identified Flex Fare trips (payment_type == 0)
- Flagged and excluded Flex Fare for baseline regression
- Removed negative total_amount (~0.86%)
- Engineered:
  - trip_duration (minutes)
  - pickup_hour
- Built baseline linear regression models:
  - Distance only
  - Distance + duration
  - Distance + duration + pickup_hour
- Observed low R² → pricing structure not fully captured by simple linear model

### App Work
- None yet (baseline model not integrated)


---

# Development Loop Structure

For each future cycle:

## Model Phase
- State hypothesis
- Engineer features
- Train model(s)
- Evaluate performance
- Interpret results
- Save artifacts

## App Phase
- Load previously saved model
- Build user input interface
- Convert user input → feature vector
- Run model.predict()
- Display result
- Add visualization or explanation layer


---

# Roadmap

---

## Cycle 2 — Improved Regression + App V1

### Model Work
- Log-transform total_amount
- Compare:
  - Linear Regression
  - RandomForestRegressor
- Analyze residuals
- Decide "champion" model
- Save:
  - models/model_v1.pkl
  - models/preprocessor_v1.pkl

### App Work — Fare Predictor Page

Add Page: "Fare Predictor"

User Inputs:
- Trip distance
- Pickup hour
- Passenger count
- Airport indicator (optional)

Outputs:
- Predicted total_amount
- Model name
- Basic explanation (coefficients or feature importance)

Goal:
First working model-backed UI.


---

## Cycle 3 — Similar Ride Retrieval

### Model Work
- Build feature representation for each ride
- Scale numeric features
- Fit NearestNeighbors model
- Validate similarity results manually
- Save:
  - models/knn_index.pkl
  - models/feature_matrix.pkl

### App Work — Similar Ride Finder

Add Page: "Find Similar Rides"

User Inputs:
- Same as Fare Predictor

Outputs:
- Top 5 similar historical rides
- Display:
  - trip_distance
  - trip_duration
  - total_amount
  - pickup/dropoff location IDs

Goal:
Introduce retrieval functionality.


---

## Cycle 4 — Dimensionality Reduction

### Model Work
- PCA (2D)
- Autoencoder (2D latent space)
- Compare geometry
- Color clusters by:
  - pickup_hour
  - fare bucket
  - airport indicator
- Save:
  - models/pca_model.pkl
  - models/ae_encoder.pt

### App Work — Latent Space Explorer

Add Page: "Ride Map"

User Controls:
- Toggle PCA / Autoencoder
- Color by feature
- Hover to inspect ride metadata

Goal:
Make representation learning interactive.


---

## Cycle 5 — Classification Task

### Model Work
Define classification target:
- High tip (>20%) OR
- Airport trip detection

Train:
- Logistic Regression
- Random Forest Classifier

Evaluate:
- F1 score
- ROC curve

Save:
- models/classifier_v1.pkl

### App Work — Trip Classifier

Add Page: "Trip Type Classifier"

User Inputs:
- Ride features

Outputs:
- Probability of high tip
- Probability of airport trip

Goal:
Add supervised classification capability.


---

## Cycle 6 — Generalization & Distribution Shift

### Model Work
- Train on January
- Test on different month
- Compare performance degradation
- Quantify distribution shift

### App Work — Model Comparison Dashboard

Add:
- Month selector
- Performance comparison display
- R² across months

Goal:
Introduce real ML evaluation maturity.


---

# Architecture Plan

## Offline (Notebook)
- Train models
- Perform experiments
- Save artifacts
- Version models

## Online (Streamlit App)
- Load saved artifacts
- Build feature vector from user input
- Run prediction
- Display outputs

The app never trains models.
The app only consumes saved artifacts.


---

# Folder Structure
```
taxi-ml-lab/
│
├── data/
├── notebooks/
├── models/
│   ├── model_v1.pkl
│   ├── preprocessor_v1.pkl
│   ├── knn_index.pkl
│
├── app/
│   ├── app.py
│   ├── predictor.py
│   ├── retrieval.py
│
├── plan.md
```

---