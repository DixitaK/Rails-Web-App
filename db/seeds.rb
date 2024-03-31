
# execute first-time

user = User.new(username: 'System Admin', email: 'admin@gmail.com')
user.password = 'Admin@123'
user.save
user.add_role :admin
puts("```Admin user created```")

o1 = Order.create(name: 'Electronic-Device', order_type: 'Online')
Delivery.create(order_date: Date.today, description: 'UPI payment', order_id: o1.id)

o2 = Order.create(name: 'Clothes', order_type: 'In-Store')
Delivery.create(order_date: Date.today-1, description: 'advance full payment', order_id: o2.id)

o3 = Order.create(name: 'Furniture', order_type: 'Third-Party')
Delivery.create(order_date: Date.today-2, description: 'COD', order_id: o3.id)

o4 = Order.create(name: 'Home Decor', order_type: 'Online')
Delivery.create(order_date: Date.today+1, description: 'on credit', order_id:o4.id)

o5 = Order.create(name: 'Accessories', order_type: 'Online')
Delivery.create(order_date: Date.today+2, description: 'card payment', order_id: o5.id)

puts("```Order & Delivery details added```")

Audit.destroy_all
puts("```Deleted entries log```")

