Imports System.IO
Imports System.Collections.Generic
Imports System.Data
Partial Class addClass
    Inherits System.Web.UI.Page

    Function clsAll()
        txtCourse.Text = ""
        txtDuration.Text = ""
        txtPoints.Text = ""
        txtFee.Text = ""
    End Function
    

    Protected Sub btnAdd_Click(ByVal sender As Object, ByVal e As System.EventArgs) Handles btnAdd.Click

        If flCourse.HasFile Then
            Dim fileName As String = Path.GetFileName(flCourse.PostedFile.FileName)

            Dim Rd As New Random
            Dim rdx As Integer = Rd.Next(0, 10000)

            Dim ext As String
            ext = fileName.Substring(fileName.Length - 4, 4)
            fileName = fileName.Substring(0, fileName.Length - 4)
            fileName = fileName & rdx & ".jpg"


            If ext = ".jpg" Or ext = ".JPG" Then
                flCourse.PostedFile.SaveAs(Server.MapPath("coursepics/") + fileName)
                Dim objdb As New dbClass
                Dim sql As String
                sql = "insert into tblCourse(cName,CPoints,CDuration,CPic,fee) values ('" & txtCourse.Text & "','" & txtPoints.Text & "','" & txtDuration.Text & "','" & fileName & "','" & txtFee.text & "')"
                objdb.runIDU(sql)

                result.InnerHtml = "Recorded Successfully"
                clsAll()
            End If
        End If

      

    End Sub
End Class
