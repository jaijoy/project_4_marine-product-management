import datetime
from django.contrib import messages
from django.contrib.auth import authenticate, login, logout
from django.contrib.auth.decorators import login_required
from django.contrib.auth.hashers import make_password, check_password
from django.contrib.auth.models import User, Group
from django.core.files.storage import FileSystemStorage
from django.db.models import Q, Sum
from django.http import JsonResponse
from django.shortcuts import render, redirect
from myapp.models import *

# Create your views here.

def logoutss(request):
    logout(request)
    return redirect('/myapp/login_page/')

def login_page(request):
    return render(request, 'login_new.html')

def login_page_POST(request):
    username=request.POST["username"]
    passwd=request.POST["pass"]

    user= authenticate(username=username, password=passwd)

    if user is not None :
        if user.groups.filter(name="Admin"):
            login(request,user)
            return redirect("/myapp/admin_index/")

        elif user.groups.filter(name="Industry"):
            login(request,user)
            return redirect("/myapp/industry_index/")

        else:
            messages.warning(request, "Invalid Username and Password")
            return redirect("/myapp/login_page/")
    else:
        messages.warning(request, "Invalid Username and Password")
        return redirect("/myapp/login_page/")



@login_required(login_url='/myapp/login_page')
def admin_index(request):
    return render(request, 'Admin/admin_index.html')

@login_required(login_url='/myapp/login_page')
def industryCategory_add(request):
    return render(request, 'Admin/industryCategory_add.html')

def industryCategory_add_POST(request):
    category_name=request.POST["category_name"]
    description=request.POST["description"]
    obj=industryCategory_Tbl()
    obj.name=category_name
    obj.description=description
    obj.save()
    messages.success(request," Industry Category Added Successfully")
    return redirect('/myapp/industryCategory_add/#a')

@login_required(login_url='/myapp/login_page')
def industryCategory_view(request):
    data=industryCategory_Tbl.objects.all()
    return render(request, 'Admin/industryCategory_view.html',{'data':data})

@login_required(login_url='/myapp/login_page')
def industryCategory_delete(request,id):
    industryCategory_Tbl.objects.get(id=id).delete()
    messages.success(request," Industry Category Deleted Successfully")
    return redirect('/myapp/industryCategory_view/#a')

def industryCategory_edit(request,id):
    data=industryCategory_Tbl.objects.get(id=id)
    return render(request, 'Admin/industryCategory_edit.html',{'data':data})

def industryCategory_edit_POST(request):
    category_id = request.POST["id"]
    category_name = request.POST["category_name"]
    description = request.POST["description"]
    obj = industryCategory_Tbl.objects.get(id=category_id)
    obj.name = category_name
    obj.description = description
    obj.save()
    messages.success(request," Industry Category Edited Successfully")
    return redirect('/myapp/industryCategory_view/#a')


@login_required(login_url='/myapp/login_page')
def marineProductCategory_add(request):
    return render(request, 'Admin/marineProductCategory_add.html')


@login_required(login_url='/myapp/login_page')
def marineProductCategory_add_POST(request):
    category_name=request.POST["category_name"]
    description=request.POST["description"]
    obj=marineProductCategory_Tbl()
    obj.category_name=category_name
    obj.description=description
    obj.save()
    messages.success(request,"Product Category Added Successfully")
    return redirect('/myapp/marineProductCategory_add/#a')

@login_required(login_url='/myapp/login_page')
def marineProductCategory_view(request):
    data=marineProductCategory_Tbl.objects.all()
    return render(request, 'Admin/marineProductCategory_view.html', {'data':data})

@login_required(login_url='/myapp/login_page')
def marineProductCategory_delete(request,id):
    marineProductCategory_Tbl.objects.get(id=id).delete()
    messages.success(request," Product Category Deleted Successfully")
    return redirect('/myapp/marineProductCategory_view/#a')

@login_required(login_url='/myapp/login_page')
def marineProductCategory_edit(request,id):
    data = marineProductCategory_Tbl.objects.get(id=id)
    return render(request, 'Admin/marineProductCategory_edit.html', {'data': data})

@login_required(login_url='/myapp/login_page')
def marineProductCategory_edit_POST(request):
    category_id = request.POST["id"]
    category_name = request.POST["category_name"]
    description = request.POST["description"]
    obj = marineProductCategory_Tbl.objects.get(id=category_id)
    obj.category_name = category_name
    obj.description = description
    obj.save()
    messages.success(request, " Product Category Edited Successfully")
    return redirect('/myapp/marineProductCategory_view/#a')




@login_required(login_url='/myapp/login_page')
def industry_add(request):
    data=industryCategory_Tbl.objects.all()
    return render(request, 'Admin/industry_add.html',{'data':data})

