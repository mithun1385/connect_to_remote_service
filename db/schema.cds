namespace demo;

entity Employees {
    
    key id: Integer;
    name:String;
    orders : Association to many Orders
                on orders.employeeID = $self.id;
}

using { northwind } from '../srv/external/northwind';

entity Orders as projection on northwind.Orders{
    key OrderID as id,
        EmployeeID as employeeID,
        ShipName as ShipName,
        ShipAddress as ShipAddress

}