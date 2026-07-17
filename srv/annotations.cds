using CAPBookShopService from './service';

annotate CAPBookShopService.Author with {

    authorId
        @Common.Label : '{i18n>AuthorID}'
        @mandatory : true
        @title: '{i18n>AuthorID}'
        @description: '{i18n>AuthorID}';

    authorName
        @Common.Label : '{i18n>AuthorName}'
        @title: '{i18n>AuthorName}'
        @description: '{i18n>AuthorName}'        
        @mandatory : true;

    authorEmail
        @Common.Label : '{i18n>AuthorEmail}'
        @title: '{i18n>AuthorEmail}'
        @description: '{i18n>AuthorEmail}';    


    authorPhone
        @Common.Label : '{i18n>AuthorPhone}'
        @title: '{i18n>AuthorPhone}'
        @description: '{i18n>AuthorPhone}';   

    fileName
        @Common.Label : '{i18n>FileName}'
        @title: '{i18n>FileName}'
        @description: '{i18n>FileName}';

    fileType
        @Common.Label : '{i18n>FileType}'
        @title: '{i18n>FileType}'
        @description: '{i18n>FileType}'
        @Core.isMediaType : true;     

    content
        @Common.Label : '{i18n>FileContent}'
        @title: '{i18n>FileContent}'
        @description: '{i18n>FileContent}'
        @Core.MediaType: fileType
        @Core.ContentDisposition.Filename : fileName
        @Core.AcceptableMediaTypes: ['application/pdf', 'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet', 'text/csv'];


};

annotate CAPBookShopService.Book with {

    bookId 
        @Common.Label : '{i18n>BookID}'
        @title: '{i18n>BookID}'
        @description: '{i18n>BookID}'
        @mandatory : true;

    volumeNumber
        @Common.Label : '{i18n>volumeNumber}'
        @title: '{i18n>volumeNumber}'
        @description: '{i18n>volumeNumber}'
        @mandatory : true;

    bookTitle
        @Common.Label : '{i18n>BookTitle}'
        @title: '{i18n>BookTitle}'
        @description: '{i18n>BookDescription}'
        @mandatory : true;

    bookDescription
        @Common.Label : '{i18n>BookDescriptionDescription}'
        @title: '{i18n>BookDescriptionDescription}'
        @description: '{i18n>BookDescriptionDescription}';
    
    bookGenre
        @Common.Label : '{i18n>BookGenre}'
        @title: '{i18n>BookGenre}'
        @description: '{i18n>BookGenre}';
    
    bookStock
        @Common.Label : '{i18n>BookStock}'
        @title: '{i18n>BookStock}'
        @description: '{i18n>BookStock}';

    bookPrice
        @Common.Label : '{i18n>BookPrice}'
        @title : '{i18n>BookPrice}'
        @description : '{i18n>BookPrice}'
        @mandatory : true;

    bookCurrency
        @Common.Label : '{i18n>BookCurrency}'
        @title : '{i18n>BookCurrency}'
        @description : '{i18n>BookCurrency}'
        @mandatory : true;
    
    bookPublishedDate
        @Common.Label : '{i18n>BookPublishDate}'
        @title : '{i18n>BookPublishDate}'
        @description : '{i18n>BookPublishDate}'        
        @mandatory : true;

    bookSold
        @Common.Label : '{i18n>BookSold}'
        @title : '{i18n>BookSold}'
        @description : '{i18n>BookSold}'           
        @readonly : true;        

    bookPages
        @Common.Label : '{i18n>BookPages}'
        @title : '{i18n>BookPages}'
        @description : '{i18n>BookPages}';

    //Association
    authorId
        @Common.Label : '{i18n>AuthorID}'
        @readonly : true
        @title: '{i18n>AuthorID}'
        @description: '{i18n>AuthorID}';

    authorName
        @Common.Label : '{i18n>AuthorName}'
        @title: '{i18n>AuthorName}'
        @description: '{i18n>AuthorName}'        
        @readonly : true;

    authorEmail
        @Common.Label : '{i18n>AuthorEmail}'
        @title: '{i18n>AuthorEmail}'
        @description: '{i18n>AuthorEmail}'
        @readonly : true;    


    authorPhone
        @Common.Label : '{i18n>AuthorPhone}'
        @title: '{i18n>AuthorPhone}'
        @description: '{i18n>AuthorPhone}'
        @readonly : true; 

}

annotate CAPBookShopService.Book with actions {
        changeBookStatus        
        ( newBookStatus 
            @(  
                Common.Label : '{i18n>BookStatus}',
                Common.ValueList : {
                    $Type : 'Common.ValueListType',
                    CollectionPath : 'BookStatus',
                    Parameters : [
                        {
                            $Type : 'Common.ValueListParameterInOut',
                            LocalDataProperty : status_code,
                            ValueListProperty : 'code',
                        },
                        {
                            $Type : 'Common.ValueListParameterDisplayOnly',
                            ValueListProperty : 'displayText',
                        },
                        {
                            $Type : 'Common.ValueListParameterDisplayOnly',
                            ValueListProperty : 'criticality',
                        },
                    ],
                }
            )
        );
         
}

annotate CAPBookShopService.Genres with {

    genreName
        @Common.Label : '{i18n>GenreName}'
        @title  :   '{i18n>GenreName}'
        @description : '{i18n>GenreName}'
        @mandatory : true;    

    genreDescription
        @Common.Label : '{i18n>GenreDescription}'
        @title  :   '{i18n>GenreDescription}'
        @description : '{i18n>GenreDescriptionDescription}'
        @mandatory : true;

}

annotate CAPBookShopService.PurchaseOrder with {
    itemQuantity 
        @Common.Label : '{i18n>ItemQuantity}'
        @title  :   '{i18n>ItemQuantity}'
        @description : '{i18n>ItemQuantity}';
    itemPrice
        @Common.Label : '{i18n>ItemPrice}'
        @title  :   '{i18n>ItemPrice}'
        @description : '{i18n>ItemPriceDescription}';    
    itemTotalPrice 
        @Common.Label : '{i18n>ItemTotalPrice}'
        @title  :   '{i18n>ItemTotalPrice}'
        @description : '{i18n>ItemTotalPriceDescription}';    
    custname 
        @Common.Label : '{i18n>CustomerName}'
        @title  :   '{i18n>CustomerName}'
        @description : '{i18n>CustomerName}';    
    orderDate 
        @Common.Label : '{i18n>itemOrderDate}'
        @title  :   '{i18n>itemOrderDate}'
        @description : '{i18n>itemOrderDate}';    
    orderTime
        @Common.Label : '{i18n>itemOrderTime}'
        @title  :   '{i18n>itemOrderTime}'
        @description : '{i18n>itemOrderTime}';    
    deliveryDate
        @Common.Label : '{i18n>itemDeliveryDate}'
        @title  :   '{i18n>itemDeliveryDate}'
        @description : '{i18n>itemDeliveryDate}';    
    deliveryTime
        @Common.Label : '{i18n>itemDeliveryTime}'
        @title  :   '{i18n>itemDeliveryTime}'
        @description : '{i18n>itemDeliveryTimeDescription}';
}

