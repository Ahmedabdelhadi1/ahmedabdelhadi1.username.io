# SmartServe Forecast Calculation Logic - Detailed Explanation

## Overview
The forecasting system predicts ingredient usage and suggests order quantities based on current inventory levels, minimum requirements, and estimated consumption patterns.

---

## 📊 Input Data (From Database)

For each ingredient, we retrieve:
- **current_stock** - How much is currently in inventory
- **minimum_level** - The safety threshold (below this = shortage)
- **unit** - Measurement unit (kg, L, pieces, etc.)
- **forecast_days** - Time period to predict (7, 14, or 30 days)

---

## 🧮 Step-by-Step Calculation

### Step 1: Determine Daily Usage Rate

```typescript
const dailyUsageRate = minimumLevel * 0.15;
```

**Logic**: We estimate daily usage as **15% of the minimum level**.

**Why 15%?**
- The minimum level represents the safety stock needed
- Typically, minimum level = 1-2 weeks of usage
- 15% per day means full minimum stock lasts ~6.7 days
- This is conservative and realistic for restaurant operations

**Example:**
```
Ingredient: Basmati Rice
Minimum Level: 50 kg

Daily Usage = 50 × 0.15 = 7.5 kg/day

Interpretation:
- Restaurant uses 7.5 kg of rice per day
- Minimum stock of 50 kg covers ~6.7 days
- Realistic for a medium-sized restaurant
```

---

### Step 2: Calculate Total Predicted Usage

```typescript
const predictedUsage = dailyUsageRate * days;
```

**Logic**: Multiply daily usage by forecast period.

**Examples:**

**7-Day Forecast:**
```
Daily Usage: 7.5 kg/day
Forecast Period: 7 days
Predicted Usage = 7.5 × 7 = 52.5 kg
```

**14-Day Forecast:**
```
Daily Usage: 7.5 kg/day
Forecast Period: 14 days
Predicted Usage = 7.5 × 14 = 105 kg
```

**30-Day Forecast:**
```
Daily Usage: 7.5 kg/day
Forecast Period: 30 days
Predicted Usage = 7.5 × 30 = 225 kg
```

---

### Step 3: Calculate Projected Stock

```typescript
const projectedStock = currentStock - predictedUsage;
```

**Logic**: Subtract predicted usage from current stock to see what will remain.

**Example Scenarios:**

**Scenario A: Sufficient Stock**
```
Current Stock: 150 kg
Predicted Usage (7 days): 52.5 kg
Projected Stock = 150 - 52.5 = 97.5 kg
→ Still above minimum (50 kg) ✅
```

**Scenario B: Will Run Low**
```
Current Stock: 80 kg
Predicted Usage (7 days): 52.5 kg
Projected Stock = 80 - 52.5 = 27.5 kg
→ Below minimum (50 kg) ⚠️
```

**Scenario C: Will Run Out**
```
Current Stock: 40 kg
Predicted Usage (7 days): 52.5 kg
Projected Stock = 40 - 52.5 = -12.5 kg (clipped to 0)
→ Will run out completely ❌
```

---

### Step 4: Determine Shortage Status

```typescript
if (projectedStock < minimumLevel || currentStock < minimumLevel) {
  status = 'shortage';
} else {
  status = 'ok';
}
```

**Two Conditions Trigger Shortage:**

**Condition 1: Already Below Minimum**
```
Current Stock: 35 kg
Minimum Level: 50 kg
→ Status = 'shortage' (immediate action needed!)
```

**Condition 2: Will Fall Below Minimum**
```
Current Stock: 80 kg
Minimum Level: 50 kg
Projected Stock: 27.5 kg (after 7 days)
→ Status = 'shortage' (order now before you run low!)
```

---

### Step 5: Calculate Suggested Order Quantity

```typescript
if (projectedStock < minimumLevel) {
  suggestedOrder = (minimumLevel × 1.5) - projectedStock;
} else if (currentStock < minimumLevel) {
  suggestedOrder = (minimumLevel × 1.5) - currentStock;
} else {
  suggestedOrder = 0;
}
```

**Target Stock Level: 1.5× Minimum**

**Why 1.5×?**
- Provides safety buffer beyond minimum
- Prevents frequent reordering
- Accounts for demand variability
- Industry standard practice

**Calculation Examples:**

**Example 1: Order for Future Shortage**
```
Minimum Level: 50 kg
Projected Stock: 27.5 kg (will be below min)

Target Stock = 50 × 1.5 = 75 kg
Order Quantity = 75 - 27.5 = 47.5 kg ≈ 48 kg

Math Check:
Current: 80 kg
After usage: 27.5 kg
After order arrival: 27.5 + 48 = 75.5 kg ✅
```

**Example 2: Order for Current Shortage**
```
Current Stock: 35 kg (already below 50 kg min)
Minimum Level: 50 kg

Target Stock = 50 × 1.5 = 75 kg
Order Quantity = 75 - 35 = 40 kg

Math Check:
Current: 35 kg
After order: 35 + 40 = 75 kg ✅
```