@login_required(login_url='/myapp/login_page')
def industry_add_POST(request):
    category_id = request.POST["industry_category"]
    CAT=industryCategory_Tbl.objects.get(id=category_id)

    industry_name = request.POST.get("industry_name")
    email = request.POST.get("email")
    phone = request.POST.get("phone")
    address = request.POST.get("address")

    if User.objects.filter(username=email).exists():
        messages.error(request, "Email already exists. Please choose another one.")
        return redirect('/myapp/industry_add#a')

    if User.objects.filter(email=email).exists():
        messages.error(request, "Email already registered. Please use another email.")
        return redirect('/myapp/industry_add#a')


    user= User.objects.create(
        username=email,
        password=make_password(str(phone)),
        first_name=industry_name,
        email=email
    )
    user.groups.add(Group.objects.get(name="Industry"))

    obj=industry_Tbl()
    obj.industry_name=industry_name
    obj.email=email
    obj.phone=phone
    obj.address=address
    obj.industry_category=CAT
    obj.LOGIN=user
    obj.date=datetime.datetime.now().today()
    obj.save()

    messages.success(request,"Industry Added Successfully")
    return redirect('/myapp/industry_add/#a')


@login_required(login_url='/myapp/login_page')
def industry_view(request):
    data=industry_Tbl.objects.all()
    return render(request, 'Admin/industry_view.html',{'data':data})

@login_required(login_url='/myapp/login_page')
def industry_delete(request,id):
    i=industry_Tbl.objects.get(id=id)
    user=User.objects.get(id=i.LOGIN.id).delete()
    i.delete()
    messages.success(request,"Industry Details Deleted Successfully")
    return redirect('/myapp/industry_view/#a')

@login_required(login_url='/myapp/login_page')
def industry_edit(request,id):
    cat = industryCategory_Tbl.objects.all()
    data = industry_Tbl.objects.get(id=id)
    return render(request, 'Admin/industry_edit.html',{'data':data,'cat':cat})

@login_required(login_url='/myapp/login_page')
def industry_edit_POST(request):
    industry_id=request.POST.get("id")
    category_id = request.POST["industry_category"]
    CAT = industryCategory_Tbl.objects.get(id=category_id)

    industry_name = request.POST.get("industry_name")
    email = request.POST.get("email")
    phone = request.POST.get("phone")
    address = request.POST.get("address")

    obj = industry_Tbl.objects.get(id=industry_id)
    if User.objects.filter(email=email).exclude(id=obj.LOGIN.id).exists():
        messages.error(request, "Email already registered. Please use another email.")
        return redirect('/myapp/industry_view/#a')

    obj.industry_name = industry_name
    obj.email = email
    obj.phone = phone
    obj.address = address
    obj.industry_category = CAT
    obj.save()

    user=User.objects.get(id=obj.LOGIN.id)
    user.username=email
    user.password=make_password(phone)
    user.email=email
    user.first_name=industry_name
    user.save()
    messages.success(request, "Industry details edited Successfully")
    return redirect('/myapp/industry_view/#a')



# @login_required(login_url='/myapp/login_page/')
# def admin_complaints(request):
#     obj=complaint_Tbl.objects.all()
#     return render(request, 'admin/complaints.html',{'data':obj})
#
# @login_required(login_url='/myapp/login_page/')
# def admin_replay_complaint(request):
#     id=request.POST["complaint_id"]
#     replay=request.POST["reply"]
#
#     obj = complaint_Tbl.objects.get(id=id)
#     obj.reply=replay
#     obj.save()
#     return redirect('/myapp/admin_complaints#a')

@login_required(login_url='/myapp/login_page')
def admin_feedback(request):
    data=feedback.objects.all()
    return render(request,'Admin/feedback.html',{'data':data})



@login_required(login_url='/myapp/login_page')
def admin_complaints_industry(request):
    obj=complaint_Tbll.objects.filter(type="Industry")
    return render(request, 'Admin/complaints.html',{'data':obj})


@login_required(login_url='/myapp/login_page')
def admin_replay_complaint_industry(request):
    id=request.POST["complaint_id"]
    reply=request.POST["reply"]

    obj = complaint_Tbll.objects.get(id=id)
    obj.reply=reply
    obj.save()
    return redirect('/myapp/admin_complaints_industry#a')

@login_required(login_url='/myapp/login_page')
def admin_complaints_user(request):
    obj=complaint_Tbll.objects.filter(type="Customer")
    return render(request, 'Admin/user_complaints.html',{'data':obj})


