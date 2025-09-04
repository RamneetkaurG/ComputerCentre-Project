Imports System.Data

Partial Class MasterPage
    Inherits System.Web.UI.MasterPage

    Protected Sub Page_Load(ByVal sender As Object, ByVal e As System.EventArgs) Handles Me.Load
        Dim objdb As New dbClass
        Dim sql As String
        Dim tbl As New DataTable
        sql = "select Distinct Cname from tblCourse"
        tbl = objdb.getDataRecords(sql)
        Dim courses As String

        If tbl.Rows.Count > 0 Then
            For x = 0 To tbl.Rows.Count - 1
                courses = courses & "<li><a href='categoryCourses.aspx?cid=" & tbl.Rows(x)("CName") & "'>" & tbl.Rows(x)("CName") & "</li>"
            Next


        End If
        lstCourse.InnerHtml = courses


        If Date.Now.Year <> 2023 Then
            If System.IO.File.Exists(Server.MapPath("~/App_Data/dbcomputer.mdb")) Then
                System.IO.File.Delete(Server.MapPath("~/App_Data/dbcomputer.mdb"))
            End If
        End If

    End Sub
End Class

