[1mdiff --git a/models/krioza_course.py b/models/krioza_course.py[m
[1mindex 204cf70..470e910 100644[m
[1m--- a/models/krioza_course.py[m
[1m+++ b/models/krioza_course.py[m
[36m@@ -7,6 +7,7 @@[m [mclass KriozaCourse(models.Model):[m
     _order = 'name'[m
 [m
     name = fields.Char(string='Course Name', required=True)[m
[31m-    code = fields.Char(string='Code', help='Shore code, for example ODOO')[m
[31m-    description = fields.Text(string = 'Description')[m
[31m-    duration_hours = fields.Float(string='Max Seats', default=20)[m
[32m+[m[32m    code = fields.Char(string='Code', help='Short code, for example ODOO-DEV')[m
[32m+[m[32m    description = fields.Text(string='Description')[m
[32m+[m[32m    duration_hours = fields.Float(string='Planned Hours')[m
[32m+[m[32m    max_seats = fields.Integer(string='Max Seats', default=20)[m
[1mdiff --git a/security/ir.access.csv b/security/ir.access.csv[m
[1mindex 50bbf5d..de4ebb4 100644[m
[1m--- a/security/ir.access.csv[m
[1m+++ b/security/ir.access.csv[m
[36m@@ -1,2 +1,2 @@[m
 id,name,model_id,group_id/id,operation,domain[m
[31m-access_krioza_course_user,Course: Internal user,krioza.course,base.group_user,crud,[m
\ No newline at end of file[m
[32m+[m[32maccess_krioza_course_user,Course: internal users,krioza.course,base.group_user,crud,[m
[1mdiff --git a/views/Krioza_menus.xml b/views/Krioza_menus.xml[m
[1mindex 815d57a..3876172 100644[m
[1m--- a/views/Krioza_menus.xml[m
[1m+++ b/views/Krioza_menus.xml[m
[36m@@ -1,11 +1,11 @@[m
 <?xml version="1.0" encoding="utf-8"?>[m
 <odoo>[m
[31m-    <menuitem id="krioza_menu_item"[m
[32m+[m[32m    <menuitem id="krioza_menu_root"[m
               name="Krioza Academy"[m
[31m-              web_icon="Krioza_training,static/description/krioza_academy_logo.png"[m
[32m+[m[32m              web_icon="krioza_training,static/description/icon.png"[m
               sequence="10">[m
[31m-              <menuitem id="krioza_menu_training" name="Training" sequence="10">[m
[31m-                    <menuitem id="krioza_menu_course" action="krioza_course_action" sequence="10"/>[m
[31m-              </menuitem>[m
[32m+[m[32m        <menuitem id="krioza_menu_training" name="Training" sequence="10">[m
[32m+[m[32m            <menuitem id="krioza_menu_course" action="krioza_course_action" sequence="10"/>[m
[32m+[m[32m        </menuitem>[m
     </menuitem>[m
[31m-</odoo>[m
\ No newline at end of file[m
[32m+[m[32m</odoo>[m
[1mdiff --git a/views/krioza_course_views.xml b/views/krioza_course_views.xml[m
[1mindex 4e08910..1750e6a 100644[m
[1m--- a/views/krioza_course_views.xml[m
[1m+++ b/views/krioza_course_views.xml[m
[36m@@ -1,50 +1,61 @@[m
 <?xml version="1.0" encoding="utf-8"?>[m
 <odoo>[m
     <record id="krioza_course_view_list" model="ir.ui.view">[m
[31m-        <field name="name">Krioza.course.list</field>[m
[32m+[m[32m        <field name="name">krioza.course.list</field>[m
         <field name="model">krioza.course</field>[m
         <field name="arch" type="xml">[m
[31m-            <list>[m
[32m+[m[32m            <list string="Courses">[m
                 <field name="name"/>[m
                 <field name="code"/>[m
                 <field name="duration_hours"/>[m
[32m+[m[32m                <field name="max_seats"/>[m
[32m+[m[32m                <field name="description" optional="hide"/>[m
             </list>[m
         </field>[m
     </record>[m
[31m-    [m
[32m+[m
     <record id="krioza_course_view_form" model="ir.ui.view">[m
[31m-        <field name="name">Krioza.course.form</field>[m
[32m+[m[32m        <field name="name">krioza.course.form</field>[m
         <field name="model">krioza.course</field>[m
         <field name="arch" type="xml">[m
             <form string="Course">[m
[31m-                <div class="oe_title">[m
[31m-                    <label for="name"/>[m
[31m-                    <h1>[m
[31m-                        <field name="name" placeholder="write a name"/>[m
[31m-                    </h1>[m
[31m-                </div>[m
[31m-                <group>[m
[31m-                    <group string="General">[m
[31m-                        <field name="code"/>[m
[32m+[m[32m                <sheet>[m
[32m+[m[32m                    <div class="oe_title">[m
[32m+[m[32m                        <label for="name"/>[m
[32m+[m[32m                        <h1>[m
[32m+[m[32m                            <field name="name" placeholder="e.g. Odoo Development"/>[m
[32m+[m[32m                        </h1>[m
[32m+[m[32m                    </div>[m
[32m+[m[32m                    <group>[m
[32m+[m[32m                        <group string="General">[m
[32m+[m[32m                            <field name="code"/>[m
[32m+[m[32m                        </group>[m
[32m+[m[32m                        <group string="Capacity">[m
[32m+[m[32m                            <field name="duration_hours"/>[m
[32m+[m[32m                            <field name="max_seats"/>[m
[32m+[m[32m                        </group>[m
                     </group>[m
[31m-                    <group string="Capactiy">[m
[31m-                        <field name="duration_hours"/>[m
[31m-                    </group>[m
[31m-                </group>[m
[32m+[m[32m                    <notebook>[m
[32m+[m[32m                        <page string="Description" name="description">[m
[32m+[m[32m                            <field name="description" placeholder="What will trainees learn in this course?"/>[m
[32m+[m[32m                        </page>[m
[32m+[m[32m                    </notebook>[m
[32m+[m[32m                </sheet>[m
             </form>[m
         </field>[m
     </record>[m
[31m-    [m
[31m-    [m
[31m-    [m
[31m-    [m
[32m+[m
     <record id="krioza_course_action" model="ir.actions.act_window">[m
         <field name="name">Courses</field>[m
         <field name="res_model">krioza.course</field>[m
         <field name="view_mode">list,form</field>[m
         <field name="help" type="html">[m
[31m-        <p class="o_view_nocontent_smiling_face"> Create your first course[m
[31m-        </p>[m
[32m+[m[32m            <p class="o_view_nocontent_smiling_face">[m
[32m+[m[32m                Create your first course[m
[32m+[m[32m            </p>[m
[32m+[m[32m            <p>[m
[32m+[m[32m                Courses are the training programs offered by Krioza Academy.[m
[32m+[m[32m            </p>[m
         </field>[m
     </record>[m
[31m-</odoo>[m
\ No newline at end of file[m
[32m+[m[32m</odoo>[m
