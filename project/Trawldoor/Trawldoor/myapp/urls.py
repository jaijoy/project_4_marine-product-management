
from django.contrib import admin
from django.urls import path

from myapp import views

urlpatterns = [
    path('admin_index/', views.admin_index),
    path('login_page/', views.login_page),
    path('login_page_POST/', views.login_page_POST),
    path('logoutss/', views.logoutss),

    path('industryCategory_add/', views.industryCategory_add),
    path('industryCategory_add_POST/', views.industryCategory_add_POST),
    path('industryCategory_view/', views.industryCategory_view),
    path('industryCategory_delete/<id>', views.industryCategory_delete),
    path('industryCategory_edit/<id>', views.industryCategory_edit),
    path('industryCategory_edit_POST/', views.industryCategory_edit_POST),

    path('marineProductCategory_add/', views.marineProductCategory_add),
    path('marineProductCategory_add_POST/', views.marineProductCategory_add_POST),
    path('marineProductCategory_view/', views.marineProductCategory_view),
    path('marineProductCategory_delete/<id>', views.marineProductCategory_delete),
    path('marineProductCategory_edit/<id>', views.marineProductCategory_edit),
    path('marineProductCategory_edit_POST/', views.marineProductCategory_edit_POST),

    path('industry_add/', views.industry_add),
    path('industry_add_POST/', views.industry_add_POST),
    path('industry_view/', views.industry_view),
    path('industry_delete/<id>', views.industry_delete),
    path('industry_edit/<id>', views.industry_edit),
    path('industry_edit_POST/', views.industry_edit_POST),

    path('admin_feedback/', views.admin_feedback),
    path('admin_complaints_industry/', views.admin_complaints_industry),
    path('admin_replay_complaint_industry/', views.admin_replay_complaint_industry),
    path('admin_complaints_user/', views.admin_complaints_user),
    path('admin_replay_complaint_user/', views.admin_replay_complaint_user),

    #view order across all sector
    path('list_industrycategorys/', views.list_industrycategorys),
    path('list_industry/', views.list_industry),
    path('view_orders/<id>', views.view_orders),

    #-----------------------------------------------
    path('industry_index/', views.industry_index),
    path('product_add/', views.product_add),
    path('i_product_add_POST/', views.i_product_add_POST),
    path('i_product_view/', views.i_product_view),
    path('i_product_delete/<id>', views.i_product_delete),
    path('i_product_edit/<id>', views.i_product_edit),
    path('i_product_edit_POST/', views.i_product_edit_POST),

    path('i_changepassword/', views.i_changepassword),
    path('i_changepassword_post/', views.i_changepassword_post),

    path('i_complaint_add/', views.i_complaint_add),
    path('i_complaint_POST/', views.i_complaint_POST),
    path('i_complaint_view/', views.i_complaint_view),

    path('i_product_review/', views.i_product_review),
    path('i_view_orders/', views.i_view_orders),
    path('i_profile/', views.i_profile),
    # -----------------------------------------------
    path('android_login/', views.android_login),
    path('user_registration/', views.user_registration),

    path('user_view_profile/', views.user_view_profile),
    path('user_edit_profile/', views.user_edit_profile),
    path('android_change_password/', views.android_change_password),

    path('user_view_product/', views.user_view_product),
    path('user_add_to_cart/', views.user_add_to_cart),
    path('user_remove_from_cart/', views.user_remove_from_cart),
    path('user_update_cart/', views.user_update_cart),
    path('user_view_cart/', views.user_view_cart),
    path('user_view_total_amount/', views.user_view_total_amount),
    path('payment/', views.payment),

    path('user_list_orders/', views.user_list_orders),
    path('user_order_details/', views.user_order_details),

    path('user_complaint/', views.user_complaint),
    path('user_complaint_view/', views.user_complaint_view),

    path('user_feedback/', views.user_feedback),
    path('user_sent_product_rating/', views.user_sent_product_rating),
    path('add_to_wishlist/', views.add_to_wishlist),
    path('view_wishlist/', views.view_wishlist),
    path('remove_from_wishlist/', views.remove_from_wishlist),



    path('user_view_product_categories/', views.user_view_product_categories),
    path('user_view_industries_by_category/', views.user_view_industries_by_category),
    path('user_view_products_by_industry/', views.user_view_products_by_industry),









]




