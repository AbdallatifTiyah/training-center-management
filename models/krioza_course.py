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
