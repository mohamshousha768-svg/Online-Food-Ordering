# Entity Relationship Diagram

The diagrams below are taken from the project documentation (`online food ordering.docx`, section 3 Database Design). Every entity, attribute and relationship shown here is stated in that document.

## 1. Conceptual design (section 3.1.1)

Seven entity sets, drawn in the document as: Restaurant 1:N Food Item, Food Item M:N Customer through the `Order` relationship, Restaurant 1:N Delivery Info, Restaurant M:N Area, and Area N:1 City.

```mermaid
erDiagram
    RESTAURANT {
        int Res_ID
        varchar Name
        varchar Phone
        decimal Rating
    }
    FOOD_ITEM {
        int Item_ID
        varchar Name
        varchar Kind
        decimal Size_price
        decimal M_price
        decimal L_price
        decimal Combo_price
    }
    CUSTOMER {
        varchar Mail
        varchar Phone
        varchar F_Name
        varchar M_Name
        varchar L_Name
    }
    ORDER {
        int Ord_ID
        datetime Date
        decimal Bill
        varchar Payment_type
        int No_Item
    }
    DELIVERY_INFO {
        decimal Min_Cost
        decimal Fees
        varchar Time
    }
    AREA {
        int Area_ID
        varchar Area_Name
    }
    CITY {
        varchar C_Name
        int Postal_code
    }

    RESTAURANT ||--o{ FOOD_ITEM : "has"
    FOOD_ITEM }o--o{ CUSTOMER : "Order"
    RESTAURANT ||--o{ DELIVERY_INFO : "Enable"
    RESTAURANT }o--o{ AREA : "In"
    CITY ||--o{ AREA : "Include"
```

In the document, `Order` is drawn as a relationship between Food Item and Customer, carrying its own attributes (Ord_ID, Date, Bill, Payment type, No_Item). It is shown here as a box because Mermaid ER diagrams have no relationship diamonds. Section 3.1.2 also describes Order as an entity with those attributes.

Notes on the conceptual design:

* `Size_price` is a composite attribute of Food Item, made of `M_price`, `L_price` and `Combo_price`.
* `Name` is a composite attribute of Customer, made of `F_Name`, `M_Name` and `L_Name`.
* Area holds `Area_ID` and `Area_Name`; City holds `C_Name` and `Postal_code`.

## 2. Relational schema after normalization (section 3.2.1)

The M:N relationships are resolved with a bridge table (`In_Area` for Restaurant and Area) and `Order_Details` for Orders and Food Items, and the composite size prices move into their own `Item_Price` table.

```mermaid
erDiagram
    CITY {
        int Postal_code PK
        varchar C_Name
    }
    AREA {
        int Area_ID PK
        varchar Area_Name
        int Postal_code FK
    }
    RESTAURANT {
        int Res_ID PK
        varchar Phone
        decimal Rateing
        varchar Name
    }
    IN_AREA {
        int Area_ID PK, FK
        int Res_ID PK, FK
    }
    FOOD_ITEM {
        int Item_ID PK
        int Res_ID FK
        varchar Name
        varchar Kind
    }
    ITEM_PRICE {
        int Price_ID PK
        int Item_ID FK
        varchar Size
        decimal Price
    }
    CUSTOMER {
        varchar Mail PK
        varchar Phone
        varchar F_Name
        varchar M_Name
        varchar L_Name
    }
    ORDERS {
        int Ord_ID PK
        varchar Mail FK
        decimal Bill
        datetime Date
        int No_item
        varchar Payment_way
    }
    ORDER_DETAILS {
        int Details_ID PK
        int Item_ID FK
        int Ord_ID FK
        int Quantity
    }
    DELIVERY_INFO {
        int Res_ID PK, FK
        decimal Min_cost
        decimal Fees
        varchar Time
    }

    CITY ||--o{ AREA : "Include"
    AREA ||--o{ IN_AREA : "In"
    RESTAURANT ||--o{ IN_AREA : "In"
    RESTAURANT ||--o{ FOOD_ITEM : "has"
    FOOD_ITEM ||--o{ ITEM_PRICE : "sized price"
    CUSTOMER ||--o{ ORDERS : "places"
    ORDERS ||--o{ ORDER_DETAILS : "contains"
    FOOD_ITEM ||--o{ ORDER_DETAILS : "appears in"
    RESTAURANT ||--o| DELIVERY_INFO : "Enable"
```

The same ten tables, with their columns, keys and foreign keys, are in [`schema.sql`](schema.sql).

## Entity descriptions (section 3.1.2)

| Entity | Attributes |
| --- | --- |
| Restaurant | Res_ID, Name, Phone, Rating |
| Food Item | Item_ID, Name, Kind, Size_price |
| Customer | F_Name, M_Name, L_Name, Mail, Phone |
| Order | Ord_ID, Date, Bill, Payment Type, No_Item |
| Delivery info | Min_Cost, Fees, Time |
| Area | Area_ID, Area_Name |
| City | C_Name, Postal code |
