# デフォルトユーザー
admin = User.find_or_create_by(email: 'admin@example.com') do |u|
  u.password = 'password123'
  u.password_confirmation = 'password123'
  u.role = :admin
  u.name = '管理者'
end

accountant = User.find_or_create_by(email: 'accountant@example.com') do |u|
  u.password = 'password123'
  u.password_confirmation = 'password123'
  u.role = :accountant
  u.name = '経理担当'
end

# デフォルト発行者
issuer = Issuer.find_or_create_by(registration_number: 'T1234567890123') do |i|
  i.name = '株式会社サンプル'
  i.address = '東京都千代田区1-1-1'
  i.phone = '03-1234-5678'
end

# サンプル請求先
customer1 = Customer.find_or_create_by(name: '株式会社テスト商事') do |c|
  c.registration_number = 'T9876543210987'
  c.address = '大阪府大阪市1-2-3'
  c.phone = '06-1234-5678'
end

customer2 = Customer.find_or_create_by(name: '有限会社サンプル') do |c|
  c.registration_number = 'T1111111111111'
  c.address = '愛知県名古屋市2-3-4'
  c.phone = '052-1234-5678'
end

puts "Seed data created successfully!"
