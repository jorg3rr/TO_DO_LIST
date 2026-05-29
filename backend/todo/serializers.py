from rest_framework import serializers

from .models import TodoList, TodoItem


class TodoItemSerializer(serializers.ModelSerializer):

    class Meta:
        model = TodoItem

        fields = [
            'id',
            'texto',
            'completada',
        ]


class TodoListSerializer(serializers.ModelSerializer):

    items = TodoItemSerializer(
        many=True,
    )

    class Meta:
        model = TodoList

        fields = [
            'id',
            'titulo',
            'etiqueta',
            'pinned',
            'items',
            'created_at',
        ]

    # ================= CREATE =================
    def create(self, validated_data):

        items_data = validated_data.pop('items')

        todo_list = TodoList.objects.create(
            **validated_data
        )

        for item_data in items_data:

            TodoItem.objects.create(
                todo_list=todo_list,
                **item_data
            )

        return todo_list

    # ================= UPDATE =================
    def update(
        self,
        instance,
        validated_data,
    ):

        items_data = validated_data.pop(
            'items'
        )

        instance.titulo = validated_data.get(
            'titulo',
            instance.titulo
        )

        instance.etiqueta = validated_data.get(
            'etiqueta',
            instance.etiqueta
        )

        instance.pinned = validated_data.get(
            'pinned',
            instance.pinned
        )

        instance.save()

        # BORRA ITEMS ANTERIORES
        instance.items.all().delete()

        # CREA NUEVOS
        for item_data in items_data:

            TodoItem.objects.create(
                todo_list=instance,
                **item_data
            )

        return instance