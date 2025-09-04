Imports System.Data
Partial Class searchStudent
    Inherits System.Web.UI.Page

    Protected Sub btnClass_Click(ByVal sender As Object, ByVal e As System.EventArgs) Handles btnClass.Click
        If Session("suser") = "" Then
            '    Response.Redirect("Default.aspx")

        End If
        Dim objdb As New dbClass
        Dim sql As String
        Dim tbl As New DataTable
        sql = "Select * from tblRegister where sCourse='" & ddClass.Text & "'"
        tbl = objdb.getDataRecords(sql)
        Dim content As String

        content = "<table border='1'><tr> <td> RollNo. </td> <td> Student Name </td><td>Photo</td><td>More Info</td></tr>"




        For x = 0 To tbl.Rows.Count - 1
            content = content & "<tr><td>" & tbl.Rows(x)("id") & "</td>"
            content = content & "<td>" & tbl.Rows(x)("SName") & "</td>"
            content = content & "<td><img src='studentpics/" & tbl.Rows(x)("Photo") & "' width='100' height=''></td>"
            content = content & "<td><a href='MoreInfo.aspx?sid=" & tbl.Rows(x)("id") & "'>More Info</a></td></tr>"

        Next
        content = content & "</table>"

        contentToShow.InnerHtml = content
    End Sub

    Protected Sub Page_Load(ByVal sender As Object, ByVal e As System.EventArgs) Handles Me.Load
        Dim objdb As New dbClass
        Dim sql As String
        Dim tbl As New DataTable
        sql = "Select Distinct cName from tblCourse"
        tbl = objdb.getDataRecords(sql)
        If ddClass.Items.Count < tbl.Rows.Count Then
            For x = 0 To tbl.Rows.Count - 1
                ddClass.Items.Add(tbl.Rows(x)("cName"))

            Next
        End If



    End Sub

   
    Protected Sub ddClass_SelectedIndexChanged(ByVal sender As Object, ByVal e As System.EventArgs) Handles ddClass.SelectedIndexChanged

    End Sub
End Class
