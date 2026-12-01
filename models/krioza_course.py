from odoo import fields, models


class KriozaCourse(models.Model):
    _name = 'krioza.course'
    _description = 'Training Course'
    _order = 'name'

    name = fields.Char(string='Course Name', required=True)
    code = fields.Char(string='Code', help='Short code, for example ODOO-DEV')
    description = fields.Text(string='Description')
    duration_hours = fields.Float(string='Planned Hours')
    max_seats = fields.Integer(string='Max Seats', default=20)

    level = fields.Selection(
        selection=[
            ('beginner', 'Beginner'),
            ('intermediate', 'Intermediate'),
            ('advanced', 'Advanced'),
        ],
        string='Level',
        default='beginner',
        required=True,
    )
    start_date = fields.Date(string='Start Date')
    end_date = fields.Date(string='End Date')
    
    is_online = fields.Boolean(string='Online Course')
    
    currency_id = fields.Many2one(
        'res.currency',
        string='Currency',
        default=lambda self: self.env.company.currency_id,
    )
    price = fields.Monetary(string='Price', currency_field='currency_id')
    syllabus = fields.Html(string='Syllabus')
    image = fields.Image(string='Image', max_width=512, max_height=512)

    category_id = fields.Many2one(
        'krioza.course.category',
        string='Category',
        ondelete='restrict',
    )
    trainer_id = fields.Many2one(
        'res.partner',
        string='Trainer',
        domain=[('is_company', '=', False)],
    )

    session_ids = fields.One2many('krioza.session', 'course_id', string='Sessions')
    trainee_ids = fields.Many2many(
        'res.partner',
        relation='krioza_course_trainee_rel',
        column1='course_id',
        column2='partner_id',
        string='Trainees',
    )