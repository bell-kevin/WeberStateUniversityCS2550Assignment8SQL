--Kevin Bell
--Dr. Robert Ball
--Weber State University
--Computer Science 2550
--SQL Assignment 8
--Summer 2023

--1
SELECT
    firstname,
    lastname,
    to_char(admissiondate, 'Mon DD YYYY HH:MI') AS dateadmitted,
    streetaddress,
    city,
    state as st,
    zip
FROM
    students
WHERE
    admissiondate = (
        SELECT
            MAX(admissiondate)
        FROM
            students
    )
ORDER BY
    lastname,
    firstname;

--2