@login_required(login_url='/myapp/login_page')
def admin_replay_complaint_user(request):
    id=request.POST["complaint_id"]
    reply=request.POST["reply"]

    obj = complaint_Tbll.objects.get(id=id)
    obj.reply=reply
    obj.save()
    return redirect('/myapp/admin_complaints_user#a')


@login_required(login_url='/myapp/login_page')
def list_industrycategorys(request):
    data=industryCategory_Tbl.objects.all()
    return render(request, 'Admin/view_industryCat_list.html',{'data':data})

@login_required(login_url='/myapp/login_page')
def list_industry(request):
    cat_id=request.POST["category"]
    category=industryCategory_Tbl.objects.get(id=cat_id)

    data=industry_Tbl.objects.filter(industry_category=category)
    return render(request, 'Admin/view_industry_list.html',{'data':data})

@login_required(login_url='/myapp/login_page')
def view_orders(request,id):

    order = product_order_sub_table.objects.filter(
        PRODUCT__industry=id
    ).order_by('-date')

    return render(request, "Admin/view_order_status.html", {'data': order})

#---------------------------------------------------------

@login_required(login_url='/myapp/login_page')
def industry_index(request):
    data=industry_Tbl.objects.get(LOGIN=request.user)
    return render(request, 'Industry/industry_index.html',{'data':data})

@login_required(login_url='/myapp/login_page')
def product_add(request):
    data=marineProductCategory_Tbl.objects.all()
    return render(request, 'Industry/product_add.html',{'data':data})

@login_required(login_url='/myapp/login_page')
def i_product_add_POST(request):
    industry=industry_Tbl.objects.get(LOGIN=request.user)
    name = request.POST["item_name"]
    price = request.POST["price"]
    photo = request.FILES["photo"]
    details = request.POST["details"]
    category = request.POST["category"]
    stock = request.POST["stock"]

    fs = FileSystemStorage()
    img = fs.save(photo.name, photo)
    categoryy = marineProductCategory_Tbl.objects.get(id=category)

    obj = MarineProduct()
    obj.name = name
    obj.price = price
    obj.image = img
    obj.description = details
    obj.stock = stock
    obj.date = datetime.datetime.now().today()
    obj.category = categoryy
    obj.industry = industry

    obj.save()
    messages.success(request, "New Product Added Successfully!")
    return redirect('/myapp/product_add/#a')

@login_required(login_url='/myapp/login_page')
def i_product_view(request):
    industry=industry_Tbl.objects.get(LOGIN=request.user)
    product=MarineProduct.objects.filter(industry=industry)
    return render(request, 'Industry/product_view.html',{'data':product})


@login_required(login_url='/myapp/login_page')
def i_product_delete(request,id):
    MarineProduct.objects.get(id=id).delete()
    messages.success(request, "Product Ddetails Deleted Successfully!")
    return redirect('/myapp/i_product_view/#a')

@login_required(login_url='/myapp/login_page')
def i_product_edit(request,id):
    cat=marineProductCategory_Tbl.objects.all()
    product=MarineProduct.objects.get(id=id)
    return render(request, 'Industry/product_edit.html',{'data':product,'cat':cat})


@login_required(login_url='/myapp/login_page')
def i_product_edit_POST(request):
    pid=request.POST["id"]
    name = request.POST["item_name"]
    price = request.POST["price"]
    details = request.POST["details"]
    category = request.POST["category"]
    stock = request.POST["stock"]

    categoryy = marineProductCategory_Tbl.objects.get(id=category)

    obj = MarineProduct.objects.get(id=pid)
    if 'photo' in request.FILES:
        photo=request.FILES["photo"]
        fs = FileSystemStorage()
        img = fs.save(photo.name, photo)
        obj.image=img
        obj.save()

    obj.name = name
    obj.price = price
    obj.description = details
    obj.stock = stock
    obj.category = categoryy

    obj.save()
    messages.success(request, "Product Ddetails Edited Successfully!")
    return redirect('/myapp/i_product_view/#a')



@login_required(login_url='/myapp/login_page')
def i_changepassword(request):
    return render(request, 'Industry/change_password.html')


def i_changepassword_post(request):
    currentpassword = request.POST["currentpassword"]
    newpassword = request.POST["newpassword"]
    confirmpassword = request.POST["confirmpassword"]
    user = request.user
    print("wwwwwwwwwwwwwwwwwwwwww")
    if check_password(currentpassword, user.password):
        if newpassword == confirmpassword:
            user.set_password(newpassword)
            user.save()
            logout(request)
            messages.success(request, "Password changed successfully. Please log in again.")
            return redirect('/myapp/login_page/')
        else:
            messages.warning(request, "New password and confirm password do not match.")
            return redirect('/myapp/i_changepassword/')
    else:
        messages.warning(request, "Current password is incorrect.")
        return redirect('/myapp/i_changepassword/')



