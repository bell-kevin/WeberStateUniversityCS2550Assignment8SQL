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
SELECT
    c.subjectdescription,
    c.coursenumber as cours,
    c.subjectcode as subj,
    sec.capacity,
    sec.sectionid
FROM
         courses c
    INNER JOIN sections sec ON sec.courseid = c.courseid
WHERE
    sec.sectionstartdate = (
        SELECT
            MAX(sectionstartdate)
        FROM
            sections
    )
ORDER BY
    c.subjectcode,
    c.coursenumber;

--3
SELECT
    c.subjectdescription,
    c.subjectcode as sub,
    c.coursenumber as cours,
    SUM(sec.capacity) AS totalcapacity
FROM
         courses c
    INNER JOIN sections sec ON sec.courseid = c.courseid
WHERE
    c.subjectcode = 'NET'
GROUP BY
    c.subjectdescription,
    c.subjectcode,
    c.coursenumber
HAVING
    SUM(sec.capacity) > (
        SELECT
            AVG(capacity)
        FROM
            sections
        WHERE
            courseid IN (
                SELECT
                    courseid
                FROM
                    courses
                WHERE
                    subjectcode = 'NET'
            )
    )
ORDER BY
    c.subjectcode,
    c.coursenumber;

--4
