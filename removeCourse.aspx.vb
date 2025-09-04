
Partial Class removeCourse
    Inherits System.Web.UI.Page

    Protected Sub Page_Load(ByVal sender As Object, ByVal e As System.EventArgs) Handles Me.Load
        If String.IsNullOrEmpty(Request.QueryString("delCr")) = False Then
            Dim str As String
            str = Request.QueryString("delCr")
            Dim objdb As New dbClass
            Dim sql As String
            sql = "Delete from tblCourse where id=" & str & ""
            objdb.runIDU(sql)

        End If
    End Sub
End Class
