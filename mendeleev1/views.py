from django.shortcuts import render
from .models import Element
from .afba import element
from rest_framework.decorators import api_view
from rest_framework.response import Response
from .serializers import ElementRequestSerializer
import json


def s(request):
    sending_elements={}
    elements=Element.objects.all()
    for i in elements:
        
        sending_elements[i.id]={"Symbol":i.symbol,"Name":i.name,"Mass":i.atomic_mass,"Category":element(i.id).MakeUp()[-1].minilayer}
    return render(request, 'index1.html',{'sending_elements':sending_elements})
@api_view(['POST'])
def information(request):
    senddata={}
    senddata['Sherodinger']=[]
    serializer = ElementRequestSerializer(data=request.data)
    if serializer.is_valid():
        e=Element.objects.get(symbol=serializer.data['element'])
        print(e.atomic_mass)
        senddata['isotops']=json.loads(e.isotops)
        sherodinger=element(e.id).MakeUp()
        for i in sherodinger:
            senddata['Sherodinger'].append({"layer":i.layer,"minilayer" :i.minilayer,"electron" :i.electron})
        senddata["Atomic_number"]=e.id
        senddata["Name"]=e.name
        senddata["Mass"]=e.atomic_mass
        senddata["loees"]=element(e.id).loees()
        senddata["line"],senddata["group"]=element(e.id).location()
        return Response(senddata)
def i(request,symbol):
    e=Element.objects.get(symbol=symbol)
    return render(request,'index23.html',{'e':e})