# Student Voice and Feedback Management System

## Project Overview
The Student Voice and Feedback Management System is a relational database project developed as part of the IT-6004 Database Management course at St. Francis College.

The purpose of this project is to organize student feedback, course information, instructor details, and enrollment records in a structured database. It helps academic administrators review student experiences and identify courses that may need improvement.

## Project Objectives
- Organize student, instructor, course, enrollment, and feedback information.
- Create relationships between database tables using primary and foreign keys.
- Retrieve feedback using SQL JOIN operations.
- Calculate average ratings for individual courses.
- Identify the highest- and lowest-rated courses.

## Technologies Used
- MySQL
- MySQL Workbench
- SQL
- Crow's Foot Entity-Relationship Diagram (ERD)

## Database Structure
The project uses five relational tables:

##Description 
Students: Stores student information. 
Instructors: Stores instructor details and departments. 
Courses: Stores course information and assigned instructors. 
Enrollments: Connects students with the courses they take. 
Feedback: Stores student ratings and comments about courses. 

Database name: campus_pulse_db

## SQL Implementation
Three main SQL analyses were developed:

1. **Student Feedback Detail:** Uses JOIN operations to combine student, course, instructor, and feedback information.
2. **Average Course Ratings:** Calculates the average rating and feedback count for each course.
3. **Highest and Lowest Rated Courses:** Identifies courses with the highest and lowest average ratings.

## Sample Results

Course: Average Rating 
Database Systems: 5.00 
Database Management: 4.67 
Business Analytics: 4.50 
Data Visualization: 3.50 
Information Technology: 2.50 

*Note: All student names and feedback entries are demonstration data, not actual student evaluations.*

## Project Files
- MySQL Workbench ER diagram (.mwb)
- SQL project script (.sql)
- Project presentation (.pdf)

## Key Learning Outcomes
- Relational database design
- Primary keys and foreign keys
- Database normalization concepts
- SQL JOIN operations
- Aggregate functions and GROUP BY
- Database reporting and analysis

## Future Improvements
- Add administrator login and access controls.
- Introduce additional report filters.
- Improve privacy and security controls.
- Analyze feedback across multiple semesters.

## Author
Kavita Goyal

Master's in Computer Science  
St. Francis College  
Course: IT-6004 Database Management
