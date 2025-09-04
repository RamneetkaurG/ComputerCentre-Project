Imports System.Data

Partial Class addFee
    Inherits System.Web.UI.Page

    Function clsAll()
        txtDate.Text = ""
        txtFee.Text = ""
        txtRoll.Text = ""
    End Function
    Protected Sub btnAdd_Click(ByVal sender As Object, ByVal e As System.EventArgs) Handles btnAdd.Click
        Dim objdb As New dbClass
        Dim sql As String
        sql = "insert into tblFee(RollNo,Fee,Course,Dated) values('" & txtRoll.Text & "'," & txtFee.Text & ",'" & ddCourse.Text & "','" & txtDate.Text & "')"
        objdb.runIDU(sql)
        result.InnerHtml = "Fee Detail Recorded"
        clsAll()

    End Sub

    Protected Sub Page_Load(ByVal sender As Object, ByVal e As System.EventArgs) Handles Me.Load
        Dim objdb As New dbClass
        Dim sql As String
        Dim tbl As New Datatable

        sql = "Select Distinct CName from tblcourse"
        tbl = objdb.getDataRecords(sql)
        If ddCourse.Items.Count < tbl.Rows.Count Then
            For x = 0 To tbl.Rows.Count - 1
                ddCourse.Items.Add(tbl.Rows(x)("CName"))

            Next
        End If
    End Sub
End Class
