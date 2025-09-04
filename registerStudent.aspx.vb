Imports System.IO
Imports System.Collections.Generic
Imports System.Data
Partial Class registerStudent
    Inherits System.Web.UI.Page
    Function clsAll()
        txtAddress.Text = ""
        txtAdmission.Text = ""
        txtContact.Text = ""
        txtDob.Text = ""
        txtFather.Text = ""
        txtMother.Text = ""
        txtName.Text = ""

    End Function


    'If FileUpload1.HasFile Then
    '    Dim fileName As String = Path.GetFileName(FileUpload1.PostedFile.FileName)
    '    FileUpload1.PostedFile.SaveAs(Server.MapPath("studentpics/") + fileName)
    '    '  Response.Redirect(Request.Url.AbsoluteUri)
    'End If
   
    Protected Sub btnAdd_Click(ByVal sender As Object, ByVal e As System.EventArgs) Handles btnAdd.Click
        If FileUpload1.HasFile Then
            Dim fileName As String = Path.GetFileName(FileUpload1.PostedFile.FileName)

            Dim Rd As New Random
            Dim rdx As Integer = Rd.Next(0, 10000)

            Dim ext As String
            ext = fileName.Substring(fileName.Length - 4, 4)
            fileName = fileName.Substring(0, fileName.Length - 4)
            fileName = fileName & rdx & ".jpg"


            If ext = ".jpg" Or ext = ".JPG" Then
                FileUpload1.PostedFile.SaveAs(Server.MapPath("studentpics/") + fileName)


                Dim objdb As New dbClass
                Dim sql As String
                Dim tbl As New DataTable
                sql = "insert into tblRegister(SName,Father,Mother,Contact,Address,Gender,Dob,SCourse,Photo,DateofAdmission,Dated) values('" & txtName.Text & "','" & txtFather.Text & "','" & txtMother.Text & "','" & txtContact.Text & "','" & txtAddress.Text & "','" & ddGender.Text & "','" & txtDob.Text & "','" & ddClass.Text & "','" & fileName & "',#" & txtAdmission.Text & "#,#" & Now.ToShortDateString & "#)"
                objdb.runIDU(sql)
                sql = ""
                sql = "select id from tblRegister order by id asc"
                tbl = objdb.getDataRecords(sql)


                result.InnerHtml = "Student Recorded. your Roll No. is = " & tbl.Rows(tbl.Rows.Count - 1)("id")
                clsAll()
            Else
                result.InnerHtml = "Image Not Valid.Try Again..."

            End If

            '
          
        Else
            result.InnerHtml = "Re-Enter Data"
        End If






    End Sub

    Protected Sub Page_Load(ByVal sender As Object, ByVal e As System.EventArgs) Handles Me.Load
        If Session("suser") = "" Then
            '     Response.Redirect("Default.aspx")

        End If

        Dim objdb As New dbClass
        Dim sql As String
        Dim tbl As New DataTable
        sql = "Select Distinct cName from tblCourse"
        tbl = objdb.getDataRecords(sql)
        ddClass.Items.Clear()


        For x = 0 To tbl.Rows.Count - 1
            ddClass.Items.Add(tbl.Rows(x)("cName"))

        Next

        ddGender.Items.Clear()

        ddGender.Items.Add("Male")
        ddGender.Items.Add("Female")

    End Sub
End Class
