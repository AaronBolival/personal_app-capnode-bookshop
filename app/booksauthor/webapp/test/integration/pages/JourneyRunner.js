sap.ui.define([
    "sap/fe/test/JourneyRunner",
	"booksauthor/test/integration/pages/AuthorList.gen",
	"booksauthor/test/integration/pages/AuthorObjectPage.gen"
], function (JourneyRunner, AuthorListGenerated, AuthorObjectPageGenerated) {
    'use strict';

    var runner = new JourneyRunner({
        launchUrl: sap.ui.require.toUrl('booksauthor') + '/test/flp.html#app-preview',
        pages: {
			onTheAuthorListGenerated: AuthorListGenerated,
			onTheAuthorObjectPageGenerated: AuthorObjectPageGenerated
        },
        async: true
    });

    return runner;
});

