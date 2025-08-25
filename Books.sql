CREATE DATABASE OnlineBooksDb;
USE OnlineBooksDb
CREATE TABLE Categories (Id INT IDENTITY PRIMARY KEY, Name NVARCHAR(80) NOT NULL);
CREATE TABLE Books (
  Id INT IDENTITY PRIMARY KEY,
  Title NVARCHAR(150) NOT NULL,
  Author NVARCHAR(100) NOT NULL,
  Description NVARCHAR(2000),
  Price DECIMAL(18,2) NOT NULL,
  ImageUrl NVARCHAR(500),
  CategoryId INT NULL FOREIGN KEY REFERENCES Categories(Id)
);
CREATE TABLE Orders (
  Id INT IDENTITY PRIMARY KEY,
  FullName NVARCHAR(120) NOT NULL,
  Email NVARCHAR(120) NOT NULL,
  Address NVARCHAR(200) NOT NULL,
  City NVARCHAR(50),
  ZipCode NVARCHAR(20),
  CreatedAt DATETIME NOT NULL DEFAULT GETDATE(),
  Total DECIMAL(18,2) NOT NULL
);
CREATE TABLE OrderItems (
  Id INT IDENTITY PRIMARY KEY,
  OrderId INT FOREIGN KEY REFERENCES Orders(Id),
  BookId INT FOREIGN KEY REFERENCES Books(Id),
  Quantity INT NOT NULL,
  UnitPrice DECIMAL(18,2) NOT NULL
);

USE OnlineBookStoreDb;

-- Insert Categories
INSERT INTO Categories (Name) VALUES 
('Programming'),
('Databases'),
('Fiction'),
('Science'),
('History');

