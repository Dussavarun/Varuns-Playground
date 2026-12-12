USE workshop_lab;

CREATE OR REPLACE PROCEDURE GetWorkshopRegistrationSummary()
BEGIN
    SELECT
        w.workshop_id,
        w.workshop_name,
        COUNT(r.registration_id) AS total_registrations,
        SUM(CASE WHEN r.status = 'Registered' THEN 1 ELSE 0 END) AS confirmed_registrations,
        SUM(CASE WHEN r.status = 'Cancelled' THEN 1 ELSE 0 END) AS cancelled_registrations
    FROM workshops w
    LEFT JOIN registrations r
        ON w.workshop_id = r.workshop_id
    GROUP BY w.workshop_id, w.workshop_name;
END 


