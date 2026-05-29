from rest_framework import generics

from .models import (
    TodoList,
)

from .serializers import (
    TodoListSerializer,
)


# ================= LIST + CREATE =================
class TodoListView(
    generics.ListCreateAPIView,
):

    queryset = TodoList.objects.all().order_by(
        '-created_at'
    )

    serializer_class = TodoListSerializer


# ================= UPDATE =================
class TodoDetailView(
    generics.RetrieveUpdateDestroyAPIView,
):

    queryset = TodoList.objects.all()

    serializer_class = TodoListSerializer