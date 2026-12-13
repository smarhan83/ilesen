<%@ Application Language="VB" %>
<%@ Import Namespace="System.Web.Optimization" %>
<%@ Import Namespace="System.Web.Routing" %>

<script runat="server">

    Sub Application_Start(sender As Object, e As EventArgs)
        RouteConfig.RegisterRoutes(RouteTable.Routes)
        RegisterRoute(System.Web.Routing.RouteTable.Routes)
        BundleConfig.RegisterBundles(BundleTable.Bundles)
    End Sub

    ' Keselamatan muat naik: tolak sebarang fail yang bukan jenis dokumen/imej yang dibenarkan
    ' (elak web shell .aspx/.ashx/.config dll dimuat naik ke ~/doc atau ~/Uploads).
    Private Shared ReadOnly JenisFailDibenarkan As String() = {"", ".pdf", ".jpg", ".jpeg", ".jfif", ".jpe", ".png", ".gif", ".webp", ".bmp", ".tif", ".tiff",
                                                               ".doc", ".docx", ".xls", ".xlsx", ".ppt", ".pptx", ".txt", ".csv", ".zip", ".rar"}

    Sub Application_PreRequestHandlerExecute(sender As Object, e As EventArgs)
        If Not TypeOf HttpContext.Current.Handler Is System.Web.UI.Page Then Return
        Dim req As HttpRequest = HttpContext.Current.Request
        If req.HttpMethod <> "POST" OrElse req.ContentType Is Nothing OrElse
           Not req.ContentType.StartsWith("multipart/form-data", StringComparison.OrdinalIgnoreCase) Then Return

        For i As Integer = 0 To req.Files.Count - 1
            Dim nama As String = req.Files(i).FileName
            If String.IsNullOrEmpty(nama) Then Continue For
            Dim ext As String = System.IO.Path.GetExtension(nama.Trim().TrimEnd("."c, " "c)).ToLowerInvariant()
            If Array.IndexOf(JenisFailDibenarkan, ext) < 0 OrElse nama.IndexOfAny(New Char() {":"c, ";"c}) >= 0 Then
                Dim res As HttpResponse = HttpContext.Current.Response
                res.Clear()
                res.StatusCode = 415
                res.ContentType = "text/html; charset=utf-8"
                res.Write("<h3>Jenis fail tidak dibenarkan</h3><p>Hanya fail PDF, imej, Word, Excel, PowerPoint, TXT, CSV, ZIP atau RAR boleh dimuat naik.</p><p><a href=""javascript:history.back()"">Kembali</a></p>")
                HttpContext.Current.ApplicationInstance.CompleteRequest()
                Return
            End If
        Next
    End Sub

    Public Shared Sub RegisterRoute(ByVal routes As System.Web.Routing.RouteCollection)


        System.Web.Routing.RouteTable.Routes.MapPageRoute("Reset Password", "ResetPassword/{UID}", "~/resetnow.aspx")

    End Sub
</script>