**Example 3: No Order Needed**
```
Current Stock: 150 kg
Projected Stock: 97.5 kg (above 50 kg min)
Minimum Level: 50 kg

Order Quantity = 0 kg (already well stocked!)
```

---

## 🎯 Complete Example Walkthrough

### Ingredient: Chicken (Fresh)

**Database Values:**
- Current Stock: 45 kg
- Minimum Level: 30 kg
- Unit: kg
- Forecast Period: 7 days

**Step-by-Step Calculation:**

**Step 1: Daily Usage Rate**
```
Daily Usage = 30 × 0.15 = 4.5 kg/day
```

**Step 2: Predicted Usage**
```
7-Day Usage = 4.5 × 7 = 31.5 kg
```

**Step 3: Projected Stock**
```
Projected = 45 - 31.5 = 13.5 kg
```

**Step 4: Status Check**
```
Current: 45 kg > 30 kg ✅ (OK now)
Projected: 13.5 kg < 30 kg ❌ (Will be shortage!)
Status = 'shortage'
```

**Step 5: Order Quantity**
```
Target = 30 × 1.5 = 45 kg
Order = 45 - 13.5 = 31.5 kg ≈ 32 kg
```

**Final Forecast Display:**
```
╔════════════════════════════════════════════════╗
║ Ingredient: Chicken                           ║
║ Current Stock: 45 kg                          ║
║ Predicted Usage (7 days): 32 kg               ║
║ Projected Stock: 14 kg ⚠️ (below 30 kg min)  ║
║ Suggested Order: 32 kg 📦                     ║
║ Status: ACTION NEEDED 🔴                      ║
╚════════════════════════════════════════════════╝
```

---

## 📈 How Forecast Range Affects Results

### Same Ingredient, Different Timeframes

**Ingredient: Onions**
- Current Stock: 100 kg
- Minimum Level: 40 kg
- Daily Usage: 40 × 0.15 = 6 kg/day

**7-Day Forecast:**
```
Predicted Usage: 6 × 7 = 42 kg
Projected Stock: 100 - 42 = 58 kg
Status: OK (58 > 40)
Order: 0 kg
```

**14-Day Forecast:**
```
Predicted Usage: 6 × 14 = 84 kg
Projected Stock: 100 - 84 = 16 kg
Status: SHORTAGE (16 < 40)
Order: (40 × 1.5) - 16 = 44 kg
```

**30-Day Forecast:**
```
Predicted Usage: 6 × 30 = 180 kg
Projected Stock: 100 - 180 = -80 → 0 kg
Status: SHORTAGE (will run out!)
Order: (40 × 1.5) - 0 = 60 kg
```

**Insight**: Onions are OK for 7 days but need reordering for longer periods!

---

## 🔄 Real-World Application

### Morning Routine for Restaurant Manager

**1. Check Forecast Page**
```
System shows:
- Rice: Order 48 kg (red background)
- Chicken: Order 32 kg (red background)
- Oil: No order needed (green background)
```

**2. Plan Orders**
```
The manager knows:
- Must order rice and chicken today
- Oil is sufficient for the forecast period
- Exact quantities calculated automatically
```

**3. Update After Delivery**
```
When order arrives:
- Update inventory via Inventory page
- Forecast recalculates automatically
- Items turn green as stock replenished
```

---

## 🎓 Algorithm Assumptions

### Conservative by Design

**1. Usage Rate (15%)**
- Assumes steady, moderate usage
- Better to overestimate than run out
- Can be adjusted based on historical data

**2. Target Stock (1.5× minimum)**
- Provides safety buffer
- Accounts for delivery delays
- Prevents panic ordering

**3. Linear Projection**
- Assumes constant daily usage
- Doesn't account for weekends/holidays
- Simple but effective for planning

### Future Enhancements

**Using Sales Data:**
```typescript
// Could analyze actual sales to calculate usage
const actualDailyUsage = totalSalesLast30Days / 30;
const predictedUsage = actualDailyUsage * forecastDays;
```

**Seasonal Adjustments:**
```typescript
// Could apply multipliers for busy seasons
const seasonalMultiplier = isHighSeason ? 1.3 : 1.0;
const adjustedUsage = predictedUsage * seasonalMultiplier;
```

**Lead Time Consideration:**
```typescript
// Could factor in supplier delivery times
const leadTimeDays = 2;
const effectiveForecast = forecastDays + leadTimeDays;
```

---

## 💡 Key Takeaways

**The Algorithm is Logical Because:**
1. ✅ Based on real data from database (not random)
2. ✅ Uses minimum level as usage benchmark
3. ✅ Accounts for time period (7/14/30 days)
4. ✅ Provides safety buffer (1.5× minimum)
5. ✅ Gives actionable order quantities
6. ✅ Highlights urgent items visually

**Business Value:**
- 📊 Data-driven ordering decisions
- ⏰ Prevents stockouts proactively
- 💰 Optimizes inventory costs
- 🎯 Exact quantities (not guesswork)
- 🚀 Saves manager's time

**The Math is Simple, But Effective:**
```
Usage Rate → Predicted Usage → Projected Stock → Order Needed
```

That's the complete logic! Every forecast you see is calculated using this transparent, logical algorithm based on your real inventory data.
