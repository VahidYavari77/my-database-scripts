
--1=> نام و قیمت محصولاتی که قیمت شان بیشتر از 500 دلار است
SELECT P.Name,P.Price FROM dbo.Products P WHERE P.Price>500

--2=> مجموع مبلغ سفارشات ثبت شده در هر سال 
SELECT YEAR(O.OrderDate)AS N'سال' , SUM(O.TotalAmount)AS N'مجموع مبلغ سفارشات هر سال' FROM dbo.Orders O
GROUP BY YEAR(O.OrderDate)

--3=>  مجموع فروش (مجموع مبلغ سفارشات) برای هر دسته بندی 
SELECT C.Name,SUM(O.TotalAmount) AS N'مجموع مبلغ سفارشات هر دسته بندی' FROM dbo.Orders O JOIN dbo.Products P ON O.ProductId=P.Id JOIN dbo.Categories C ON C.Id=P.CategoryId
GROUP BY C.Name


--4=> نام محصولات وقیمت آن ها به ترتیب از قیمت بالا به پایین
SELECT P.Name, P.Price FROM dbo.Products P ORDER BY P.Price DESC

--5=> تعداد سفارشاتی که هر مشتری ثبت کرده است

SELECT O.CustomerId,C.Name,COUNT(O.CustomerId)N'تعداد سفارشات هر مشتری ' FROM dbo.Orders O JOIN dbo.Customers C ON O.CustomerId=C.Id
GROUP BY O.CustomerId,C.Name

--6=> متوسط قیمت محصولات هر دسته بندی

SELECT P.CategoryId ,C.Name ,AVG(P.Price)AS N'متوسط قیمت محصولات هر دسته بندی' FROM dbo.Products P JOIN dbo.Categories C ON P.CategoryId=C.Id
GROUP BY P.CategoryId ,C.Name

--7=> نام محصولات ودسته بندی آنها به ترتیب الفبا

SELECT C.Name,P.Name FROM dbo.Categories C JOIN DBO.Products P ON C.Id=P.CategoryId
ORDER BY C.Name,P.Name

--8=>مجموع مبلغ سفارشات ثبت شده در هر دسته بندی در سال 2023
SELECT C.Name, YEAR(O.OrderDate)AS N'سال' , SUM(O.TotalAmount)AS N'مجموع مبلغ سفارشات هر دسته بندی' FROM dbo.Orders O JOIN dbo.Products P 
ON O.ProductId=P.Id JOIN dbo.Categories C ON P.CategoryId=C.Id
GROUP BY C.Name,YEAR(O.OrderDate)
HAVING YEAR(O.OrderDate)=2023

--9=> تعداد سفارشاتی که در هرماه از سال ثبت شده است
SELECT YEAR(O.OrderDate)AS N'سال سفارش' ,MONTH(O.OrderDate)AS N'ماه سفارش',COUNT(*)AS N'تعداد سفارش' FROM dbo.Orders O
GROUP BY YEAR(O.OrderDate) ,MONTH(O.OrderDate)
ORDER BY YEAR(O.OrderDate) ,MONTH(O.OrderDate)

--10=> مجموع فروش (مجموع مبلغ سفارشات)برای هر مشتری
SELECT O.CustomerId ,C.Name,COUNT(*)AS N'تعداد سفارش',SUM(O.TotalAmount)AS N'مجموع مبلغ سفارشات هر مشتری' FROM  dbo.Customers C JOIN dbo.Orders O ON C.Id=O.CustomerId
GROUP BY O.CustomerId ,C.Name

--11=>نام دسته بندی وتعداد سفارشات ثبت شده در هر دسته بندی
SELECT C.Name, COUNT(O.Id)AS N'تعداد سفارشات ثبت شده در هر دسته بندی' FROM dbo.Categories C JOIN dbo.Products P ON C.Id=P.CategoryId JOIN dbo.Orders O ON P.Id=O.ProductId
GROUP BY C.Name 

--12=>  نام و تعداد سفارشات هر مشتری به ترتیب تعداد سفارشات از زیاد به کم
SELECT C.Name, COUNT(O.Id)AS N'تعداد سغارشات مشتری' FROM dbo.Customers C JOIN dbo.Orders O ON C.Id=O.CustomerId
GROUP BY C.Name
ORDER BY COUNT(O.Id) DESC
--13=> تعداد سفارشات ثبت شده در هر سال
SELECT YEAR(O.OrderDate) AS N'سال سفارش ', COUNT(O.ID)AS N'تعداد سفارش' FROM dbo.Orders O
GROUP BY YEAR(O.OrderDate)

--14=>نام محصولات و تعداد خریداران هر محصول به ترتیب تعداد خریداران از زیاد به کم
SELECT  P.Name ,COUNT(O.CustomerId)AS N'تعداد خریداران ' FROM dbo.Products P JOIN dbo.Orders O ON P.Id=O.ProductId JOIN DBO.Customers C ON O.CustomerId=C.Id
GROUP BY P.Name 
ORDER BY COUNT(O.CustomerId) DESC