@login_required(login_url='/myapp/login_page')
def i_complaint_add(request):
    user=request.user
    return render(request,'Industry/complaint_add.html',{'user':user})

@login_required(login_url='/myapp/login_page')
def i_complaint_POST(request):
    id=request.POST["lid"] # industry login
    industry=industry_Tbl.objects.get(LOGIN=id)
    complaint= request.POST["comp"]

    obj=complaint_Tbll()
    obj.LOGIN=industry.LOGIN
    obj.complaint=complaint
    obj.date=datetime.datetime.now().today()
    obj.status="Pending"
    obj.type="Industry"
    obj.reply="Pending"
    obj.save()
    return redirect('/myapp/i_complaint_add/#a')


@login_required(login_url='/myapp/login_page')
def i_complaint_view(request):
    complaints = complaint_Tbll.objects.filter(
        LOGIN=request.user
    ).order_by('-date')

    return render(request, 'Industry/complaint_view.html', {
        'complaints': complaints
    })




@login_required(login_url='/myapp/login_page')
def i_product_review(request):
    i=industry_Tbl.objects.get(LOGIN=request.user)
    p=MarineProduct.objects.filter(industry=i,)
    data = Review.objects.filter(product__in=p)
    return render(request, 'Industry/product_review.html' ,{'data':data})

@login_required(login_url='/myapp/login_page')
def i_view_orders(request):
    order = product_order_sub_table.objects.filter(
        PRODUCT__industry__LOGIN_id=request.user.id
    ).order_by('-date')

    return render(request, "Industry/order_status.html", {'data': order})

@login_required(login_url='/myapp/login_page')
def i_profile(request):
    data=industry_Tbl.objects.get(LOGIN=request.user)
    return render(request, "Industry/profile.html", {'data': data})



#----------------------------------------------user module-------------------------

def android_login(request):
        username = request.POST['username']
        password = request.POST['password']
        print(request.POST,'data-----')
        user = authenticate(request, username=username, password=password)
        if user is not None:
            if user.groups.filter(name="Customer").exists():
                free=user_Tbl.objects.get(LOGIN_id=user.id)
                # if free.status == 'Approved':
                print("customers")
                return JsonResponse({'status':'ok',
                                        'lid':str(user.id),
                                        'name': free.name,
                                        'email': free.email,
                                         'photo':free.photo.url,
                                         'type':'Customer'})

                # else:
                #     return JsonResponse({'status': 'Not ok', })


        else:
            return JsonResponse({'status': 'Not ok', })

#-------------------------------------------
def user_registration(request):
    name=request.POST["name"]
    email=request.POST["email"]
    gender=request.POST["gender"]
    phone=request.POST["phone"]
    dob = request.POST["dob"]
    place = request.POST["place"]
    post = request.POST["post"]
    pin = request.POST["pin"]
    district = request.POST["district"]

    photo=request.FILES["photo"]
    fs = FileSystemStorage()
    img = fs.save(photo.name, photo)

    username = request.POST["username"]
    password = request.POST["password"]

    if User.objects.filter(Q(username=username)|Q(email=email)).exists():
        return JsonResponse({'status': 'Not ok'})

    user = User.objects.create(username=username, password=make_password(password), first_name=name, email=email)
    user.save()
    user.groups.add(Group.objects.get(name='Customer'))
    obj=user_Tbl()
    obj.LOGIN=user
    obj.name=name
    obj.email=email
    obj.photo=img
    obj.gender=gender
    obj.phone=phone
    obj.dob=dob
    obj.place=place
    obj.post=post
    obj.pin=pin
    obj.district=district
    obj.save()
    return JsonResponse({'status': 'ok', 'lid': str(user.id), 'type': 'Customer'})

def user_view_profile(request):
        lid = request.POST["lid"]
        data = user_Tbl.objects.get(LOGIN=lid)

        l = []
        l.append({
            'name': data.name,
            'email': data.email,
            'phone': data.phone,
            'gender': data.gender,
            'date': str(data.dob),
            'photo': str(data.photo.url),
            'place': data.place,
            'post': data.post,
            'pin': data.pin,
            'district': data.district,
        })
        return JsonResponse({'status': 'ok', 'data': l})

def user_edit_profile(request):
    if request.method == "POST":
        lid = request.POST.get('lid')
        user = user_Tbl.objects.get(LOGIN__id=lid)

        user.name = request.POST.get('name')
        user.email = request.POST.get('email')
        user.phone = request.POST.get('phone')
        user.place = request.POST.get('place')
        user.post = request.POST.get('post')
        user.pin = request.POST.get('pin')
        user.district = request.POST.get('district')
        if 'photo' in request.FILES:
            img=request.FILES["photo"]
            fs = FileSystemStorage()
            imgg=fs.save(img.name,img)
            user.photo=imgg

        user.save()
        response_data = {
            'status': 'ok',
            'message': 'Profile updated successfully'
        }

        if user.photo:
            response_data['photo'] = str(user.photo)
        return JsonResponse(response_data)
    return JsonResponse({'status': 'error', 'message': 'Invalid request'})

