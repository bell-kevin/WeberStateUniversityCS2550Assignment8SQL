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
SELECT
    s.studentid,
    s.firstname,
    s.lastname,
    COUNT(DISTINCT c.courseid) AS numberofcourses
FROM
         students s
    INNER JOIN registration r ON r.studentid = s.studentid
    INNER JOIN sections     sec ON sec.sectionid = r.sectionid
    INNER JOIN courses      c ON c.courseid = sec.courseid
WHERE
    c.subjectcode = 'CS'
GROUP BY
    s.studentid,
    s.firstname,
    s.lastname
HAVING
    COUNT(DISTINCT c.courseid) = (
        SELECT
            MAX(course_count)
        FROM
            (
                SELECT
                    COUNT(DISTINCT c.courseid) AS course_count
                FROM
                         students s
                    INNER JOIN registration r ON r.studentid = s.studentid
                    INNER JOIN sections     sec ON sec.sectionid = r.sectionid
                    INNER JOIN courses      c ON c.courseid = sec.courseid
                WHERE
                    c.subjectcode = 'CS'
                GROUP BY
                    s.studentid
            )
    )
ORDER BY
    s.studentid;

--5
SELECT
    p.city,
    p.state  AS st,
    COUNT(*) AS numprofessors
FROM
         professor p
    INNER JOIN sections sec ON sec.professorid = p.professorid
    INNER JOIN courses  c ON c.courseid = sec.courseid
WHERE
    c.subjectcode = 'NET'
GROUP BY
    p.city,
    p.state
HAVING
    COUNT(*) = (
        SELECT
            MAX(prof_count)
        FROM
            (
                SELECT
                    COUNT(*) AS prof_count
                FROM
                         professor p
                    INNER JOIN sections sec ON sec.professorid = p.professorid
                    INNER JOIN courses  c ON c.courseid = sec.courseid
                WHERE
                    c.subjectcode = 'NET'
                GROUP BY
                    p.city,
                    p.state
            )
    )
ORDER BY
    p.city,
    p.state;

--6
