Imports System.Data
Partial Class login
    Inherits System.Web.UI.Page

    Protected Sub Button1_Click(ByVal sender As Object, ByVal e As System.EventArgs) Handles Button1.Click
        Dim objdb As New dbClass
        Dim sql As String
        Dim tbl As New DataTable

        sql = "select * from tblLogin where SUser='" & txtEmail.Text & "' and SPass='" & txtPassword.Text & "'"
        tbl = objdb.getDataRecords(sql)
        If tbl.Rows.Count > 0 Then
            Session("suser") = txtEmail.Text
            Response.Redirect("AdminPage.aspx")

        Else
            result.InnerHtml = "Enter valid Login"

        End If
    End Sub
End Class
