from rest_framework import serializers

class ElementRequestSerializer(serializers.Serializer):

    element = serializers.CharField()