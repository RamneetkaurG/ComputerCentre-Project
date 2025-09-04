Imports System.Data

Partial Class categoryCourses
    Inherits System.Web.UI.Page

    Protected Sub Page_Load(ByVal sender As Object, ByVal e As System.EventArgs) Handles Me.Load
        If String.IsNullOrEmpty(Request.QueryString("cid")) = False Then
            Dim qryStr As String
            qryStr = Request.QueryString("cid")
            Dim sql As String
            Dim objdb As New dbClass
            Dim tbl As New DataTable
            sql = "select * from tblCourse where CName='" & qryStr & "'"
            tbl = objdb.getDataRecords(sql)
            Dim ct As String

            If tbl.Rows.Count > 0 Then
                For x = 0 To tbl.Rows.Count - 1
                    ct = ct & "<div class='left_news_box'><div class='left_news_top'></div><div class='left_news_bg'><div class='news_top'><div class='news_top_left'>"

                    ct = ct & "<p class='date_day'>" & tbl.Rows(x)("id") & "</p></div><div class='news_top_right'><div class='news_title'>"

                    ct = ct & "	<h4>" & tbl.Rows(x)("cname") & "</h4>"

                    ct = ct & "<div class='layer_border'><div class='title_post_left'><p>Added by <a href='#'>Admin</a></p>	</div><div class='title_post_right'><p><a href='#'>Course Duration " & tbl.Rows(x)("cDuration") & " Months.</a></p></div><div class='clear'></div></div></div></div> <div class='clear'></div></div><div class='text'>"


                    ct = ct & "<img src='coursepics/" & tbl.Rows(x)("cpic") & "' style='float: left; padding: 0px 10px 5px 0px;width:288px;height:192px;'/><p><h2>Course Content </h2>"

                    Dim str As String
                    str = tbl.Rows(x)("CPoints")
                    Dim ary() As String
                    ary = str.Split(",")
                    For a = 0 To ary.Length - 1
                        ct = ct & "<li style='font-size:1.4em;'>" & ary(a) & "</li>"


                    Next
                    ct = ct & "</p><div class='read' style='clear:both;'><a href='#'><h3>Monthly Fee <hr/><hr/>Rs." & tbl.Rows(x)("Fee") & "/-</h3> &raquo;</a></div>"
                    ct = ct & "</div><div class='clear'></div></div><div class='left_news_bot'></div></div>"






                Next

            Else
                ct = "No Course Added"


            End If

            cnt.InnerHtml = ct

        End If


        

    End Sub
End Class
