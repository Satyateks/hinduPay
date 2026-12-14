pandit = {
    'id': '1',
    'name': 'Acharya Devendra Sharma',
    'specialization': 'Graha Shanti & Vedic Anushthan',
    'image_url': '',
    'rating': 4.8,
    'location': 'Greater Noida',
    'supported_poojas': {
        'Graha Shanti': 'raja raj singh',
        'Rudrabhishek': 'pandit devanand',
        'Satyanarayan Katha': 'pandit shic raj sing chauhan',
        'Griha Pravesh': 'pnt jahawaer lal nahru',
    },
}  

print(pandit["supported_poojas"]['Rudrabhishek'])
print(pandit["rating"])
print(pandit.get('location'))

