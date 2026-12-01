from odoo import fields, models


class KriozaSession(models.Model):
    _name = 'krioza.session'
    _description = 'Course Session'
    _order = 'start_datetime, id'

    name = fields.Char(string='Session Title', required=True)
    course_id = fields.Many2one(
        'krioza.course',
        string='Course',
        required=True,
        ondelete='cascade',
    )
    start_datetime = fields.Datetime(string='Start')
    duration = fields.Float(string='Duration (hours)', default=2.0)
    room = fields.Char(string='Room')
