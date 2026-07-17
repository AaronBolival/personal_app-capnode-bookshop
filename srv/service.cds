using { CAPBookShop as my } from '../db/schema.cds';

@path : '/service/CAPBookShopService'
service CAPBookShopService
{
    @odata.draft.enabled
    entity Author as
        projection on my.ZI_AJ_AUTHORS
        order by authorName;

    entity Book as
        projection on my.ZI_AJ_BOOKS
        {
            *,
            author.authorId as authorId : UUID,
            author.authorName as authorName : String(250),
            author.authorEmail as authorEmail : String(1000),
            author.authorPhone as authorPhone : String(12),
        }
        actions
        {
            @Common.SideEffects : 
            {
                TargetProperties :
                [
                    'bookStock'
                ]
            }
            action addStock
            (
            );

            @Common.SideEffects : 
            {
                TargetProperties :
                [
                    'bookPublishedDate'
                ]
            }
            action ChangePublishDate
            (
                newPublishDate : Date
            );

            @Common.SideEffects : 
            {
                TargetProperties :
                [
                    'status'
                ]
            }
            action changeBookStatus
            (
                newBookStatus : String
            );
        };

    @odata.draft.enabled
    entity Genres as
        projection on my.ZI_AJ_GENRES
        {
            *
        };

    @odata.draft.enabled
    entity BookStatus as
        projection on my.ZI_AJ_BOOkSTATUS;

    @odata.draft.enabled
    entity OrderStatus as
        projection on my.OrderStatus
        {
            *
        };

    @odata.draft.enabled
    entity PurchaseOrder as
        projection on my.ZI_AJ_PURCH
        {
            *
        };


}
