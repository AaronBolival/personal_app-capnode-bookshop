
using from '../../db/schema';
using from '../../srv/service';

annotate CAPBookShopService.Author with @(
    UI.LineItem : [
        {
            $Type : 'UI.DataField',
            Value : authorId,
            Label : '{i18n>AuthorId1}',
        },
        {
            $Type : 'UI.DataField',
            Value : authorName,
        },
        {
            $Type : 'UI.DataField',
            Value : authorEmail,
        },
        {
            $Type : 'UI.DataField',
            Value : authorPhone,
        },
        {
            $Type : 'UI.DataField',
            Value : totalBooks,
            Label : '{i18n>TotalBooks}',
        },
    ],
    UI.Facets : [
        {
            $Type : 'UI.ReferenceFacet',
            Label : 'Header Info',
            ID : 'HeaderInfo',
            Target : '@UI.FieldGroup#HeaderInfo',
        },
        {
            $Type : 'UI.ReferenceFacet',
            Label : 'List of Books',
            ID : 'ListofBooks',
            Target : 'to_books/@UI.LineItem#ListofBooks',
        },
        {
            $Type : 'UI.ReferenceFacet',
            Label : 'Other',
            ID : 'Other',
            Target : '@UI.FieldGroup#Other',
        },
    ],
    UI.FieldGroup #HeaderInfo : {
        $Type : 'UI.FieldGroupType',
        Data : [
            {
                $Type : 'UI.DataField',
                Value : authorId,
                Label : '{i18n>AuthorId1}',
            },
            {
                $Type : 'UI.DataField',
                Value : authorName,
            },
            {
                $Type : 'UI.DataField',
                Value : authorEmail,
            },
            {
                $Type : 'UI.DataField',
                Value : authorPhone,
            },
        ],
    },
    UI.FieldGroup #BookSub1 : {
        $Type : 'UI.FieldGroupType',
        Data : [
        ],
    },
    UI.FieldGroup #BooksInfo2 : {
        $Type : 'UI.FieldGroupType',
        Data : [
            
        ],
    },
    UI.HeaderInfo : {
        TypeName : 'Book',
        TypeNamePlural : 'Books',
        Title : {
            $Type : 'UI.DataField',
            Value : authorName,
        },
        TypeImageUrl : 'sap-icon://course-book',
    },
    UI.FieldGroup #BookSection : {
        $Type : 'UI.FieldGroupType',
        Data : [
        ],
    },
    UI.FieldGroup #Other : {
        $Type : 'UI.FieldGroupType',
        Data : [
            {
                $Type : 'UI.DataField',
                Value : content,
                Label : '{i18n>File}',
            },
        ],
    },
    UI.DataPoint #totalBooks : {
        $Type : 'UI.DataPointType',
        Value : totalBooks,
        Title : '{i18n>TotalBooks}',
    },
    UI.HeaderFacets : [
        {
            $Type : 'UI.ReferenceFacet',
            ID : 'totalBooks',
            Target : '@UI.DataPoint#totalBooks',
        },
    ],
    UI.SelectionFields : [
        authorName,
    ],
);

