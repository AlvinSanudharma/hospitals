SELECT doctors.full_name,
COUNT(patients.patient_id) AS patient_count 
FROM doctors JOIN appointments
ON doctors.doctor_id = appointments.doctor_id
INNER JOIN patients 
ON patients.patient_id = appointments.patient_id
GROUP BY doctors.doctor_id
ORDER BY patient_count DESC LIMIT 1
