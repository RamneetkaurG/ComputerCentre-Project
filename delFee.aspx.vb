
Partial Class delFee
    Inherits System.Web.UI.Page

    Protected Sub Page_Load(ByVal sender As Object, ByVal e As System.EventArgs) Handles Me.Load
        If String.IsNullOrEmpty(Request.QueryString("feeID")) = False Then
            Dim str As String
            str = Request.QueryString("feeID")
            Dim objdb As New dbClass
            Dim sql As String
            sql = "Delete from tblFee where id=" & str & ""
            objdb.runIDU(sql)

        End If
    End Sub
End Class
