#1
SELECT 
    e.Name AS Employee_Name, 
    COUNT(ep.Project_Num_P) AS Total_Projects
FROM Employee e
JOIN Employee_Project ep ON e.Num_E = ep.Employee_Num_E
GROUP BY e.Num_E, e.Name
HAVING COUNT(ep.Project_Num_P) > 1;

#2
SELECT 
    d.Label AS Department_Label, 
    d.Manager_Name, 
    p.Title AS Project_Title
FROM Department d
JOIN Project p ON d.Num_S = p.Department_Num_S;


#3
SELECT 
    e.Name AS Employee_Name, 
    ep.Role
FROM Employee e
JOIN Employee_Project ep ON e.Num_E = ep.Employee_Num_E
JOIN Project p ON ep.Project_Num_P = p.Num_P
WHERE p.Title = 'Website Redesign';

#4
SELECT 
    d.Label AS Department_Label, 
    d.Manager_Name, 
    COUNT(e.Num_E) AS Total_Employees
FROM Department d
LEFT JOIN Employee e ON d.Num_S = e.Department_Num_S
GROUP BY d.Num_S, d.Label, d.Manager_Name
ORDER BY Total_Employees DESC
LIMIT 1;

#5
SELECT 
    e.Name AS Employee_Name, 
    e.Position, 
    d.Label AS Department_Name
FROM Employee e
JOIN Department d ON e.Department_Num_S = d.Num_S
WHERE e.Salary > 60000.00;


#6
SELECT 
    p.Title AS Project_Title, 
    COUNT(ep.Employee_Num_E) AS Employee_Count
FROM Project p
LEFT JOIN Employee_Project ep ON p.Num_P = ep.Project_Num_P
GROUP BY p.Num_P, p.Title;


#7
SELECT 
    e.Name AS Employee_Name, 
    p.Title AS Project_Title, 
    ep.Role
FROM Employee e
JOIN Employee_Project ep ON e.Num_E = ep.Employee_Num_E
JOIN Project p ON ep.Project_Num_P = p.Num_P;


#8
SELECT 
    d.Label AS Department_Label, 
    d.Manager_Name, 
    SUM(e.Salary) AS Total_Salary_Expenditure
FROM Department d
LEFT JOIN Employee e ON d.Num_S = e.Department_Num_S
GROUP BY d.Num_S, d.Label, d.Manager_Name;