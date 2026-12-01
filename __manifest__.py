{
    'name': 'Krioza Academy',
    'summary': 'Training center management',
    'description': """
Krioza Academy
==============
Manage courses, sessions, trainers, trainees and registrations.
""",
    'version': '20.0.1.0.0',
    'category': 'Education',
    'author': 'Krioza',
    'website': 'https://krioza.com',
    'license': 'LGPL-3',
    'depends': ['base'],
    'data': [
        'security/ir.access.csv',
        'views/krioza_course_views.xml',
        'views/krioza_course_category_views.xml',
        'views/krioza_session_views.xml',
        'views/Krioza_menus.xml'
    ],
    'application': True,
    'installable': True,
}
