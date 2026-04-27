from django.db import models
from django.contrib.auth.models import User
# Create your models here.

class user_Tbl(models.Model):
    LOGIN = models.ForeignKey(User, on_delete=models.CASCADE)
    name = models.CharField(max_length=50)
    dob=models.DateField(default=0)
    gender=models.CharField(max_length=20,default=0)
    email = models.CharField(max_length=50)
    phone = models.BigIntegerField()
    place = models.CharField(max_length=50)
    post = models.CharField(max_length=50)
    pin = models.CharField(max_length=50)
    district = models.CharField(max_length=50)
    photo = models.ImageField()

class industryCategory_Tbl(models.Model):
    name = models.CharField(max_length=200)
    description = models.CharField(max_length=700)

class industry_Tbl(models.Model):
    LOGIN=models.ForeignKey(User, on_delete=models.CASCADE)
    industry_category = models.ForeignKey(industryCategory_Tbl, on_delete=models.CASCADE)
    industry_name = models.CharField(max_length=200)
    email = models.CharField(max_length=200)
    phone = models.CharField(max_length=15)
    address = models.CharField(max_length=200)
    date=models.DateField()

class marineProductCategory_Tbl(models.Model):
    category_name=models.CharField(max_length=50)
    description = models.CharField(max_length=700)


class MarineProduct(models.Model):
    industry = models.ForeignKey(industry_Tbl, on_delete=models.CASCADE)
    category = models.ForeignKey(marineProductCategory_Tbl, on_delete=models.CASCADE)
    name = models.CharField(max_length=200)
    description = models.CharField(max_length=600)
    price = models.CharField(max_length=200)
    stock = models.IntegerField()
    image = models.ImageField()
    date = models.DateTimeField()

class complaint_Tbll(models.Model):
    date=models.DateField()
    complaint=models.CharField(max_length=500)
    reply=models.CharField(max_length=500)
    status=models.CharField(max_length=50)
    type = models.CharField(max_length=50)
    LOGIN = models.ForeignKey(User, on_delete=models.CASCADE)
    # USER=models.ForeignKey(user_Tbl, on_delete=models.CASCADE)
    # INDUSTRY=models.ForeignKey(industry_Tbl, on_delete=models.CASCADE)

class Review(models.Model):
    user = models.ForeignKey(user_Tbl, on_delete=models.CASCADE)
    product = models.ForeignKey(MarineProduct, on_delete=models.CASCADE)
    rating = models.CharField(max_length=50)
    comment = models.CharField(max_length=50)
    date = models.DateField()

class feedback(models.Model):
    date = models.DateField()
    feedback = models.CharField(max_length=500)
    # rating = models.CharField(max_length=50)
    USER = models.ForeignKey(user_Tbl, on_delete=models.CASCADE)


class product_order_table(models.Model):
    USER = models.ForeignKey(user_Tbl, on_delete=models.CASCADE)
    totalprice = models.FloatField()
    date = models.DateField()
    status=models.CharField(max_length=100)

class product_order_sub_table(models.Model):
    PRODUCT = models.ForeignKey(MarineProduct, on_delete=models.CASCADE)
    ORDER_MAIN = models.ForeignKey(product_order_table, on_delete=models.CASCADE)
    amount = models.FloatField()
    quantity = models.IntegerField()
    date = models.DateField()
    status=models.CharField(max_length=100)



class payment_Tbl(models.Model):
    date=models.DateField()
    totalamount=models.BigIntegerField()
    status=models.CharField(max_length=50)
    ORDER_MAIN=models.ForeignKey(product_order_table, on_delete= models.CASCADE)
    USER=models.ForeignKey(user_Tbl, on_delete= models.CASCADE,default=0)

class Wishlist(models.Model):
    user = models.ForeignKey('user_Tbl', on_delete=models.CASCADE)  # or User
    product = models.ForeignKey(MarineProduct, on_delete=models.CASCADE)
    added_on = models.DateTimeField()