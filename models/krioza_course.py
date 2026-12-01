from odoo import api, fields, models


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

    session_count = fields.Integer(string='Sessions Count', compute='_compute_session_count')
    trainee_count = fields.Integer(string='Trainees Count', compute='_compute_trainee_count', store=True)
    seats_left = fields.Integer(string='Seats Left', compute='_compute_seats', store=True)
    seats_taken_percent = fields.Float(string='Seats Taken (%)', compute='_compute_seats', store=True)
    scheduled_hours = fields.Float(string='Scheduled Hours', compute='_compute_scheduled_hours', store=True)

    @api.depends('session_ids')
    def _compute_session_count(self):
        for course in self:
            course.session_count = len(course.session_ids)

    @api.depends('trainee_ids')
    def _compute_trainee_count(self):
        for course in self:
            course.trainee_count = len(course.trainee_ids)

    @api.depends('max_seats', 'trainee_count')
    def _compute_seats(self):
        for course in self:
            course.seats_left = course.max_seats - course.trainee_count
            if course.max_seats:
                course.seats_taken_percent = course.trainee_count * 100.0 / course.max_seats
            else:
                course.seats_taken_percent = 0.0

    @api.depends('session_ids.duration')
    def _compute_scheduled_hours(self):
        for course in self:
            course.scheduled_hours = sum(course.session_ids.mapped('duration'))