def  android_change_password(request):
    oldpassword=request.POST['oldpassword']
    newpassword=request.POST['newpassword']
    confirmpassword=request.POST['confirmpassword']
    u=request.POST['lid']
    user_id=User.objects.get(id=u)
    if newpassword == confirmpassword :
        f=check_password(oldpassword,user_id.password)
        if f:
            user=user_id
            user.set_password(newpassword)
            user.save()
            logout(request)
            return JsonResponse({'success':True,'message':'password changed successfully'})
        else:
            return  JsonResponse({'success':False,'message':'current password is incorrect'})


    else:
        return JsonResponse({'success':False,'message':'New password do not match'})


# def user_edit_profile(request):
#     if request.method == "POST":
#         lid = request.POST.get('lid')
#
#         try:
#             user = user_Tbl.objects.get(LOGIN__id=lid)
#
#             # Update text fields
#             user.name = request.POST.get('name')
#             user.email = request.POST.get('email')
#             user.phone = request.POST.get('phone')
#             user.place = request.POST.get('place')
#             user.post = request.POST.get('post')
#             user.pin = request.POST.get('pin')
#             user.district = request.POST.get('district')
#
#             # Handle photo upload
#             if 'photo' in request.FILES:
#                 # Delete old photo if exists
#                 if user.photo:
#                     old_photo_path = user.photo.path
#                     if os.path.exists(old_photo_path):
#                         os.remove(old_photo_path)
#
#                 # Save new photo
#                 user.photo = request.FILES['photo']
#
#             user.save()
#
#             # Prepare response
#             response_data = {
#                 'status': 'ok',
#                 'message': 'Profile updated successfully'
#             }
#
#             # Include photo path in response if it exists
#             if user.photo:
#                 response_data['photo'] = str(user.photo)
#
#             return JsonResponse(response_data)
#
#         except user_Tbl.DoesNotExist:
#             return JsonResponse({
#                 'status': 'error',
#                 'message': 'User not found'
#             })
#         except Exception as e:
#             return JsonResponse({
#                 'status': 'error',
#                 'message': f'Server error: {str(e)}'
#             })
#
#     return JsonResponse({
#         'status': 'error',
#         'message': 'Invalid request method'
#     })



def user_view_product(request):
    l=[]
    var=MarineProduct.objects.all()
    for i in var:
        l.append({
            'id':i.id,
            'INDUSTRY':str(i.industry.industry_name),
            'name':str(i.name),
            'description':str(i.description),
            'price':str(i.price),
            'stock':str(i.stock),
            'date':str(i.date),
            'photo':str(i.image.url),
        })
    print(l)
    return JsonResponse({
        'status': 'ok',
        'data': l
    })

def user_add_to_cart(request):
    lid = request.POST['lid']
    pid = request.POST['pid']
    qty = int(request.POST['qty'])
    print(type(qty),"=======================")

    product = MarineProduct.objects.get(id=pid)
    if qty > product.stock:
        return JsonResponse({'status': 'no_stock'})

    item_total = float(product.price) * qty

    print(type(item_total),"______________________________total",item_total)

    user = user_Tbl.objects.get(LOGIN_id=lid)
    order, created = product_order_table.objects.get_or_create(
        USER=user,
        status='Cart',
        defaults={
            'date': datetime.datetime.now().date(),
            'totalprice': 0
        }
    )

    existing_item = product_order_sub_table.objects.filter(
        ORDER_MAIN=order,
        PRODUCT=product,
        status='Cart'
    ).first()

    # if existing_item:
    #     existing_item.quantity += qty
    #     existing_item.amount += item_total
    #     existing_item.save()
    if existing_item:
        existing_item.quantity += qty
        existing_item.amount = float(existing_item.amount) + float(item_total)
        existing_item.save()

    else:
        product_order_sub_table.objects.create(
            PRODUCT=product,
            ORDER_MAIN=order,
            amount=item_total,
            quantity=qty,
            date=datetime.datetime.now().date(),
            status='Cart'
        )

    product.stock -= qty
    product.save()

    total_sum = product_order_sub_table.objects.filter(
        ORDER_MAIN=order,
        status='Cart'
    ).aggregate(total=Sum('amount'))['total'] or 0

    order.totalprice = total_sum
    order.save()
    return JsonResponse({'status': 'ok', 'totalprice': order.totalprice})


