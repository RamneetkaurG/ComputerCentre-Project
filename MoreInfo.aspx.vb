Imports System.Data
Partial Class MoreInfo
    Inherits System.Web.UI.Page

    Protected Sub Page_Load(ByVal sender As Object, ByVal e As System.EventArgs) Handles Me.Load
        If Session("suser") = "" Then
            '  Response.Redirect("Default.aspx")

        End If
        If String.IsNullOrEmpty(Request.QueryString("sid")) = False Then
            Dim qryStr As String
            qryStr = Request.QueryString("sid")

            Dim objdb As New dbClass
            Dim sql As String
            Dim tbl As New DataTable
            sql = "select * from tblRegister where id=" & qryStr

            tbl = objdb.getDataRecords(sql)
            Dim content As String
            content = "<h2>Student Information </h2><hr/>"
            content = content & "<h2>Name : " & tbl.Rows(0)("SName") & " </h2>"
            content = content & "<h3>Roll No. : " & tbl.Rows(0)("id") & " </h3>"
            content = content & "<p style='float:left'><img style='margin-right:50px;border:4px solid black;padding:5px;' src='studentpics/" & tbl.Rows(0)("Photo") & "' width='140' height='200'> </p><hr/>"

            content = content & "<p>Gender : " & tbl.Rows(0)("Gender") & " </p>"
            content = content & "<p>Date of Birth : " & tbl.Rows(0)("dob") & " </p>"
            content = content & "<p>Father's Name : " & tbl.Rows(0)("Father") & " </p>"
            content = content & "<p>Mother's Name : " & tbl.Rows(0)("Mother") & " </p>"
            content = content & "<p>Contact : " & tbl.Rows(0)("Contact") & " </p>"
            content = content & "<p>Address : " & tbl.Rows(0)("Address") & " </p>"
            content = content & "<p>Class : " & tbl.Rows(0)("SCourse") & " </p>"
            content = content & "<p>Date of Admission : " & tbl.Rows(0)("DateOfAdmission") & " </p>"
            content = content & "<p>Date of Record : " & tbl.Rows(0)("Dated") & " </p>"
            content = content & "<p><a href='MoreInfo.aspx?delSt=" & tbl.Rows(0)("id") & "'>Delete Record </a></p>"
            contentToShow.InnerHtml = content

        Else
            contentToShow.InnerHtml = "No Data to Show"
        End If


        If String.IsNullOrEmpty(Request.QueryString("delSt")) = False Then
            Dim qryStr As String
            qryStr = Request.QueryString("delSt")
            Dim objdb As New dbClass
            Dim sql As String

            sql = "Delete from tblRegister where id=" & qryStr

            objdb.runIDU(sql)
            Response.Redirect("searchStudent.aspx")

        End If

    End Sub
End Class
