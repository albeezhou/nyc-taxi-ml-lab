# NYC Taxi ML Lab

Work-in-progress ML system built on TLC Yellow Taxi data.

## Current Progress
- Data cleaning and structured missingness analysis
- Baseline regression modeling
- Model→App iterative development plan

## Planned Features

### 1. Fare Prediction (Regression)
- Predict `total_amount` given ride features
- Compare linear vs tree-based models
- Log-transformed target experiments
- Display prediction with model name
- Basic feature explanation (coefficients / importance)

---

### 2. Similar Ride Retrieval
- Build ride feature vector representation
- Nearest neighbor search (k-NN)
- Return top-k most similar historical rides
- Display key ride attributes for comparison

---

### 3. Latent Space Visualization
- 2D representation using:
  - PCA
  - Autoencoder
- Interactive scatter plot
- Color by:
  - Pickup hour
  - Fare bucket
  - Airport indicator
- Hover to inspect ride details

---

### 4. Classification Tasks
- Predict high-tip trips (>20%)
- Predict airport trips
- Logistic Regression and Random Forest classifiers
- Display probability outputs
- Show ROC / F1 performance

---

### 5. Model Comparison Dashboard
- Compare multiple regression models
- Display:
  - R²
  - RMSE
  - MAE
- Toggle baseline vs improved models

---

### 6. Distribution Shift & Generalization
- Train on one month, test on another
- Compare performance degradation
- Visualize metric changes across time

---

### 7. Feature Importance & Interpretation
- Linear model coefficients
- Tree-based feature importance
- Partial dependence plots (optional)

---

### 8. Representation Experiments
- Compare PCA vs Autoencoder geometry
- Measure reconstruction error
- Study clustering structure in latent space

---

### 9. Data Exploration Tools
- Interactive filtering by:
  - Hour
  - Passenger count
  - Location ID
- Histograms and scatter plots
- Outlier inspection tools

---

### 10. Model Artifact Management
- Save trained models
- Load artifacts in app
- Version models
- Separate training from inference

## Structure
- notebooks/ → modeling experiments
- models/ → saved artifacts
- app/ → Streamlit app (in progress)
- plan.md → roadmap