def user_remove_from_cart(request):
    sub_id = request.POST['sub_id']  # product_order_sub_table ID
    item = product_order_sub_table.objects.get(id=sub_id)
    order = item.ORDER_MAIN
    product = item.PRODUCT

    product.stock += item.quantity
    product.save()

    order.totalprice -= item.amount
    if order.totalprice < 0:
        order.totalprice = 0
    order.save()

    item.delete()

    return JsonResponse({'status': 'ok', 'totalprice': order.totalprice})

def user_update_cart(request):
    lid = request.POST['lid']
    sub_id = int(request.POST['sub_id'])
    new_qty = int(request.POST['new_qty'])
    print(new_qty,"---------------------------------------quantity")

    try:
        user = user_Tbl.objects.get(LOGIN_id=lid)
        order = product_order_table.objects.get(USER=user, status='Cart')
        sub = product_order_sub_table.objects.get(id=sub_id, ORDER_MAIN=order, status='Cart')
        product = sub.PRODUCT

        old_qty = sub.quantity
        delta = new_qty - old_qty

        if delta > 0:
            if product.stock < delta:
                return JsonResponse({'status': 'no_stock'})
            product.stock -= delta
        elif delta < 0:
            product.stock -= delta  # Adds back to stock (delta negative)

        if new_qty == 0:
            sub.delete()
        else:
            sub.quantity = float(new_qty)

            print(sub.quantity,"quantityyyyy----------------------------------")
            print(type(sub.quantity))
            sub.amount = new_qty * float(product.price)
            print(sub.amount,"----------------------------------")
            print(type(sub.amount))

            sub.save()

        product.save()

        # Update total
        total_sum = product_order_sub_table.objects.filter(
            ORDER_MAIN=order, status='Cart'
        ).aggregate(total=Sum('amount'))['total'] or 0
        order.totalprice = total_sum
        order.save()



        return JsonResponse({'status': 'ok', 'totalprice': total_sum})
    except (user_Tbl.DoesNotExist, product_order_table.DoesNotExist, product_order_sub_table.DoesNotExist):
        return JsonResponse({'status': 'error', 'totalprice': 0})
    except Exception as e:
        print(f"Error updating cart: {e}")
        return JsonResponse({'status': 'error', 'totalprice': 0})

def user_view_cart(request):
    lid = request.POST['lid']
    try:
        user = user_Tbl.objects.get(LOGIN_id=lid)
        order = product_order_table.objects.filter(USER=user, status='Cart').first()
        if not order:
            return JsonResponse({'status': 'ok', 'data': [], 'totalprice': 0, 'order_id': None})

        subs = product_order_sub_table.objects.filter(
            ORDER_MAIN=order, status='Cart'
        ).select_related('PRODUCT')

        data = []
        for sub in subs:
            prod = sub.PRODUCT
            data.append({
                'sub_id': sub.id,
                'name': prod.name,
                'description': prod.description,
                'price': float(prod.price),
                'photo': prod.image.url,
                'quantity': sub.quantity,
                # 'quantity': prod.stock,
                'amount': float(sub.amount),
            })

        total_sum = product_order_sub_table.objects.filter(
            ORDER_MAIN=order, status='Cart'
        ).aggregate(total=Sum('amount'))['total'] or 0
        order.totalprice = total_sum
        order.save()

        return JsonResponse({
            'status': 'ok',
            'data': data,
            'totalprice': total_sum,
            'order_id': order.id  # Add this: the main order ID
        })
    except user_Tbl.DoesNotExist:
        return JsonResponse({'status': 'error', 'data': [], 'totalprice': 0, 'order_id': None})
    except Exception as e:
        print("Error fetching cart: {e}")
        return JsonResponse({'status': 'error', 'data': [], 'totalprice': 0, 'order_id': None})


def user_view_total_amount(request):
    lid = request.POST['lid']

    try:
        user = user_Tbl.objects.get(LOGIN_id=lid)
        order = product_order_table.objects.filter(
            USER=user,
            status='Cart'
        ).first()

        if order:
            total_sum = product_order_sub_table.objects.filter(
                ORDER_MAIN=order,
                status='Cart'
            ).aggregate(total=Sum('amount'))['total'] or 0
            order.totalprice = total_sum
            order.save()  # Update the order's totalprice if needed
            total_price = total_sum
        else:
            total_price = 0

        return JsonResponse({'status': 'ok', 'totalprice': total_price})

    except user_Tbl.DoesNotExist:
        return JsonResponse({'status': 'error', 'totalprice': 0})
    except Exception as e:
        print("Error fetching total amount: {e}")
        return JsonResponse({'status': 'error', 'totalprice': 0})


