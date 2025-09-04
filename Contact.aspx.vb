
Partial Class Contact
    Inherits System.Web.UI.Page

    Function clsAll()
        txtContact.Text = ""
        txtEName.Text = ""
        txtMessage.Text = ""
        txtSubject.Text = ""
    End Function
    Protected Sub Button1_Click(ByVal sender As Object, ByVal e As System.EventArgs) Handles Button1.Click
        Dim objdb As New dbClass
        Dim sql As String
        Dim nw As Date
        nw = Now.ToShortDateString
        sql = "insert into tblContact(SName,Contact,Subject,Message,Dated) values('" & txtEName.Text & "','" & txtContact.Text & "','" & txtSubject.Text & "','" & txtMessage.Text & "','" & nw & "')"
        objdb.runIDU(sql)
        result.InnerHtml = "Request Sent..."
        clsAll()



    End Sub
End Class