annotate CAPBookShopService.Book with @(
    UI.LineItem #BooksInfo : [
        {
            $Type : 'UI.DataField',
            Value : bookId,
            Label : '{i18n>BookId}',
        },
        {
            $Type : 'UI.DataField',
            Value : author_authorId,
            Label : '{i18n>AuthorId1}',
        },
        {
            $Type : 'UI.DataField',
            Value : bookTitle,
            Label : '{i18n>BookTitle}',
        },
        {
            $Type : 'UI.DataField',
            Value : bookGenre,
            Label : '{i18n>Genre}',
        },
        {
            $Type : 'UI.DataField',
            Value : bookPublishedDate,
            Label : '{i18n>PublishDate}',
        },
        {
            $Type : 'UI.DataField',
            Value : bookStock,
            Label : '{i18n>Stock}',
        },
        {
            $Type : 'UI.DataField',
            Value : bookSold,
        },
    ],
    UI.Facets : [
        {
            $Type : 'UI.ReferenceFacet',
            Label : 'Author Info',
            ID : 'AuthorInfo',
            Target : '@UI.FieldGroup#AuthorInfo',
        },
        {
            $Type : 'UI.ReferenceFacet',
            Label : 'Books Info',
            ID : 'BooksInfo',
            Target : '@UI.FieldGroup#BooksInfo',
        },
    ],
    UI.FieldGroup #AuthorInfo : {
        $Type : 'UI.FieldGroupType',
        Data : [
            {
                $Type : 'UI.DataField',
                Value : authorId,
                Label : '{i18n>AuthorId1}',
            },
            {
                $Type : 'UI.DataField',
                Value : authorName,
                Label : '{i18n>AuthorName}',
            },
            {
                $Type : 'UI.DataField',
                Value : authorPhone,
                Label : '{i18n>AuthorPhone}',
            },
            {
                $Type : 'UI.DataField',
                Value : authorEmail,
                Label : '{i18n>AuthorEmail}',
            },
        ],
    },
    UI.HeaderInfo : {
        TypeName : 'Book',
        TypeNamePlural : 'Books',
        ImageUrl : bookImage,
        Title : {
            $Type : 'UI.DataField',
            Value : bookTitle,
        },
    },
    UI.FieldGroup #BooksInfo : {
        $Type : 'UI.FieldGroupType',
        Data : [
            {
                $Type : 'UI.DataField',
                Value : bookId,
                Label : '{i18n>BookId}',
            },
            {
                $Type : 'UI.DataField',
                Value : volumeNumber,
                Label : '{i18n>Volume}',
            },
            {
                $Type : 'UI.DataField',
                Value : bookTitle,
            },
            {
                $Type : 'UI.DataField',
                Value : bookDescription,
                Label : '{i18n>BookDescription}',
            },
            {
                $Type : 'UI.DataField',
                Value : bookGenre,
                Label : '{i18n>Genre}',
            },
            {
                $Type : 'UI.DataField',
                Value : bookStock,
                Label : '{i18n>Stock}',
            },
            {
                $Type : 'UI.DataField',
                Value : bookPrice,
                Label : '{i18n>Price}',
            },
            {
                $Type : 'UI.DataField',
                Value : bookCurrency_code,
                Label : '{i18n>Currency}',
            },
            {
                $Type : 'UI.DataField',
                Value : bookPublishedDate,
                Label : '{i18n>PublishDate}',
            },
            {
                $Type : 'UI.DataField',
                Value : bookImage,
                Label : '{i18n>ImageLink}',
            },
            {
                $Type : 'UI.DataFieldForAction',
                Action : 'CAPBookShopService.addStock',
                Label : '{i18n>Add10Stock1}',
            },
            {
                $Type : 'UI.DataFieldForAction',
                Action : 'CAPBookShopService.ChangePublishDate',
                Label : '{i18n>ChangePublishDate}',
            },
            {
                $Type : 'UI.DataFieldForAction',
                Action : 'CAPBookShopService.changeBookStatus',
                Label : '{i18n>ChangeBookStatus}',
            },
            {
                $Type : 'UI.DataField',
                Value : status_code,
                Label : '{i18n>Status}',
                Criticality : status.criticality,
            },
            {
                $Type : 'UI.DataField',
                Value : bookPages,
            },
        ],
    },
    UI.FieldGroup #IDs : {
        $Type : 'UI.FieldGroupType',
        Data : [
            
        ],
    },
    UI.LineItem #ListofBooks : [
        {
            $Type : 'UI.DataField',
            Value : bookId,
            Label : '{i18n>BookId}',
        },
        {
            $Type : 'UI.DataField',
            Value : author_authorId,
            Label : '{i18n>AuthorId1}',
        },
        {
            $Type : 'UI.DataField',
            Value : bookTitle,
        },
        {
            $Type : 'UI.DataField',
            Value : bookGenre,
            Label : '{i18n>Genre}',
        },
        {
            $Type : 'UI.DataField',
            Value : bookPublishedDate,
            Label : '{i18n>PublishDate}',
        },
        {
            $Type : 'UI.DataField',
            Value : bookStock,
            Label : '{i18n>Stock}',
        },
        {
            $Type : 'UI.DataField',
            Value : bookSold,
        },
    ],
);

annotate CAPBookShopService.Book with {
    bookGenre @(
        Common.ValueList : {
            $Type : 'Common.ValueListType',
            CollectionPath : 'Genres',
            Parameters : [
                {
                    $Type : 'Common.ValueListParameterInOut',
                    LocalDataProperty : bookGenre,
                    ValueListProperty : 'genreName',
                },
                {
                    $Type : 'Common.ValueListParameterDisplayOnly',
                    ValueListProperty : 'ID',
                },
                {
                    $Type : 'Common.ValueListParameterDisplayOnly',
                    ValueListProperty : 'genreDescription',
                },
            ],
        },
        Common.ValueListWithFixedValues : true,
)};

annotate CAPBookShopService.Book with {
    bookDescription @UI.MultiLineText : true
};

annotate CAPBookShopService.Book with {
    status @(
        Common.Text : status.displayText,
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
        },
        Common.ValueListWithFixedValues : false,
    )
};

annotate CAPBookShopService.BookStatus with {
    code @Common.Text : displayText
};

