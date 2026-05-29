from django.db import models


class TodoList(models.Model):

    titulo = models.CharField(
        max_length=255,
    )

    etiqueta = models.CharField(
        max_length=50,
        blank=True,
        null=True,
    )

    pinned = models.BooleanField(
        default=False,
    )

    created_at = models.DateTimeField(
        auto_now_add=True,
    )

    updated_at = models.DateTimeField(
        auto_now=True,
    )

    def __str__(self):

        return self.titulo


class TodoItem(models.Model):

    todo_list = models.ForeignKey(
        TodoList,
        related_name='items',
        on_delete=models.CASCADE,
    )

    texto = models.CharField(
        max_length=255,
    )

    completada = models.BooleanField(
        default=False,
    )

    def __str__(self):

        return self.texto