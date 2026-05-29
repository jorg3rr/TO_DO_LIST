from django.urls import path

from .views import (
    TodoListView,
    TodoDetailView,
)

urlpatterns = [

    path(
        'api/todo/',
        TodoListView.as_view(),
    ),

    path(
        'api/todo/<int:pk>/',
        TodoDetailView.as_view(),
    ),
]