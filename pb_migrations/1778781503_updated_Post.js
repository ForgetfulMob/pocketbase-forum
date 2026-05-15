/// <reference path="../pb_data/types.d.ts" />
migrate((app) => {
  const collection = app.findCollectionByNameOrId("pbc_3719668739")

  // update collection data
  unmarshal({
    "name": "Posts"
  }, collection)

  return app.save(collection)
}, (app) => {
  const collection = app.findCollectionByNameOrId("pbc_3719668739")

  // update collection data
  unmarshal({
    "name": "Post"
  }, collection)

  return app.save(collection)
})