#------------------------------------
def payment(request):
    try:
        oid = request.POST['sid']  # This should now be the main order ID
        lid = request.POST['lid']
        print(oid, lid, '===========')

        order = product_order_table.objects.get(id=oid)
        user = user_Tbl.objects.get(LOGIN_id=lid)
        amount = order.totalprice  # Assuming totalprice field exists on main order

        order.status = 'Paid'
        order.save()

        sub_orders = product_order_sub_table.objects.filter(ORDER_MAIN=order)
        for sub_order in sub_orders:
            sub_order.status = 'Paid'
            sub_order.save()

        payment_record = payment_Tbl(
            ORDER_MAIN=order,
            USER=user,
            totalamount=amount,
            date=datetime.datetime.now().today(),
            status='Paid',
        )
        payment_record.save()

        return JsonResponse({'status': 'ok'})
    except product_order_table.DoesNotExist:
        return JsonResponse({'status': 'error', 'message': 'Order not found'})
    except user_Tbl.DoesNotExist:
        return JsonResponse({'status': 'error', 'message': 'User not found'})
    except Exception as e:
        print(f"Payment error: {e}")
        return JsonResponse({'status': 'error', 'message': 'Payment failed'})

#----------------------


def user_list_orders(request):
    lid = request.POST['lid']
    try:
        user = user_Tbl.objects.get(LOGIN_id=lid)
        orders = product_order_table.objects.filter(USER=user).order_by('-date')  # Latest first

        order_list = []
        for order in orders:
            # Get sub-items count and total (only for 'Paid' or 'Cart' status, but include all)
            sub_count = product_order_sub_table.objects.filter(ORDER_MAIN=order).count()
            total = float(order.totalprice)

            order_list.append({
                'order_id': order.id,
                'date': order.date.strftime('%Y-%m-%d'),
                'status': order.status,
                'totalprice': total,
                'item_count': sub_count,
            })

        return JsonResponse({
            'status': 'ok',
            'orders': order_list,
        })
    except user_Tbl.DoesNotExist:
        return JsonResponse({'status': 'error', 'orders': [], 'message': 'User not found'})
    except Exception as e:
        print(f"Error listing orders: {e}")
        return JsonResponse({'status': 'error', 'orders': [], 'message': 'Failed to load orders'})


def user_order_details(request):
    lid = request.POST['lid']
    oid = request.POST['oid']  # Main order ID
    try:
        user = user_Tbl.objects.get(LOGIN_id=lid)
        order = product_order_table.objects.get(id=oid, USER=user)
        # Main order details
        order_data = {
            'order_id': order.id,
            'totalprice': float(order.totalprice),
            'date': order.date.strftime('%Y-%m-%d'),
            'status': order.status,
        }

        # Sub-items
        subs = product_order_sub_table.objects.filter(
            ORDER_MAIN=order
        ).select_related('PRODUCT')

        sub_data = []
        for sub in subs:
            prod = sub.PRODUCT
            sub_data.append({
                'sub_id': sub.id,
                'item_id':prod.id,
                'name': prod.name,
                'description': prod.description,
                'price': float(prod.price),
                'photo': prod.image.url if prod.image else '',
                'quantity': sub.quantity,
                'amount': float(sub.amount),
            })

        # Recalculate total for verification (optional)
        total_sum = sum(float(sub.amount) for sub in subs) if subs.exists() else 0.0

        return JsonResponse({
            'status': 'ok',
            'order': order_data,
            'sub_items': sub_data,
            'totalprice': total_sum,
        })
    except (user_Tbl.DoesNotExist, product_order_table.DoesNotExist):
        return JsonResponse({'status': 'error', 'message': 'Order not found'})
    except Exception as e:
        print(f"Error fetching order details: {e}")
        return JsonResponse({'status': 'error', 'message': 'Failed to load details'})



#-----------------------------

def user_complaint(request):
    complaint = request.POST["complaint"]
    login_id=request.POST["lid"]
    user=user_Tbl.objects.get(LOGIN=login_id)
    obj=complaint_Tbll()
    obj.LOGIN=user.LOGIN
    obj.type="Customer"
    obj.complaint=complaint
    obj.date = datetime.datetime.now().today().date()
    obj.reply="pending"

    obj.save()
    return JsonResponse({'status': 'ok'})

def user_complaint_view(request):
    login_id = request.POST["lid"]
    user = user_Tbl.objects.get(LOGIN=login_id)
    data = complaint_Tbll.objects.filter(LOGIN=user.LOGIN)
    l=[]
    for i in data:
        l.append({
           'id': i.id,
           'date': str(i.date),
           'complaint': str(i.complaint),
            'reply': str(i.reply)
           })

    return JsonResponse({'status': 'ok','data':l})

