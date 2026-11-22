from odoo import fields, models


class KriozaCourseCategory(models.Model):
    _name = 'krioza.course.category'
    _description = 'Course Category'
    _order = 'name'

    name = fields.Char(string='Category', required=True)
    description = fields.Text(string='Description')
