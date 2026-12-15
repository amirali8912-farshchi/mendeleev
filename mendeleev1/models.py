from decimal import Decimal
from django.db import models
from django.core.validators import MinValueValidator

# Create your models here.
class  Element(models.Model):
    symbol=models.CharField(max_length=5)
    atomic_mass = models.DecimalField(max_digits=18,decimal_places=2,validators=[MinValueValidator(Decimal('0'))])
    isotops=models.CharField(max_length=10)
    name=models.CharField(max_length=10)
    persian_name=models.CharField(max_length=10)
    def __str__(self):
        return self.symbol