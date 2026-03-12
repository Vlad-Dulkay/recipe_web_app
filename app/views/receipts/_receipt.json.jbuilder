json.extract! receipt, :id, :title, :description, :images, :banner_image, :tags, :created_at, :updated_at
json.url receipt_url(receipt, format: :json)
json.description receipt.description.to_s
json.images do
  json.array!(receipt.images) do |image|
    json.id image.id
    json.url url_for(image)
  end
end
json.banner_image do
  json.array!(receipt.banner_image) do |banner_image|
    json.id banner_image.id
    json.url url_for(banner_image)
  end
end