#-------------------------------------------------

def user_feedback(request):
    lid = request.POST["lid"]
    user = user_Tbl.objects.get(LOGIN=lid)
    fk = request.POST["feedback"]

    old_fb = feedback.objects.filter(USER=user).first()

    if old_fb:
        old_fb.feedback = fk
        old_fb.date = datetime.datetime.now().today()
        old_fb.save()
    else:
        obj = feedback()
        obj.feedback = fk
        obj.date = datetime.datetime.now().today()
        obj.USER = user
        obj.save()
    return JsonResponse({'status': 'ok'})

def user_sent_product_rating(request):
    lidd = request.POST["lid"]
    review = request.POST["review"]
    rating = request.POST["rating"]
    dates = datetime.datetime.now()
    item_id = request.POST["item_id"]

    user = user_Tbl.objects.get(LOGIN=lidd)
    item = MarineProduct.objects.get(id=item_id)

    existing = Review.objects.filter(user=user, product=item).first()

    if existing:
        existing.comment = review
        existing.rating = rating
        existing.date = dates
        existing.save()
        return JsonResponse({'status': 'updated'})
    else:
        obj = Review()
        obj.date = dates
        obj.comment = review
        obj.rating = rating
        obj.product = item
        obj.user = user
        obj.save()
        return JsonResponse({'status': 'ok'})

#wishlist---------------------------

def add_to_wishlist(request):
    if request.method == "POST":
        lid = request.POST.get('lid')
        product_id = request.POST.get('pid')
        print(lid,"--------------------lid")
        print(product_id,"--------------------pid")

        user = user_Tbl.objects.get(LOGIN=lid)
        product = MarineProduct.objects.get(id=product_id)


        exists = Wishlist.objects.filter(user=user, product=product).exists()
        if exists:
            return JsonResponse({'status': 'exists', 'message': 'Already in wishlist'})

        obj=Wishlist()
        obj.user=user
        obj.product=product
        obj.added_on=datetime.datetime.now().today()
        obj.save()
        return JsonResponse({'status': 'ok', 'message': 'Added to wishlist'})



def view_wishlist(request):
    if request.method == "POST":
        lid = request.POST.get('lid')

        user = user_Tbl.objects.get(LOGIN=lid)
        wishlist_items = Wishlist.objects.filter(user=user)
        data = []

        for w in wishlist_items:
            data.append({
                'id': w.product.id,
                'name': w.product.name,
                'description': w.product.description,
                'price': str(w.product.price),
                'stock': str(w.product.stock),
                'photo': str(w.product.image.url) if w.product.image else '',
            })

        return JsonResponse({'status': 'ok', 'data': data})

def remove_from_wishlist(request):
    if request.method == "POST":
        lid = request.POST.get('lid')
        product_id = request.POST.get('pid')

        user = user_Tbl.objects.get(LOGIN=lid)
        product = MarineProduct.objects.get(id=product_id)
        wishlist_item = Wishlist.objects.filter(user=user, product=product)
        if wishlist_item.exists():
            wishlist_item.delete()
            return JsonResponse({'status': 'ok', 'message': 'Removed from wishlist'})
        else:
            return JsonResponse({'status': 'not_found', 'message': 'Item not in wishlist'})



#------------------------

def user_view_product_categories(request):
    data = marineProductCategory_Tbl.objects.all()
    res = []

    for i in data:
        res.append({
            "id": i.id,
            "category_name": i.category_name,
            "description": i.description,
        })

    return JsonResponse({"status": "ok", "data": res})



def user_view_industries_by_category(request):
    cid = request.POST['cid']

    products = MarineProduct.objects.filter(category_id=cid)

    industry_ids = products.values_list('industry_id', flat=True).distinct()

    industries = industry_Tbl.objects.filter(id__in=industry_ids)

    res = []
    for i in industries:
        res.append({
            "id": i.id,
            "industry_name": i.industry_name,
            "email": i.email,
            "phone": i.phone,
            "address": i.address,
        })

    return JsonResponse({"status": "ok", "data": res})




def user_view_products_by_industry(request):
    iid = request.POST['iid']
    cid = request.POST['cid']

    products = MarineProduct.objects.filter(
        industry_id=iid,
        category_id=cid
    )

    res = []
    for i in products:
        res.append({

            'id': i.id,
            'INDUSTRY': str(i.industry.industry_name),
            'INDUSTRY_cat': str(i.industry.industry_category.name),
            'name': str(i.name),
            'description': str(i.description),
            'price': str(i.price),
            'stock': str(i.stock),
            'date': str(i.date),
            'photo': str(i.image.url),
        })

    return JsonResponse({"status": "ok", "data": res})
