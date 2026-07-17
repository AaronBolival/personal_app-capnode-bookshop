const cds = require('@sap/cds')
const { func } = require('@sap/cds/lib/ql/cds-ql')

module.exports = class CAPBookShopService extends cds.ApplicationService {
  init() {

    const { Author, Book, Genres } = cds.entities('CAPBookShopService')

    this.before(['CREATE', 'UPDATE'], Author, async (req) => {
      console.log('Before CREATE/UPDATE Author', req.data)
      const authorEmail_val = req.data.authorEmail;
      const authorPhone_val = req.data.authorPhone;

      if (authorEmail_val && !/^[^\s@]+@[^\s@]+\.[^\s@]+$/.test(authorEmail_val)) {
        req.error(400, `Invalid email format: ${authorEmail_val}`, 'authorEmail_val');
      }
      if (authorPhone_val && !/^\+?[0-9]{7,15}$/.test(authorPhone_val)) {
        req.error(400, `Invalid phone format: ${authorPhone_val}`, 'authorPhone_val');
      }      

    })

    this.after('READ', Author, async (author, req) => {
      console.log('After READ Author', author)
    })

    this.before(['CREATE', 'UPDATE'], Book, async (req) => {
      console.log('Before CREATE/UPDATE Book', req.data)
    })

    this.after('READ', Book, async (book, req) => {
      console.log('After READ Book', book)
    })


    this.before(['CREATE', 'UPDATE'], Genres, async (req) => {
      console.log('Before CREATE/UPDATE Genres', req.data)
    })
    this.after('READ', Genres, async (genres, req) => {
      console.log('After READ Genres', genres)
    })


  //Actions
    this.on('addStock', Book, async (req) => {
      
        console.log('USER=', req.user.id)
        console.log('ROLES=', req.user.roles)

      console.log(req.params)
      const bookId_val = req.params[1].bookId
      console.log(bookId_val)
      //Update bookStock using bookId key
      await UPDATE(Book)
        .set({ bookStock: { '+=': 10 } })
        .where({ bookId: bookId_val })
    })    

    this.on('ChangePublishDate', Book, async (req) => {
      console.log(req.params)
      const bookId_val = req.params[1].bookId
      const bookPublishedDate_val = req.data.newPublishDate
      console.log(bookId_val)
      await UPDATE(Book)
        .set({ bookPublishedDate: bookPublishedDate_val })
        .where({ bookId: bookId_val })
    })        

    this.on('changeBookStatus', Book, async (req) => {
      console.log(req.params)
      const bookId_val = req.params[1].bookId
      const newBookStatus_val = req.data.newBookStatus
      console.log(bookId_val)
      await UPDATE(Book)
        .set({ status_code: newBookStatus_val })
        .where({ bookId: bookId_val })
    })

    //Views
    this.after('READ', 'Author', async (authors, req)  => {
      console.log(authors)

      const authorList = Array.isArray(authors) ? authors : [authors];
      if(!authorList.length) return;

      const authorIds = authorList.map(author => author.authorId);
      const bookCounts = await SELECT.from(Book)
        .columns('author_authorId', { func: 'count', as: 'count' })
        .where({ author_authorId: { in: authorIds } })
        .groupBy('author_authorId'); 

      for (const author of authorList) {
        const bookCount = bookCounts.find(bc => bc.author_authorId === author.authorId);
        author.totalBooks = bookCount ? bookCount.count : 0;   // default to 0 when no books exist
      }

    })

  // Function

  return super.init()
  }
}
