namespace CAPBookShop;

using
{
    managed,
    cuid,
    sap.common.Currencies
}
from '@sap/cds/common';

using { Attachments } from '@cap-js/attachments';

type enum_OrderStatusode : String(1) enum
{
    orderProcessing = 'O';
    delivered = 'D';
    itemReceived = 'R';
    cancelled = 'C';
}

type enum_BookStatus : String(1) enum
{
    available = 'A';
    outOfStock = 'O';
    discontinued = 'D';
    lowStock = 'L';

}

entity ZI_AJ_AUTHORS : managed
{
    key authorId : UUID;
    authorEmail : String(1000);
    authorName : String(250) not null
        @mandatory;
    authorPhone : String(12);
    fileName : String;
    fileType : String;
    content : LargeBinary;
    to_books : Composition of many ZI_AJ_BOOKS on to_books.author = $self;
    attachments: Composition of many Attachments;

    // Count total books
    virtual totalBooks : Integer;
}

entity ZI_AJ_BOOKS : managed
{
    key bookId : UUID
        @mandatory;
    volumeNumber : Integer not null
        @mandatory;            
    bookTitle : String(250) not null
        @mandatory;    
    bookDescription : localized String(1000);
    bookImage : String(1000);
    bookPrice : Decimal(10,2) not null
        @mandatory;
    bookCurrency : Association to one Currencies
        @mandatory;
    bookPublishedDate : Date not null
        @mandatory;
    bookSold : Integer @default: 0;
    bookStock : Integer @default: 0;
    bookGenre : String(250);
    bookPages : Integer;
    status : Association to one ZI_AJ_BOOkSTATUS;
    author : Association to one ZI_AJ_AUTHORS;
    genre : Association to one ZI_AJ_GENRES;
}

entity ZI_AJ_GENRES : cuid, managed
{
    genreName : String(250) not null
        @mandatory;
    genreDescription : String(1000);
}

entity ZI_AJ_BOOkSTATUS : managed
{
    key code : enum_BookStatus;
        criticality : Integer;
        displayText : String(20);
}

entity OrderStatus
{
    key orderStatusId : UUID;
        orderStatus : enum_OrderStatusode;
        orderStatusDescription : String(20);
}

entity ZI_AJ_PURCH: managed, cuid{
    itemQuantity : Integer;
    itemPrice : Decimal(10,2);
    itemTotalPrice : Decimal(10,2);
    custname : String(250) @cds.on.insert : $user.name;
    orderDate : DateTime @cds.on.insert : $now;
    orderTime : Time @cds.on.insert : $now;
    deliveryDate: DateTime @cds.on.insert : $now;
    deliveryTime: Time @cds.on.insert : $now;

    
    //Associations
    itemStatus : Association to one OrderStatus;
    itemCurrency : Association to one Currencies;    
    author : Association to one ZI_AJ_AUTHORS;
    book : Association to one ZI_AJ_BOOKS;

}