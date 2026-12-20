# Why Do Guests Cancel? Reducing Hotel Booking Cancellations

More than **1 in 3 hotel bookings is cancelled**. This project analyses 119,189 real bookings
to find out **which bookings get cancelled** and **what hotels can do about it**.

**Interactive dashboard:** [Tableau Public](https://public.tableau.com/app/profile/harsheet.harsheet/viz/HotelBookingCancellations_17973350288800/Dashboard1)
**Presentation:** [Final presentation (PDF)](Harsheet%20Final%20project%20Data%20Analysis.pdf)

![Dashboard](dashboard.png)

---

## The problem
- **37%** of all bookings were cancelled (44,181 of 119,189)
- **€16.7M** of booked revenue was cancelled in about two years, **39%** of all booked revenue
- A cancelled room often means an empty room, lost revenue and harder planning

## Data
- **Source:** [Hotel Booking Demand](https://www.kaggle.com/datasets/jessemostipak/hotel-booking-demand) (Kaggle),
  originally from Antonio, de Almeida & Nunes (2019), *Hotel booking demand datasets*, Data in Brief 22, 41–49
- **119,390 bookings, 32 columns** from a city hotel and a resort hotel in Portugal
- **Arrivals:** July 2015 – August 2017

## Approach
| Step | Tool | File |
|---|---|---|
| 1. Explore the data | Python (pandas) | [hotel_data_exploration.ipynb](hotel_data_exploration.ipynb) |
| 2. Clean the data | Python (pandas) | [hotel_cleaning.ipynb](hotel_cleaning.ipynb) |
| 3. Load into a database | Python + MySQL | [load_to_mysql.ipynb](load_to_mysql.ipynb) |
| 4. Answer the questions | SQL (MySQL) | [analysis_queries.sql](analysis_queries.sql) |
| 5. Check robustness | Python | [duplicates_check.ipynb](duplicates_check.ipynb) |
| Bookings with 0 guests | removed (not real stays) | 180 |
| 6. Dashboard | Tableau Public | [link](https://public.tableau.com/app/profile/harsheet.harsheet/viz/HotelBookingCancellations_17973350288800/Dashboard1) |

### Data cleaning
| Step | Action | Rows removed |
|---|---|---|
| Missing values | company → booked by company (yes/no); agent → 0 (no agent); children → 0; country → "Unknown" | 0 |
| Bookings with 0 guests | removed (not real stays) | 180 |
| Impossible prices | removed −6.38 € and 5,400 € per night | 2 |
| Placeholder group bookings | removed bookings with more than 4 adults (all 0 €, all cancelled) | 16 |
| Unrealistic children/babies | removed 10 children / 10 babies at 1–2 person prices | 3 |
| "Undefined" categories | meal → "SC" (no meal); segment and channel → "Unknown" | 0 |
| New columns | arrival date, total nights, total guests, revenue (price × nights), lead time groups | – |

**Clean dataset:** 119,189 bookings × 38 columns (201 rows removed, 0.17%).

**Duplicates:** about 32,000 identical rows were **kept**. The data has no booking ID, so they are most
likely separate rooms in group bookings. Every main finding was checked **with and without** them.

## Key findings
### 1. Bookings made far ahead are the most likely to be cancelled
| Booked | Within a week | 1–4 weeks | 1–3 months | 3–6 months | 6–12 months | Over a year |
|---|---|---|---|---|---|---|
| Cancelled | 9.6% | 27.9% | 37.7% | 44.7% | 55.4% | **67.7%** |

### 2. Guests who book directly cancel much less
- Direct bookings: **15%** cancelled · booking websites (online travel agents): **37%**
- Booking websites cause **almost half of all cancellations** (20,735 of 44,181)

### 3. Committed guests rarely cancel
- Repeat guests **15%** vs first-time guests **38%**
- No special requests **48%** vs one request **22%**

### 4. The City Hotel cancels more, mainly because of groups
| % cancelled | City Hotel | Resort Hotel |
|---|---|---|
| All bookings | 42% | 28% |
| Group bookings | 69% | 42% |
| Tour operators | 43% | 15% |
| Revenue lost | €10.9M | €5.8M |

99% of non-refundable bookings were cancelled. Almost all are room blocks from groups and tour operators,
booked about 7 months ahead, so they are released blocks rather than guests losing their money.

Findings 1–3 show **the same pattern in both hotels**.

## Recommendations
1. **Deposit** for bookings made 6+ months ahead, and free cancellation only until 30 days before arrival
2. **Reward direct bookings:** perks on the hotel website and loyalty points only for direct bookings
3. **Engage guests before arrival:** personal welcome message and offers for extras (breakfast, transfer, upgrade)
4. **City Hotel:** groups confirm their room numbers 60 and 30 days before arrival
5. **Resort Hotel:** deposits for early, long holiday stays

**Where to start:** the City Hotel, with 42% cancelled and two thirds of the money lost.

## Robustness check (with vs. without duplicates)
| Finding | With duplicates | Without | Result |
|---|---|---|---|
| Lead time (within a week → over a year) | 9.6% → 67.7% | 8.4% → 40.8% | holds |
| City vs Resort Hotel | 41.8% vs 27.7% | 30.1% vs 23.4% | holds |
| Direct bookings | 15.3% | 14.7% | holds |
| Repeat vs first-time guests | 14.7% vs 37.8% | 7.7% vs 28.3% | holds |
| Groups | 61.1% | 27.1% | depends on duplicates |

## Limitations
- Only two hotels in Portugal, data from 2015–2017
- No booking or guest ID, so duplicates can't be confirmed
- The results show patterns linked to cancellations, not proven causes
- Revenue lost is booked revenue at risk; some rooms were probably re-sold

## Next steps
- Combine factors into booking risk profiles (e.g. early + booking website + no requests)
- Estimate how much each recommendation could save

## How to run
1. Download `hotel_bookings.csv` from [Kaggle](https://www.kaggle.com/datasets/jessemostipak/hotel-booking-demand)
2. Run the notebooks in this order: exploration → cleaning → load_to_mysql → duplicates_check
   (update the file paths at the top of each notebook)
3. For MySQL: create a file `my_keys.py` containing `mypassword = "your_password"` (not included in this repo)
4. Run `analysis_queries.sql` in MySQL Workbench

## Tools
Python (pandas) · MySQL · Tableau Public · Jupyter · Canva

---
*Data Analytics final project · Harsheet · December 2026*
