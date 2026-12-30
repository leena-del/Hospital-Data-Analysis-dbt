SELECT
    -- Patient ID
    CAST(Patient_ID AS TEXT) AS patient_id,

    -- Age
    Age,

    -- Gender: Female → 0, Male → 1
    CASE
        WHEN Gender = 'Female' THEN 0
        WHEN Gender = 'Male' THEN 1
        ELSE NULL
    END AS gender,

    -- Condition
    Condition,

    -- Procedure
    Procedure,

    -- Cost
    Cost AS cost,

    -- Length_of_Stay: convert numbers to words
    CASE
        WHEN Length_of_Stay = 1 THEN 'one'
        WHEN Length_of_Stay = 2 THEN 'two'
        WHEN Length_of_Stay = 3 THEN 'three'
        WHEN Length_of_Stay = 4 THEN 'four'
        WHEN Length_of_Stay = 5 THEN 'five'
        WHEN Length_of_Stay = 6 THEN 'six'
        WHEN Length_of_Stay = 7 THEN 'seven'
        WHEN Length_of_Stay = 8 THEN 'eight'
        WHEN Length_of_Stay = 9 THEN 'nine'
        WHEN Length_of_Stay = 10 THEN 'ten'
        ELSE CAST(Length_of_Stay AS TEXT)
    END AS length_of_stay,

    -- Readmission: True → 0, False → 1
    CASE
        WHEN LOWER(TRIM(Readmission)) = 'true' THEN 0
        WHEN LOWER(TRIM(Readmission)) = 'false' THEN 1
        ELSE NULL
    END AS readmission,

    -- Outcome
    Outcome,

    -- Satisfaction: convert numbers to descriptive text
    CASE
        WHEN Satisfaction::INTEGER = 1 THEN 'Very Dissatisfied'
        WHEN Satisfaction::INTEGER = 2 THEN 'Dissatisfied'
        WHEN Satisfaction::INTEGER = 3 THEN 'Neutral'
        WHEN Satisfaction::INTEGER = 4 THEN 'Satisfied'
        WHEN Satisfaction::INTEGER = 5 THEN 'Very Satisfied'
        ELSE 'Unknown'
    END AS satisfaction

FROM {{ source('kaggle_data', 'patient') }}