-- Insert 50 Books
INSERT INTO Books (Title, Author, Description, Price, ImageUrl, CategoryId) VALUES
('ASP.NET Core in Action', 'Andrew Lock', 'Comprehensive guide to ASP.NET Core development.', 45.99, '/images/sample/aspnetcore.jpg', 1),
('Pro C# 10 and .NET 6', 'Andrew Troelsen', 'Deep dive into C# and .NET platform.', 55.00, '/images/sample/csharp.jpg', 1),
('Entity Framework Core in Action', 'Jon P Smith', 'Learn Entity Framework Core with real-world examples.', 42.50, '/images/sample/efcore.jpg', 2),
('SQL Server 2019 Administration', 'William Assaf', 'Administer and optimize SQL Server 2019.', 60.00, '/images/sample/sql.jpg', 2),
('Clean Code', 'Robert C. Martin', 'Handbook of agile software craftsmanship.', 40.00, '/images/sample/cleancode.jpg', 1),
('Design Patterns', 'Erich Gamma', 'Reusable object-oriented software patterns.', 38.00, '/images/sample/designpatterns.jpg', 1),
('The Pragmatic Programmer', 'Andrew Hunt, David Thomas', 'Classic guide to software craftsmanship.', 44.00, '/images/sample/pragprog.jpg', 1),
('Database Design for Mere Mortals', 'Michael J. Hernandez', 'Relational database design principles.', 35.99, '/images/sample/dbdesign.jpg', 2),
('Data Science from Scratch', 'Joel Grus', 'Introduction to data science concepts.', 47.50, '/images/sample/datasci.jpg', 4),
('A Brief History of Time', 'Stephen Hawking', 'Science classic on time and the universe.', 20.00, '/images/sample/time.jpg', 4),
('The Martian', 'Andy Weir', 'Survival story set on Mars.', 15.00, '/images/sample/martian.jpg', 3),
('Dune', 'Frank Herbert', 'Science fiction masterpiece.', 18.50, '/images/sample/dune.jpg', 3),
('1984', 'George Orwell', 'Dystopian novel of a totalitarian regime.', 12.00, '/images/sample/1984.jpg', 3),
('Brave New World', 'Aldous Huxley', 'Futuristic society with engineered humans.', 13.50, '/images/sample/bravenew.jpg', 3),
('Sapiens', 'Yuval Noah Harari', 'History of humankind.', 25.00, '/images/sample/sapiens.jpg', 5),
('Homo Deus', 'Yuval Noah Harari', 'Future of humanity and AI.', 27.00, '/images/sample/homodeus.jpg', 5),
('Guns, Germs, and Steel', 'Jared Diamond', 'History of civilizations.', 30.00, '/images/sample/guns.jpg', 5),
('The Lean Startup', 'Eric Ries', 'Build startups with validated learning.', 32.00, '/images/sample/startup.jpg', 1),
('Refactoring', 'Martin Fowler', 'Improving design of existing code.', 37.00, '/images/sample/refactor.jpg', 1),
('Test Driven Development', 'Kent Beck', 'Guide to TDD practices.', 29.99, '/images/sample/tdd.jpg', 1),
('Microservices in .NET', 'Christian Horsdal Gammelgaard', 'Build microservices with .NET.', 48.00, '/images/sample/microservices.jpg', 1),
('C# in Depth', 'Jon Skeet', 'Advanced guide to C# language.', 46.00, '/images/sample/csharpdepth.jpg', 1),
('Pro ASP.NET Core MVC 2', 'Adam Freeman', 'Comprehensive ASP.NET Core MVC reference.', 52.00, '/images/sample/mvc.jpg', 1),
('Head First Design Patterns', 'Eric Freeman', 'Visual guide to design patterns.', 34.00, '/images/sample/headfirst.jpg', 1),
('Introduction to Algorithms', 'Thomas H. Cormen', 'The classic algorithms reference.', 65.00, '/images/sample/algorithms.jpg', 4),
('Artificial Intelligence: A Modern Approach', 'Stuart Russell', 'AI concepts and practices.', 70.00, '/images/sample/ai.jpg', 4),
('Deep Learning', 'Ian Goodfellow', 'Bible of deep learning.', 75.00, '/images/sample/deeplearning.jpg', 4),
('Python Crash Course', 'Eric Matthes', 'Hands-on Python programming.', 33.00, '/images/sample/python.jpg', 1),
('Learning JavaScript Design Patterns', 'Addy Osmani', 'JS design patterns explained.', 29.50, '/images/sample/jsdesign.jpg', 1),
('Effective Java', 'Joshua Bloch', 'Best practices for Java.', 45.00, '/images/sample/java.jpg', 1),
('Kubernetes Up & Running', 'Brendan Burns', 'Practical Kubernetes guide.', 50.00, '/images/sample/k8s.jpg', 4),
('Cloud Native .NET', 'Derek Comartin', 'Building cloud apps in .NET.', 44.50, '/images/sample/cloudnet.jpg', 1),
('You Don’t Know JS', 'Kyle Simpson', 'JavaScript deep dive.', 28.00, '/images/sample/ydkjs.jpg', 1),
('Cracking the Coding Interview', 'Gayle Laakmann McDowell', 'Coding interview preparation.', 40.00, '/images/sample/interview.jpg', 1),
('Algorithms Unlocked', 'Thomas Cormen', 'Simplified algorithms.', 22.00, '/images/sample/algounlock.jpg', 4),
('Hands-On Machine Learning', 'Aurélien Géron', 'ML with Scikit-Learn & TensorFlow.', 55.00, '/images/sample/ml.jpg', 4),
('SQL Queries for Mere Mortals', 'John L. Viescas', 'SQL query patterns.', 31.00, '/images/sample/sqlqueries.jpg', 2),
('The Art of Computer Programming', 'Donald Knuth', 'Legendary CS series.', 100.00, '/images/sample/taocp.jpg', 4),
('Code Complete', 'Steve McConnell', 'Software construction guide.', 45.00, '/images/sample/codecomplete.jpg', 1),
('Patterns of Enterprise Application Architecture', 'Martin Fowler', 'Enterprise patterns reference.', 48.00, '/images/sample/poeaa.jpg', 1),
('Domain-Driven Design', 'Eric Evans', 'DDD principles.', 47.50, '/images/sample/ddd.jpg', 1),
('Building Microservices', 'Sam Newman', 'Microservices patterns.', 49.99, '/images/sample/micro.jpg', 1),
('Continuous Delivery', 'Jez Humble', 'Release automation strategies.', 42.00, '/images/sample/cd.jpg', 1),
('Agile Estimating and Planning', 'Mike Cohn', 'Agile planning guide.', 35.00, '/images/sample/agile.jpg', 1),
('Extreme Programming Explained', 'Kent Beck', 'XP principles.', 29.00, '/images/sample/xp.jpg', 1),
('Lean Software Development', 'Mary Poppendieck', 'Lean practices in software.', 32.00, '/images/sample/lean.jpg', 1),
('Rework', 'Jason Fried', 'Business and startup lessons.', 27.00, '/images/sample/rework.jpg', 5),
('Hooked', 'Nir Eyal', 'Psychology of habit-forming products.', 26.00, '/images/sample/hooked.jpg', 5),
('Outliers', 'Malcolm Gladwell', 'Success factors in people.', 28.50, '/images/sample/outliers.jpg', 5);
select *from Books