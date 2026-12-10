Imports System
Imports System.Data
Imports System.Data.SqlClient
Imports System.Drawing
Imports System.Drawing.Imaging
Imports System.IO
Imports System.Web.UI.HtmlControls
Imports Microsoft.ReportingServices.Rendering.ExcelRenderer.ExcelGenerator.BIFF8

Partial Class kelulusan1
    Inherits System.Web.UI.Page

    Protected Sub FormView1_ItemInserted(ByVal sender As Object, ByVal e As System.Web.UI.WebControls.FormViewInsertedEventArgs) Handles FormView1.ItemInserted

        ShowAlert("success", "", "Rekod berjaya disimpan")
        GridView1.DataBind()
    End Sub

    Protected Sub GridView1_RowDeleting(ByVal sender As Object, ByVal e As System.Web.UI.WebControls.GridViewDeleteEventArgs) Handles GridView1.RowDeleting
        Dim title As String = GridView1.Rows(e.RowIndex).Cells(1).Text

        '//run audit trail : Insert : Update : Delete : Login : Logout
        GlobalClass.auditTrail(idWindowTitle.InnerText, title, "Nyah Aktif")
    End Sub

    Protected Sub GridView1_SelectedIndexChanged(ByVal sender As Object, ByVal e As System.EventArgs) Handles GridView1.SelectedIndexChanged
        FormView1.ChangeMode(DetailsViewMode.Edit)
        TabContainer1.Visible = True
        idFooter.Visible = True
        idListing.Visible = False
        idNotaKelulusan.Visible = False

        showFormControl(GridView1)

    End Sub

    ''' <summary>
    ''' Pembantu selamat untuk mengubah keterlihatan lajur GridView mengikut indeks.
    ''' Memastikan tiada ralat (IndexOutOfRangeException) jika jumlah lajur kurang daripada indeks yang diminta.
    ''' </summary>
    Private Sub SetGridColumnsVisible(gv As GridView, isVisible As Boolean, ParamArray columnIndices() As Integer)
        If gv IsNot Nothing AndAlso columnIndices IsNot Nothing Then
            For Each colIdx As Integer In columnIndices
                If colIdx >= 0 AndAlso gv.Columns.Count > colIdx Then
                    gv.Columns(colIdx).Visible = isVisible
                End If
            Next
        End If
    End Sub

    ''' <summary>True bila rekod yang dibuka berstatus 2-4 tetapi bukan giliran pengguna (dibuka melalui Lihat Semua Ulasan).</summary>
    Private Property ModBukanGiliran As Boolean
        Get
            Return ViewState("ModBukanGiliran") IsNot Nothing AndAlso CBool(ViewState("ModBukanGiliran"))
        End Get
        Set(value As Boolean)
            ViewState("ModBukanGiliran") = value
        End Set
    End Property

    ''' <summary>
    ''' True bila rekod status 5 ke atas dibuka oleh pegawai IK yang dilantik, tetapi kandungan surat
    ''' pemeriksaan masih kosong dan tiada fail surat dimuat naik (data lama). Pegawai IK dibenarkan
    ''' menjana surat sahaja; aliran kerja dan status tidak berubah.
    ''' </summary>
    Private Property ModJanaSuratLewat As Boolean
        Get
            Return ViewState("ModJanaSuratLewat") IsNot Nothing AndAlso CBool(ViewState("ModJanaSuratLewat"))
        End Get
        Set(value As Boolean)
            ViewState("ModJanaSuratLewat") = value
        End Set
    End Property

    ''' <summary>True jika pengguna adalah pegawai IK yang dilantik untuk permohonan ini (LESEN_PermohonanAgensiStaff).</summary>
    Private Function IsAppointedIK(permohonanId As Integer, agensiId As Integer) As Boolean
        Dim usersId As Integer = If(IsNumeric(Session("sessionUsersId")), CInt(Session("sessionUsersId")), 0)
        If usersId = 0 Then Return False

        Using myConnection As New SqlConnection(ConfigurationManager.ConnectionStrings("webcon_ConnectionStr").ConnectionString)
            Dim sql As String = "SELECT COUNT(*) FROM LESEN_PermohonanAgensiStaff x " &
                                "INNER JOIN LESEN_PermohonanAgensi x2 ON x2.PermohonanAgensi_ID = x.PermohonanAgensi_ID " &
                                "WHERE x2.Permohonan_ID = @Permohonan_ID AND x2.JabatanAgensi_ID = @AgensiID " &
                                "AND x.PermohonanAgensiStaffID_UsersID = @UsersID"
            Using myCommand As New SqlCommand(sql, myConnection)
                myCommand.Parameters.AddWithValue("@Permohonan_ID", permohonanId)
                myCommand.Parameters.AddWithValue("@AgensiID", agensiId)
                myCommand.Parameters.AddWithValue("@UsersID", usersId)
                myConnection.Open()
                Return CInt(myCommand.ExecuteScalar()) > 0
            End Using
        End Using
    End Function

    ''' <summary>Semak syarat mod jana surat lewat (lihat ModJanaSuratLewat).</summary>
    Private Function CheckModJanaSuratLewat(permohonanId As Integer, apprStatusId As Integer, agensiType As String) As Boolean
        Dim estateId As Integer = If(IsNumeric(Session("sessionEstateID")), CInt(Session("sessionEstateID")), 0)
        Dim isPenyedia As Boolean = (Session("sessionIsPenyedia")?.ToString() = "True")
        Dim isReadOnly As Boolean = (Session("sessionIsReadOnly")?.ToString() = "True")
        Dim isOCS3 As Boolean = (Session("sessionOCS")?.ToString() = "3")

        If apprStatusId < 5 OrElse agensiType <> "J" OrElse Not isOCS3 OrElse Not isPenyedia OrElse isReadOnly Then
            Return False
        End If

        Return IsAppointedIK(permohonanId, estateId) AndAlso
               Not GetIsSuratFail(permohonanId) AndAlso
               Not HasSuratContent(permohonanId, "LIK")
    End Function

    ''' <summary>
    ''' Mod baca sahaja bagi rekod yang bukan giliran pengguna: semua butang tindakan dalam semua tab
    ''' disembunyikan dan footer diganti dengan butang Kembali, sama seperti permohonan yang telah lulus.
    ''' </summary>
    Private Sub TerapkanModBacaSahaja()
        btnSubmit.Visible = False
        btnApprove.Visible = False
        btnReject.Visible = False
        btnKembaliIK.Visible = False
        BT_GenerateUlasan.Visible = False
        divulasanik.Visible = False

        ' Tab Ulasan / Kadar Bayaran / Ulasan Penjaja / IK
        SetGridColumnsVisible(gvTabUlasan, False, 5, 6)
        SetGridColumnsVisible(gvTabBayaran, False, 5, 6)
        SetGridColumnsVisible(gvTabPenjajaUlasan, False, 4, 5)
        SetGridColumnsVisible(gvIK, False, 1)

        ' Tab Kemaskini Maklumat Permohonan
        SetGridColumnsVisible(gvIklanList, False, 3)
        SetGridColumnsVisible(gvAnjingList, False, 5)
        SetGridColumnsVisible(gvLokasiList, False, 2)
        SetControlReadOnly(tabMaklumat, True)
        BT_Maklumat.Visible = False
        btnAddLokasi.Visible = False
        btnAddIklan.Visible = False
        btnAddAnjing.Visible = False

        ' Tab Surat
        divtemplatsurat.Visible = False
        BT_Generate.Visible = False
        divCbSuratFail.Visible = False
        btnSaveLetter.Visible = False
        FU_Lampiran1.Visible = False
        BT_Update1.Visible = False
        BT_Cancel1.Visible = False
        BT_Delete1.Visible = False

        idFooter.Visible = False
        divBtnKembali.Visible = True
    End Sub

    ''' <summary>Pulihkan lajur tindakan grid yang disembunyikan oleh mod baca sahaja (bila rekod lain dibuka).</summary>
    Private Sub PulihkanModBacaSahaja()
        Dim isMobile As Boolean = Request.Browser.IsMobileDevice
        SetGridColumnsVisible(gvTabUlasan, True, 6)
        If Not isMobile Then SetGridColumnsVisible(gvTabUlasan, True, 5)
        SetGridColumnsVisible(gvTabBayaran, True, 5, 6)
        SetGridColumnsVisible(gvTabPenjajaUlasan, True, 5)
        If Not isMobile Then SetGridColumnsVisible(gvTabPenjajaUlasan, True, 4)
        SetGridColumnsVisible(gvIK, True, 1)
        divBtnKembali.Visible = False
        ModBukanGiliran = False
    End Sub

    ''' <summary>
    ''' Mengurus paparan dan keterlihatan kawalan borang, tab, dan butang tindakan
    ''' berdasarkan status permohonan, peranan pengguna (sesi), dan jenis jabatan/agensi.
    ''' </summary>
    Private Sub showFormControl(gv1 As GridView)
        ' =========================================================================
        ' 1. Ekstrak Data Rekod Terpilih
        ' =========================================================================
        Dim permohonanId As Integer = CInt(gv1.SelectedDataKey.Values(0))
        Dim apprStatusId As Integer = CInt(gv1.SelectedDataKey.Values(2))
        Dim agensiType As String = If(IsDBNull(gv1.SelectedDataKey.Values(3)), "J", CStr(gv1.SelectedDataKey.Values(3)))
        Dim jenisLesenId As Integer = CInt(gv1.SelectedDataKey.Values(4))
        Dim isFail As Boolean = CBool(gv1.SelectedDataKey.Values(5))
        Dim isPenilaianStatus As Integer = CInt(gv1.SelectedDataKey.Values(6))
        Dim jidList() As String = CStr(gv1.SelectedDataKey.Values("JenisLesenIdList")).Split(","c)

        ' =========================================================================
        ' 2. Ekstrak Maklumat Sesi Pengguna & Jabatan
        ' =========================================================================
        Dim estateId As Integer = If(IsNumeric(Session("sessionEstateID")), CInt(Session("sessionEstateID")), 0)
        Dim isPenilai As Boolean = (Session("sessionIsPenilai")?.ToString() = "True")
        Dim isPeraku As Boolean = (Session("sessionIsPeraku")?.ToString() = "True")
        Dim isPenyedia As Boolean = (Session("sessionIsPenyedia")?.ToString() = "True")
        Dim isReadOnly As Boolean = (Session("sessionIsReadOnly")?.ToString() = "True")
        Dim isKeraniInspektorat As Boolean = (isPenyedia AndAlso isReadOnly)
        Dim isOCS3 As Boolean = (Session("sessionOCS")?.ToString() = "3")

        ' Optimumkan semakan pangkalan data (dilaksanakan sekali sahaja dan disimpan dalam pembolehubah setempat)
        Dim isJabatanLesen As Boolean = getJabatanLesen(estateId)
        Dim isJabatanDalaman As Boolean = getJabatanDalaman(estateId)
        Dim isJabatanLesenOrDalaman As Boolean = (isJabatanLesen OrElse isJabatanDalaman)

        ' =========================================================================
        ' 3. Tetapan Asas & Butang Tindakan Aliran Kerja IK
        ' =========================================================================
        Session.Item("isDisablePrintSession") = "Y"
        btnSubmit.Visible = False
        btnApprove.Visible = False
        btnReject.Visible = False
        idNotaKelulusan.Visible = False
        btnSaveLetter.Visible = True

        ' Visible disimpan dalam ViewState: tetapkan semula untuk setiap rekod supaya kawalan
        ' yang disembunyikan oleh rekod sebelumnya tidak kekal tersembunyi
        divtemplatsurat.Visible = True

        ' Muat semula rekod senarai kembali ke IK
        GridView3.DataBind()

        ' Butang "Kembali ke IK" hanya aktif untuk KB Inspektorat (Estate 3, Penilai) semasa status 4 (Pengesah)
        btnKembaliIK.Visible = (estateId = 3 AndAlso isPenilai AndAlso apprStatusId = 4)

        ' Butang "Jana Ulasan" hanya untuk Penyedia IK Inspektorat semasa status 3 (Lawatan Tapak)
        BT_GenerateUlasan.Visible = (estateId = 3 AndAlso isPenyedia AndAlso (Not isReadOnly) AndAlso apprStatusId = 3)

        ' Templat ulasan IK hanya relevan sekiranya butang Jana Ulasan dipaparkan
        divulasanik.Visible = BT_GenerateUlasan.Visible

        ' =========================================================================
        ' 3b. Giliran Pengguna
        ' =========================================================================
        ' Status 2 dan 4 = giliran Penilai (KB), status 3 = giliran Penyedia (pegawai lawatan tapak),
        ' sama seperti senarai lalai. Rekod status 2-4 yang dibuka melalui "Lihat Semua Ulasan" tetapi
        ' bukan giliran pengguna dipaparkan dalam mod baca sahaja, seperti permohonan yang telah lulus.
        Dim isGiliranPengguna As Boolean = If(apprStatusId = 3, isPenyedia, isPenilai)
        If ModBukanGiliran Then PulihkanModBacaSahaja()
        ModBukanGiliran = (apprStatusId >= 2 AndAlso apprStatusId <= 4) AndAlso Not isGiliranPengguna

        ' =========================================================================
        ' 4. Butang Tindakan Utama (Submit, Approve, Reject, Nota Kelulusan)
        ' =========================================================================
        Select Case apprStatusId
            Case 2, 3, 4
                ' Status 2: Mohon ulasan | Status 3: Penilaian Jabatan/Agensi | Status 4: Peraku Jabatan/Agensi
                If isGiliranPengguna AndAlso Not isKeraniInspektorat Then
                    btnSubmit.Visible = True
                    btnSubmit.Text = If(apprStatusId = 2, "Simpan", "Hantar Ulasan")
                End If

            Case 5, 8
                ' Status 5: Penilaian Jabatan Lesen | Status 8: Peraku Jabatan Lesen
                If (isPeraku OrElse isPenilai) AndAlso isJabatanLesen Then
                    idNotaKelulusan.Visible = True
                    fvNotaKelulusan.Enabled = True

                    ' Pada Status 8, pengguna bukan Peraku tidak boleh lulus atau tolak
                    Dim canApproveReject As Boolean = Not (apprStatusId = 8 AndAlso Not isPeraku)
                    btnApprove.Visible = canApproveReject
                    btnReject.Visible = canApproveReject
                End If

            Case 6, 7, 9, 10
                ' Status Selesai / Lulus / Tolak (IK dan KB disembunyikan kawalan cetakan terus)
                divtemplatsurat.Visible = False
                BT_Generate.Visible = False

                If (isPeraku OrElse isPenilai) AndAlso isJabatanLesen Then
                    btnApprove.Visible = False
                    btnReject.Visible = False
                    idNotaKelulusan.Visible = True
                    fvNotaKelulusan.Enabled = False

                    Dim divNotaKelulusanPeraku As HtmlGenericControl = TryCast(fvNotaKelulusan.FindControl("divNotaKelulusanPeraku"), HtmlGenericControl)
                    If divNotaKelulusanPeraku IsNot Nothing Then
                        divNotaKelulusanPeraku.Visible = True
                    End If
                End If
        End Select

        ' =========================================================================
        ' 5. Keterlihatan Tab Asas
        ' =========================================================================
        tabKadarBayaran.Visible = False
        tabMaklumat.Visible = False
        tabSurat.Visible = False
        TabPenjajaUlasan.Visible = False
        tabTetapan.Visible = False
        tabUlasan.Visible = False

        If apprStatusId = 2 Then
            ' Status 2: Hanya tab tetapan pegawai dibenarkan
            tabTetapan.Visible = True
            SetGridColumnsVisible(gvIK, True, 1)
        Else
            ' Status selain 2: Tab ulasan dan surat dibuka
            tabUlasan.Visible = True
            tabSurat.Visible = (Not isKeraniInspektorat)

            If isJabatanLesenOrDalaman Then
                tabKadarBayaran.Visible = True
            End If

            ' Tetapan agensi (gvIK) dipaparkan untuk semakan bagi sessionOCS = 3
            If isOCS3 Then
                tabTetapan.Visible = True
                SetGridColumnsVisible(gvIK, False, 1)
            End If
        End If

        ' =========================================================================
        ' 6. Pengurusan Tab Surat & Maklumat Pemeriksaan (Jabatan Dalaman)
        ' =========================================================================
        If agensiType = "J" Then
            ' Maklumat Surat Pemeriksaan untuk Inspektorat (sessionOCS = 3)
            If isOCS3 Then
                If apprStatusId = 2 OrElse isKeraniInspektorat Then
                    tabSurat.Visible = False
                Else
                    tabSurat.Visible = True
                End If

                If isPenilaianStatus <> 0 OrElse isPenilai Then
                    BT_ViewMail.Visible = True
                    Session.Item("isDisablePrintSession") = "N"
                Else
                    Session.Item("isDisablePrintSession") = "Y"
                End If

                divTarikhSurat.Visible = isPenilai
                GetSuratContent(permohonanId)
            End If

            ' Tab Maklumat & Penjanaan Surat Pemeriksaan (Status 3 & 4)
            If apprStatusId = 3 OrElse apprStatusId = 4 Then
                tabMaklumat.Visible = True

                ' Tetapkan panel akses pembetulan mengikut senarai jenis lesen
                PanelAccessPembetulan(0, True)
                For Each item As String In jidList
                    PanelAccessPembetulan(CInt(Val(item)), False)
                Next

                GetPermohonanPembetulan(permohonanId)

                ' Templat surat hanya relevan untuk surat janaan sistem (sama seperti CB_SuratFail_CheckedChanged)
                divtemplatsurat.Visible = Not isFail

                If isFail Then
                    CB_SuratFail.Checked = True
                    ' Simpan kekal dipaparkan: ia satu-satunya butang untuk menyimpan fail baharu (Ubah) atau tukar ke surat janaan sistem
                    btnSaveLetter.Visible = True
                    pnlSuratAuto.Visible = False
                    pnlSuratFail.Visible = True
                    BT_Generate.Visible = False
                Else
                    CB_SuratFail.Checked = False
                    btnSaveLetter.Visible = True
                    pnlSuratAuto.Visible = True
                    pnlSuratFail.Visible = False
                    BT_Generate.Visible = True

                    If jenisLesenId = 4 Then
                        TabPenjajaUlasan.Visible = True
                    End If
                End If

                GetSuratFail(permohonanId)
            Else
                divtemplatsurat.Visible = False
                BT_Generate.Visible = False

                ' Status lain: suis muat naik tidak dipaparkan (lihat seksyen 7); papar panel ikut jenis surat rekod ini
                ' supaya keadaan rekod sebelumnya (ViewState) tidak terbawa
                CB_SuratFail.Checked = isFail
                pnlSuratFail.Visible = False
                pnlSuratAuto.Visible = Not isFail
                If isFail Then btnSaveLetter.Visible = False
            End If
        End If

        ' =========================================================================
        ' 7. Kawalan Keselamatan & Had Akses (Read-Only / Kolum Grid)
        ' =========================================================================
        ' Had lajur kemaskini & hapus tab kadar bayaran bagi bukan Penilai pada status 5 & >= 8
        If (apprStatusId = 5 OrElse apprStatusId >= 8) AndAlso (Not isPenilai) Then
            SetGridColumnsVisible(gvTabBayaran, False, 5, 6)
        End If

        ' Kawalan mod semakan / perakuan KB Inspektorat (apabila btnKembaliIK dipaparkan)
        If btnKembaliIK.Visible Then
            divtemplatsurat.Visible = False
            BT_Generate.Visible = False
            divCbSuratFail.Visible = False
            pnlSuratFail.Visible = False
            pnlSuratContentAuto.Visible = False
            TB_TarikhPeriksa.ReadOnly = True
            TB_NoRujukan.ReadOnly = True

            If isFail Then
                btnSaveLetter.Visible = False
            End If

            ' Sembunyikan lajur tindakan (edit / hapus) dalam semua GridView berkaitan
            SetGridColumnsVisible(gvTabUlasan, False, 5, 6)
            SetGridColumnsVisible(gvTabBayaran, False, 5, 6)
            SetGridColumnsVisible(gvTabPenjajaUlasan, False, 4, 5)
            SetGridColumnsVisible(gvIK, False, 1)
            SetGridColumnsVisible(gvIklanList, False, 3)
            SetGridColumnsVisible(gvAnjingList, False, 5)
            SetGridColumnsVisible(gvLokasiList, False, 2)

            ' Kunci borang maklumat dan sembunyikan butang tambah rekod baharu
            SetControlReadOnly(tabMaklumat, True)
            BT_Maklumat.Visible = False
            btnAddLokasi.Visible = False
            btnAddIklan.Visible = False
            btnAddAnjing.Visible = False
        Else
            ' Suis muat naik hanya pada status 3 & 4 (di mana panel surat & fail disediakan untuk rekod ini)
            divCbSuratFail.Visible = (apprStatusId = 3 OrElse apprStatusId = 4)
            ' Kandungan perenggan hanya untuk surat janaan sistem (sama seperti CB_SuratFail_CheckedChanged)
            pnlSuratContentAuto.Visible = Not (agensiType = "J" AndAlso isFail)
            TB_TarikhPeriksa.ReadOnly = False
            TB_NoRujukan.ReadOnly = False

            SetGridColumnsVisible(gvIklanList, True, 3)
            SetGridColumnsVisible(gvAnjingList, True, 5)
            SetGridColumnsVisible(gvLokasiList, True, 2)

            SetControlReadOnly(tabMaklumat, False)
            BT_Maklumat.Visible = True
            btnAddLokasi.Visible = True
            btnAddIklan.Visible = True
            btnAddAnjing.Visible = True
        End If

        ' =========================================================================
        ' 8. Had Khas Jabatan Lesen Untuk Tab Surat
        ' =========================================================================
        If isJabatanLesen Then
            ' Jika Jabatan Lesen: hanya paparkan butang Lihat Laporan Pemeriksaan dan butang Surat Mohon Ulasan
            BT_ViewMail.Visible = True
            BT_ViewMU.Visible = True
            Session.Item("isDisablePrintSession") = "N"

            ' Sembunyikan semua kawalan lain dalam tab Surat
            divtemplatsurat.Visible = False
            BT_Generate.Visible = False
            divCbSuratFail.Visible = False
            pnlSuratFail.Visible = False
            pnlSuratAuto.Visible = False
            btnSaveLetter.Visible = False
            pnlSuratContentAuto.Visible = False
        End If

        ' =========================================================================
        ' 9. Mod Jana Surat Lewat (status 5 ke atas, surat masih kosong)
        ' =========================================================================
        ' Pegawai IK yang dilantik boleh menjana surat pemeriksaan bagi data lama yang telah
        ' dihantar tanpa kandungan surat. Hanya surat janaan sistem; suis muat naik disembunyikan.
        ModJanaSuratLewat = CheckModJanaSuratLewat(permohonanId, apprStatusId, agensiType)
        divSuratLewatNotice.Visible = ModJanaSuratLewat

        If ModJanaSuratLewat Then
            tabSurat.Visible = True
            divtemplatsurat.Visible = True
            BT_Generate.Visible = True
            divCbSuratFail.Visible = False
            CB_SuratFail.Checked = False
            pnlSuratFail.Visible = False
            pnlSuratAuto.Visible = True
            btnSaveLetter.Visible = True
            pnlSuratContentAuto.Visible = True
            TB_TarikhPeriksa.ReadOnly = False
            TB_NoRujukan.ReadOnly = False
        End If

        ' Rekod bukan giliran pengguna: baca sahaja (seperti permohonan lulus)
        If ModBukanGiliran Then TerapkanModBacaSahaja()

    End Sub

    '+++++++++ START FILTER +++++++++
    Protected Sub Page_Load(sender As Object, e As EventArgs) Handles Me.Load

        '//generate filter
        'Dim gv As GridView = GridView1
        'Dim ds As SqlDataSource = SqlDataSourceGrid
        'GlobalClass.GenerateFilter(gv, ds, pnlFilter)

        Page.Form.Attributes.Add("enctype", "multipart/form-data")

        ''+++++ Selected column +++++
        'Dim lstColumn As New List(Of String)({"description"})
        'GlobalClass.GenerateFilter(gv, ds, pnlFilter, lstColumn)

        If Not Page.IsPostBack Then

            ' ?status=N (cth. dari notifikasi "Pilih Pegawai"): pilih terus status dalam penapis
            Dim qsStatus As Integer
            If Integer.TryParse(Request.QueryString("status"), qsStatus) Then
                Try
                    DDL_Status.DataBind()
                    If DDL_Status.Items.FindByValue(qsStatus.ToString()) IsNot Nothing Then DDL_Status.SelectedValue = qsStatus.ToString()
                Catch ex As Exception
                End Try
            End If

            If Request.Browser.IsMobileDevice Then
                GridView1.Columns(0).Visible = "false"
                GridView1.Columns(1).Visible = "false"
                GridView1.Columns(2).Visible = "false"
                GridView1.Columns(3).Visible = "false"
                GridView1.Columns(4).Visible = "false"
                GridView1.Columns(5).Visible = "false"
                GridView1.Columns(6).Visible = "true"
            Else
                GridView1.Columns(6).Visible = "false"
            End If
        End If

        Try

            '//mobile view
            If Not Page.IsPostBack Then

                If Request.Browser.IsMobileDevice Then

                    gvTabUlasan.Columns(2).Visible = "false"
                    gvTabUlasan.Columns(3).Visible = "false"
                    gvTabUlasan.Columns(5).Visible = "false"
                    gvTabUlasan.Columns(4).Visible = "true"
                Else

                    gvTabUlasan.Columns(4).Visible = "false"
                End If
            End If

        Catch ex As Exception

        End Try

        Try

            '//mobile view
            If Not Page.IsPostBack Then

                If Request.Browser.IsMobileDevice Then
                    gvTabBayaran.Columns(2).Visible = "false"
                    gvTabBayaran.Columns(3).Visible = "false"
                    gvTabBayaran.Columns(5).Visible = "false"
                    gvTabBayaran.Columns(4).Visible = "true"
                Else

                    gvTabBayaran.Columns(4).Visible = "false"
                End If
            End If

        Catch ex As Exception

        End Try

        Try

            '//mobile view
            If Not Page.IsPostBack Then

                If Request.Browser.IsMobileDevice Then
                    gvTabPenjajaUlasan.Columns(2).Visible = "false"
                    gvTabPenjajaUlasan.Columns(4).Visible = "false"
                    gvTabPenjajaUlasan.Columns(3).Visible = "true"

                Else

                    gvTabPenjajaUlasan.Columns(3).Visible = "false"
                End If
            End If

        Catch ex As Exception

        End Try



        '//show filter
        If getJabatanLesen(CInt(Session.Item("sessionEstateID"))) = False Then
            filterJenisLesen.Attributes.Add("style", "display:none")
            filterPemohon.Attributes.Add("style", "display:none")
        End If

        '//show all ulasan
        If Session.Item("sessionIsPenyedia") = "True" Or Session.Item("sessionIsReadOnly") = "True" Then
            divLihatSemuaUlasan.Visible = True
        Else
            divLihatSemuaUlasan.Visible = False
        End If
        divStatusUlasan.Visible = divLihatSemuaUlasan.Visible
    End Sub

    Private Sub GetPermohonanPembetulan(permohonanID As Integer)

        Using myConnection As New SqlConnection(ConfigurationManager.ConnectionStrings("webcon_ConnectionStr").ConnectionString)

            myConnection.Open()

            Dim SQL As String = "SELECT * FROM LESEN_PermohonanPembetulan WHERE Permohonan_ID = @Permohonan_ID"

            Dim myCommandSelect As New SqlCommand(SQL, myConnection)
            myCommandSelect.Parameters.AddWithValue("@Permohonan_ID", permohonanID)

            Dim myReader As SqlDataReader = myCommandSelect.ExecuteReader

            Try
                If myReader.Read Then

                    If myReader.Item("SaizIklanList").ToString().Length > 0 Then
                        HF_SaizIklanList.Value = myReader.Item("SaizIklanList").ToString()
                    End If

                    If myReader.Item("CahayaIklanList").ToString().Length > 0 Then
                        HF_CahayaIklanList.Value = myReader.Item("CahayaIklanList").ToString()
                    End If

                    If myReader.Item("UnitIklanList").ToString().Length > 0 Then
                        HF_UnitIklanList.Value = myReader.Item("UnitIklanList").ToString()
                    End If

                    If myReader.Item("LokasiList").ToString().Length > 0 Then
                        HF_LokasiList.Value = myReader.Item("LokasiList").ToString()
                    End If

                    If myReader.Item("BakaAnjingList").ToString().Length > 0 Then
                        HF_BakaAnjingList.Value = myReader.Item("BakaAnjingList").ToString()
                    End If

                    If myReader.Item("AnjingJantanList").ToString().Length > 0 Then
                        HF_AnjingJantanList.Value = myReader.Item("AnjingJantanList").ToString()
                    End If

                    If myReader.Item("AnjingBetinaList").ToString().Length > 0 Then
                        HF_AnjingBetinaList.Value = myReader.Item("AnjingBetinaList").ToString()
                    End If

                    If myReader.Item("AnjingJantanMandulList").ToString().Length > 0 Then
                        HF_AnjingJantanMandulList.Value = myReader.Item("AnjingJantanMandulList").ToString()
                    End If

                    If myReader.Item("AnjingBetinaMandulList").ToString().Length > 0 Then
                        HF_AnjingBetinaMandulList.Value = myReader.Item("AnjingBetinaMandulList").ToString()
                    End If

                    If myReader.Item("NamaSyarikat").ToString().Length > 0 Then
                        TB_NamaSyarikat.Text = myReader.Item("NamaSyarikat").ToString()
                    End If

                    If myReader.Item("NoPendaftaran").ToString().Length > 0 Then
                        TB_NoPendaftaran.Text = myReader.Item("NoPendaftaran").ToString()
                    End If

                    If myReader.Item("NoAkaun").ToString().Length > 0 Then
                        TB_NoAkaun.Text = myReader.Item("NoAkaun").ToString()
                    End If

                    If myReader.Item("AlamatPremis").ToString().Length > 0 Then
                        TB_AlamatPremis.Text = myReader.Item("AlamatPremis").ToString()
                    End If

                    If myReader.Item("JenisPerniagaan").ToString().Length > 0 Then
                        TB_JenisPerniagaan.Text = myReader.Item("JenisPerniagaan").ToString()
                    End If

                    If myReader.Item("PemilikBaru").ToString().Length > 0 Then
                        TB_PemilikBaru.Text = myReader.Item("PemilikBaru").ToString()
                    End If

                    If myReader.Item("AlamatBaru").ToString().Length > 0 Then
                        TB_AlamatBaru.Text = myReader.Item("AlamatBaru").ToString()
                    End If

                    If myReader.Item("JenisPerniagaanBaru").ToString().Length > 0 Then
                        TB_JenisPerniagaanBaru.Text = myReader.Item("JenisPerniagaanBaru").ToString()
                    End If

                    If myReader.Item("NamaBaruSyarikat").ToString().Length > 0 Then
                        TB_NamaBaruSyarikat.Text = myReader.Item("NamaBaruSyarikat").ToString()
                    End If

                    If myReader.Item("BillboardLokasi").ToString().Length > 0 Then
                        TB_BillboardLokasi.Text = myReader.Item("BillboardLokasi").ToString()
                    End If

                    If myReader.Item("LokasiPasar1").ToString().Length > 0 Then
                        TB_LokasiPasar1.Text = myReader.Item("LokasiPasar1").ToString()
                    End If

                    If myReader.Item("LokasiPasar2").ToString().Length > 0 Then
                        TB_LokasiPasar2.Text = myReader.Item("LokasiPasar2").ToString()
                    End If

                    If myReader.Item("LokasiPasar3").ToString().Length > 0 Then
                        TB_LokasiPasar3.Text = myReader.Item("LokasiPasar3").ToString()
                    End If

                    If myReader.Item("JenisPasar").ToString().Length > 0 Then
                        DDL_JenisPasar.SelectedValue = myReader.Item("JenisPasar").ToString()
                    End If

                    If myReader.Item("JenisPerniagaanPasar").ToString().Length > 0 Then
                        TB_JenisPerniagaanPasar.Text = myReader.Item("JenisPerniagaanPasar").ToString()
                    End If

                    If myReader.Item("JumlahPetak").ToString().Length > 0 AndAlso Val(myReader.Item("JumlahPetak").ToString()) > 0 Then
                        TB_JumlahPetak.Text = myReader.Item("JumlahPetak").ToString()
                    End If

                    If myReader.Item("AnjingAlamat").ToString().Length > 0 Then
                        TB_AnjingAlamat.Text = myReader.Item("AnjingAlamat").ToString()
                    End If

                    If myReader.Item("AnjingJenisPremis").ToString().Length > 0 AndAlso Val(myReader.Item("AnjingJenisPremis").ToString()) > 0 Then
                        DDL_AnjingJenisPremis.SelectedValue = CInt(myReader.Item("AnjingJenisPremis").ToString())
                    End If

                    If myReader.Item("JenisPenjaja").ToString().Length > 0 AndAlso Val(myReader.Item("JenisPenjaja").ToString()) > 0 Then
                        DDL_JenisPenjaja.SelectedValue = CInt(myReader.Item("JenisPenjaja").ToString())
                    End If

                    If myReader.Item("StatusTanahPenjaja").ToString().Length > 0 AndAlso Val(myReader.Item("StatusTanahPenjaja").ToString()) > 0 Then
                        DDL_StatusTanahPenjaja.SelectedValue = CInt(myReader.Item("StatusTanahPenjaja").ToString())
                    End If

                    If myReader.Item("AlamatPenjajaan").ToString().Length > 0 Then
                        TB_AlamatPenjajaan.Text = myReader.Item("AlamatPenjajaan").ToString()
                    End If

                    If myReader.Item("JenisPerniagaanPenjaja").ToString().Length > 0 Then
                        TB_JenisPerniagaanPenjaja.Text = myReader.Item("JenisPerniagaanPenjaja").ToString()
                    End If

                    If myReader.Item("MasaPenjaja1").ToString().Length > 0 Then
                        TB_MasaPenjaja1.Text = myReader.Item("MasaPenjaja1").ToString()
                    End If

                    If myReader.Item("MasaPenjaja2").ToString().Length > 0 Then
                        TB_MasaPenjaja2.Text = myReader.Item("MasaPenjaja2").ToString()
                    End If

                    If myReader.Item("JenisKenderaanPenjaja").ToString().Length > 0 AndAlso Val(myReader.Item("JenisKenderaanPenjaja").ToString()) > 0 Then
                        DDL_JenisKenderaanPenjaja.SelectedValue = CInt(myReader.Item("JenisKenderaanPenjaja").ToString())
                    End If

                    If myReader.Item("NoKenderaanPenjaja").ToString().Length > 0 Then
                        TB_NoKenderaanPenjaja.Text = myReader.Item("NoKenderaanPenjaja").ToString()
                    End If

                    If myReader.Item("PenganjurEkspo").ToString().Length > 0 Then
                        TB_PenganjurEkspo.Text = myReader.Item("PenganjurEkspo").ToString()
                    End If

                    If Not IsDBNull(myReader.Item("KategoriEkspo")) Then
                        PopulateKategoriEkspo(myReader.Item("KategoriEkspo").ToString(), DDL_KategoriEkspo, TB_KategoriEkspoLain, pnlKategoriEkspoLain)
                    Else
                        PopulateKategoriEkspo("", DDL_KategoriEkspo, TB_KategoriEkspoLain, pnlKategoriEkspoLain)
                    End If

                    If myReader.Item("AlamatPenganjurEkspo").ToString().Length > 0 Then
                        TB_AlamatPenganjurEkspo.Text = myReader.Item("AlamatPenganjurEkspo").ToString()
                    End If

                    If myReader.Item("NamaEkspo").ToString().Length > 0 Then
                        TB_NamaEkspo.Text = myReader.Item("NamaEkspo").ToString()
                    End If

                    If myReader.Item("LokasiEkspo").ToString().Length > 0 Then
                        TB_LokasiEkspo.Text = myReader.Item("LokasiEkspo").ToString()
                    End If

                    If myReader.Item("PicEkspo").ToString().Length > 0 Then
                        TB_PicEkspo.Text = myReader.Item("PicEkspo").ToString()
                    End If

                    If myReader.Item("NoTelEkspo").ToString().Length > 0 Then
                        TB_NoTel.Text = myReader.Item("NoTelEkspo").ToString()
                    End If

                    If myReader.Item("TarikhEkspo1").ToString().Length > 0 Then
                        TB_TarikhEkspo1.Text = CDate(myReader.Item("TarikhEkspo1")).ToString("yyyy-MM-dd")
                    End If

                    If myReader.Item("TarikhEkspo2").ToString().Length > 0 Then
                        TB_TarikhEkspo2.Text = CDate(myReader.Item("TarikhEkspo2")).ToString("yyyy-MM-dd")
                    End If

                    If myReader.Item("MasaEkspo1").ToString().Length > 0 Then
                        TB_MasaEkspo1.Text = myReader.Item("MasaEkspo1").ToString()
                    End If

                    If myReader.Item("MasaEkspo2").ToString().Length > 0 Then
                        TB_MasaEkspo2.Text = myReader.Item("MasaEkspo2").ToString()
                    End If

                    If myReader.Item("TentatifEkspo").ToString().Length > 0 Then
                        TB_TentatifEkspo.Text = myReader.Item("TentatifEkspo").ToString()
                    End If

                    If myReader.Item("JemputanEkspo").ToString().Length > 0 Then
                        TB_JemputanEkspo.Text = myReader.Item("JemputanEkspo").ToString()
                    End If

                    If myReader.Item("PembersihanEkspo").ToString().Length > 0 Then
                        TB_PembersihanEkspo.Text = myReader.Item("PembersihanEkspo").ToString()
                    End If

                    If IsDBNull(myReader.Item("TarikhKhemahEkspo1")) = False Then
                        TB_TarikhKhemahEkspo1.Text = CDate(myReader.Item("TarikhKhemahEkspo1")).ToString("yyyy-MM-dd")
                    End If

                    If IsDBNull(myReader.Item("TarikhKhemahEkspo2")) = False Then
                        TB_TarikhKhemahEkspo2.Text = CDate(myReader.Item("TarikhKhemahEkspo2")).ToString("yyyy-MM-dd")
                    End If

                    If myReader.Item("KontraktorIklan").ToString().Length > 0 Then
                        TB_KontraktorIklan.Text = myReader.Item("KontraktorIklan").ToString()
                    End If

                    If myReader.Item("NoTelKontraktor").ToString().Length > 0 Then
                        TB_NoTelKontraktor.Text = myReader.Item("NoTelKontraktor").ToString()
                    End If

                    If myReader.Item("UkuranBanting").ToString().Length > 0 Then
                        TB_UkuranBanting.Text = myReader.Item("UkuranBanting").ToString()
                    End If

                    If myReader.Item("BilBanting").ToString().Length > 0 AndAlso Val(myReader.Item("BilBanting").ToString()) > 0 Then
                        TB_BilBanting.Text = CInt(myReader.Item("BilBanting").ToString())
                    End If

                    If IsDBNull(myReader.Item("TarikhBanting1")) = False Then
                        TB_TarikhBanting1.Text = CDate(myReader.Item("TarikhBanting1")).ToString("yyyy-MM-dd")
                    End If

                    If IsDBNull(myReader.Item("TarikhBanting2")) = False Then
                        TB_TarikhBanting2.Text = CDate(myReader.Item("TarikhBanting2")).ToString("yyyy-MM-dd")
                    End If

                    If myReader.Item("NoResitBanting").ToString().Length > 0 Then
                        TB_NoResitBanting.Text = myReader.Item("NoResitBanting").ToString()
                    End If

                    If myReader.Item("NoSiriStiker").ToString().Length > 0 Then
                        TB_NoSiriStiker.Text = myReader.Item("NoSiriStiker").ToString()
                    End If

                    If IsDBNull(myReader.Item("TarikhBanting3")) = False Then
                        TB_TarikhBanting3.Text = CDate(myReader.Item("TarikhBanting3")).ToString("yyyy-MM-dd")
                    End If

                End If

            Catch ex As Exception
                MessageBox("ERROR", Me)
            End Try

            myReader.Close()
            myConnection.Close()

        End Using

        'Load Senarai Iklan
        Dim SaizIklanList() = Split(HF_SaizIklanList.Value, ",")
        Dim CahayaIklanList() = Split(HF_CahayaIklanList.Value, ",")
        Dim UnitIklanList() = Split(HF_UnitIklanList.Value, ",")

        If SaizIklanList.Length > 0 Then

            Dim dt As DataTable

            If ViewState("IklanTable_ins") IsNot Nothing Then
                dt = DirectCast(ViewState("IklanTable_ins"), DataTable)
                dt.Clear()
            Else
                dt = New DataTable()
                dt.Columns.Add("SaizIklan", GetType(String))
                dt.Columns.Add("Bercahaya", GetType(String))
                dt.Columns.Add("Unit", GetType(String))
            End If

            For i As Integer = 0 To SaizIklanList.Length - 1
                Dim newRow As DataRow = dt.NewRow()
                newRow("SaizIklan") = SaizIklanList(i).Trim()
                newRow("Bercahaya") = CahayaIklanList(i).Trim()
                newRow("Unit") = UnitIklanList(i).Trim()

                dt.Rows.Add(newRow)
            Next

            ViewState("IklanTable_ins") = dt
            gvIklanList.DataSource = dt
            gvIklanList.DataBind()

        End If

        'Load Senarai Anjing
        Dim BakaAnjingList() = Split(HF_BakaAnjingList.Value, ",")
        Dim JantanList() = Split(HF_AnjingJantanList.Value, ",")
        Dim BetinaList() = Split(HF_AnjingBetinaList.Value, ",")
        Dim JantanMandulList() = Split(HF_AnjingJantanMandulList.Value, ",")
        Dim BetinaMandulList() = Split(HF_AnjingBetinaMandulList.Value, ",")

        If BakaAnjingList.Length > 0 Then

            Dim dt As DataTable

            If ViewState("AnjingTable_ins") IsNot Nothing Then
                dt = DirectCast(ViewState("AnjingTable_ins"), DataTable)
                dt.Clear()
            Else
                dt = New DataTable()
                dt.Columns.Add("Baka", GetType(String))
                dt.Columns.Add("Jantan", GetType(String))
                dt.Columns.Add("Betina", GetType(String))
                dt.Columns.Add("JantanMandul", GetType(String))
                dt.Columns.Add("BetinaMandul", GetType(String))
            End If

            For i As Integer = 0 To BakaAnjingList.Length - 1
                Dim newRow As DataRow = dt.NewRow()
                newRow("Baka") = BakaAnjingList(i).Trim()
                newRow("Jantan") = JantanList(i).Trim()
                newRow("Betina") = BetinaList(i).Trim()
                newRow("JantanMandul") = JantanMandulList(i).Trim()
                newRow("BetinaMandul") = BetinaMandulList(i).Trim()

                dt.Rows.Add(newRow)
            Next

            ViewState("AnjingTable_ins") = dt
            gvAnjingList.DataSource = dt
            gvAnjingList.DataBind()

        End If

        'Load Senarai Lokasi
        Dim LokasiList() = Split(HF_LokasiList.Value, "||")

        If LokasiList.Length > 0 Then

            Dim dt As DataTable

            If ViewState("LokasiTable_ins") IsNot Nothing Then
                dt = DirectCast(ViewState("LokasiTable_ins"), DataTable)
                dt.Clear()
            Else
                dt = New DataTable()
                dt.Columns.Add("No", GetType(String))
                dt.Columns.Add("Lokasi", GetType(String))
            End If

            For i As Integer = 0 To LokasiList.Length - 1
                Dim newRow As DataRow = dt.NewRow()
                newRow("No") = (i + 1).ToString
                newRow("Lokasi") = LokasiList(i).Trim()

                dt.Rows.Add(newRow)
            Next

            ViewState("LokasiTable_ins") = dt
            gvLokasiList.DataSource = dt
            gvLokasiList.DataBind()

        End If

    End Sub

    Private Sub SetControlReadOnly(ByVal parent As Control, ByVal isReadOnly As Boolean)
        For Each c As Control In parent.Controls
            If TypeOf c Is TextBox Then
                DirectCast(c, TextBox).ReadOnly = isReadOnly
            ElseIf TypeOf c Is DropDownList Then
                DirectCast(c, DropDownList).Enabled = Not isReadOnly
            End If
            If c.HasControls() Then
                SetControlReadOnly(c, isReadOnly)
            End If
        Next
    End Sub

    Private Function getJabatanLesen(agensiID As Integer) As Boolean
        Dim retval As Boolean = False

        Using myConnection As New SqlConnection(ConfigurationManager.ConnectionStrings("webcon_ConnectionStr").ConnectionString)

            Dim SQL As String = ""
            SQL = "select * from LESEN_JabatanAgensi where JabatanAgensi_IsLesen=1 
            and JabatanAgensi_IsActive=1 and JabatanAgensi_ID = @JabatanAgensi_ID "


            Dim myCommand As New SqlCommand(SQL, myConnection)
            myCommand.Parameters.AddWithValue("@JabatanAgensi_ID", agensiID)


            myConnection.Open()

            Dim myReader As SqlDataReader = myCommand.ExecuteReader

            Dim i As Integer = 0
            While myReader.Read
                'monthValueApprove = myReader("totCntApprove")
                retval = True

            End While

            myReader.Close()
            myConnection.Close()

        End Using

        If agensiID = 0 Then
            retval = True
        End If

        Return retval
    End Function

    Private Function getJabatanDalaman(agensiID As Integer) As Boolean
        Dim retval As Boolean = False

        Using myConnection As New SqlConnection(ConfigurationManager.ConnectionStrings("webcon_ConnectionStr").ConnectionString)

            Dim SQL As String = ""
            SQL = "select * from LESEN_JabatanAgensi where JabatanAgensi_Type='J'
            and JabatanAgensi_IsActive=1 and JabatanAgensi_ID = @JabatanAgensi_ID "


            Dim myCommand As New SqlCommand(SQL, myConnection)
            myCommand.Parameters.AddWithValue("@JabatanAgensi_ID", agensiID)


            myConnection.Open()

            Dim myReader As SqlDataReader = myCommand.ExecuteReader

            Dim i As Integer = 0
            While myReader.Read
                'monthValueApprove = myReader("totCntApprove")
                retval = True

            End While

            myReader.Close()
            myConnection.Close()

        End Using

        If agensiID = 0 Then
            retval = True
        End If

        Return retval
    End Function

    Private Sub btnSearch_Click(sender As Object, e As EventArgs) Handles btnSearch.Click
        '//generate filter
        'Dim ds As SqlDataSource = SqlDataSourceGrid
        'GlobalClass.procSearch(ds, pnlFilter)

        GridView1.DataBind()
    End Sub

    Protected Sub SqlDataSourceGrid_Selected(sender As Object, e As SqlDataSourceStatusEventArgs)
        If e.Exception Is Nothing Then
            litJumlah.Text = e.AffectedRows.ToString("N0") & " rekod"
        End If
    End Sub

    ' Warna badge status senarai (ApprovalStatus; 11/12 = status khas 24 jam dari view)
    Protected Function GetStatusCss(ByVal apprStatusId As Object) As String
        Dim id As Integer = -1
        If apprStatusId IsNot Nothing AndAlso Not IsDBNull(apprStatusId) Then Integer.TryParse(Convert.ToString(apprStatusId), id)
        Select Case id
            Case 2, 3, 4 : Return "st-agensi"
            Case 5 : Return "st-pengesah"
            Case 7, 8 : Return "st-peraku"
            Case 10 : Return "st-lulus"
            Case 6, 9 : Return "st-tolak"
            Case 11, 12 : Return "st-info"
            Case Else : Return "st-lain"
        End Select
    End Function

    Private Sub btnReset_Click(sender As Object, e As EventArgs) Handles btnReset.Click
        Response.Redirect(Request.RawUrl)
    End Sub
    Protected Sub GridView1_PageIndexChanged(sender As Object, e As EventArgs) Handles GridView1.PageIndexChanged
        'CallFilter()
    End Sub

    Private Sub CallFilter()
        Dim ds As SqlDataSource = SqlDataSourceGrid
        'GlobalClass.procSearch(ds, pnlFilter)
    End Sub

    Protected Sub FormView1_ItemInserting(ByVal sender As Object, ByVal e As System.Web.UI.WebControls.FormViewInsertEventArgs) Handles FormView1.ItemInserting
        Dim titleTxt As TextBox = DirectCast(FormView1.FindControl("txtJenisLesen_Description"), TextBox)
        Dim title As String = titleTxt.Text

        '//run audit trail : Insert : Update : Delete : Login : Logout
        GlobalClass.auditTrail(idWindowTitle.InnerText, title, "Maklumat")
    End Sub

    Protected Sub FormView1_ItemUpdated(ByVal sender As Object, ByVal e As System.Web.UI.WebControls.FormViewUpdatedEventArgs) Handles FormView1.ItemUpdated

        ShowAlert("success", "", "Rekod berjaya dikemaskini")
        GridView1.DataBind()
    End Sub

    Protected Sub FormView1_ItemUpdating(ByVal sender As Object, ByVal e As System.Web.UI.WebControls.FormViewUpdateEventArgs) Handles FormView1.ItemUpdating
        Dim titleTxt As TextBox = DirectCast(FormView1.FindControl("txtJenisLesen_Description"), TextBox)
        Dim title As String = titleTxt.Text

        '//run audit trail : Insert : Update : Delete : Login : Logout
        GlobalClass.auditTrail(idWindowTitle.InnerText, title, "Kemaskini")
    End Sub

    Protected Sub Page_PreRenderComplete(ByVal sender As Object, ByVal e As System.EventArgs) Handles Me.PreRenderComplete

        Dim frmview() As Object = {FormView1}
        Dim lbutton() As Object = {} '//allow control
        Dim ctlDeny() As Object = {} '//deny control


        'If FormView1.CurrentMode = FormViewMode.Insert Then
        '    lnkSMAF.Add(DirectCast(FormView1.FindControl("InsertCancelButton"), LinkButton)) '//insert cancel
        'ElseIf FormView1.CurrentMode = FormViewMode.Edit Then
        '    lnkSMAF.Add(DirectCast(FormView1.FindControl("UpdatePrintButton"), LinkButton)) '//print
        'End If

        '//check Write
        Dim frmwrite As Boolean = GlobalClass.CheckPageWrite("Write", frmview, lbutton, ctlDeny)
        '// check gridview permission
        If frmwrite = False Then
            '//gridview select view
            '// (lajur 5 kini "Status" - dulu "grid delete" dan menyorok Status bagi pengguna tanpa kebenaran Write)
        End If
    End Sub

    Private Sub initPageName()
        '// get page name
        Dim menuName As String = GlobalClass.writeTitlePage(Request.QueryString("m_Id"), "")

        Dim idWindowTitle2 As HtmlGenericControl = DirectCast(FormView1.FindControl("idWindowTitle2"), HtmlGenericControl)
        Dim idWindowTitle3 As HtmlGenericControl = DirectCast(FormView1.FindControl("idWindowTitle3"), HtmlGenericControl)

        If menuName = "" Then
            menuName = "Jenis Lesen"
        End If

        idWindowTitle.InnerText = menuName
        Try
            idWindowTitle2.InnerText = idWindowTitle2.InnerText & " " & menuName
        Catch ex As Exception

        End Try
        Try
            idWindowTitle3.InnerText = idWindowTitle3.InnerText & " " & menuName
        Catch ex As Exception

        End Try

    End Sub

    Private Sub FormView1_DataBound(sender As Object, e As EventArgs) Handles FormView1.DataBound
        '// page name initial
        initPageName()
        '//check all ulasan
        Try
            Dim isViewOnly As Boolean = False
            Dim ApprStatusID As Integer = CInt(GridView1.SelectedDataKey.Values(2))

            If ApprStatusID <> 3 And Session.Item("sessionIsPenilai") <> "True" Or Session.Item("sessionIsReadOnly") = "True" Then

                If Session.Item("sessionIsPenilai") = "True" And ApprStatusID > 5 Or Session.Item("sessionIsPeraku") = "True" And ApprStatusID >= 9 Then

                    gvTabUlasan.Columns(5).Visible = "false"
                    gvTabUlasan.Columns(6).Visible = "false"

                    If Session.Item("sessionIsPenilai") = "True" Then
                    Else

                        gvTabBayaran.Columns(5).Visible = "false"
                        gvTabBayaran.Columns(6).Visible = "false"

                    End If

                    BT_Generate.Visible = "false"
                    BT_Maklumat.Visible = "false"

                    idFooter.Visible = "false"
                    divBtnKembali.Visible = "true"

                End If

            End If
            If getJabatanLesen(CInt(Session.Item("sessionEstateID"))) = False And ApprStatusID >= 5 Then
                gvTabUlasan.Columns(5).Visible = "false"
                gvTabUlasan.Columns(6).Visible = "false"
            End If

            If Session.Item("sessionIsPeraku") = "True" Or Session.Item("sessionIsPenilai") = "True" Then
                idFooter.Visible = "true"
                divBtnKembali.Visible = "false"
            End If

            ' Rekod bukan giliran pengguna: kekalkan mod baca sahaja selepas peraturan footer di atas
            If ModBukanGiliran Then TerapkanModBacaSahaja()

        Catch ex As Exception

        End Try
    End Sub

    Private Sub ShowAlert(statusMsg As String, titleMsg As String, strMsg As String)

        ScriptManager.RegisterStartupScript(Me, Page.GetType, "Script", "Swal.fire('" & titleMsg & "',
        '" & strMsg & "',
        '" & statusMsg & "');", True)

    End Sub

    Private Sub GridView1_RowDeleted(sender As Object, e As GridViewDeletedEventArgs) Handles GridView1.RowDeleted
        ShowAlert("success", "", "Rekod berjaya dikemaskini")
    End Sub

    Protected Sub btnBack_Click(sender As Object, e As EventArgs)
        backToList()
    End Sub

    Private Sub backToList()
        idListing.Visible = True
        TabContainer1.Visible = False
        idFooter.Visible = False
        GridView1.SelectedIndex = -1
        divBtnKembali.Visible = False
    End Sub

    Protected Sub btnViewDetail_Click(sender As Object, e As EventArgs)

    End Sub

    Private Function checkMandatoryField() As Boolean

        Dim ApprStatusID As Integer = CInt(GridView1.SelectedDataKey.Values(2))

        Dim retval As Boolean = True

        ' Status 3 (Lawatan Tapak): pegawai IK Inspektorat mesti menjana kandungan surat sebelum hantar ulasan
        If ApprStatusID = 3 AndAlso Session("sessionOCS")?.ToString() = "3" AndAlso Not CB_SuratFail.Checked Then
            If Not HasSuratContent(CInt(GridView1.SelectedDataKey.Values(0)), "LIK") Then
                ShowAlert("error", "", "Kandungan surat masih kosong. Sila jana laporan sebelum hantar ulasan.")
                retval = False
            End If
        End If

        If ApprStatusID = 4 Then

            If CB_SuratFail.Checked And ((FU_Lampiran1.Visible = True And FU_Lampiran1.HasFile = False) Or
        (HL_Lampiran1.Visible = True And HL_Lampiran1.Text.Length < 1)) Then

                ShowAlert("error", "", "Sila pilih fail surat yang ingin dimuat naik.")
                retval = False

            End If


            If CB_SuratFail.Checked = False Then

                If TB_TarikhPeriksa.Text.Length = 0 Then

                    ShowAlert("error", "", "Sila pilih tarikh pemeriksaan dan tekan simpan surat.")
                    retval = False

                End If

                ' Tarikh pengesahan hanya dipaparkan & diwajibkan untuk KB (Penilai)
                If Session("sessionIsPenilai")?.ToString() = "True" AndAlso
                   (TB_TarikhSurat.Text.Length = 0 OrElse TB_TarikhSurat.Text.Contains("1900")) Then

                    ShowAlert("error", "", "Sila pilih tarikh pengesahan dan tekan simpan surat.")
                    retval = False

                End If

                If TB_NoRujukan.Text.Length = 0 Or Trim(TB_NoRujukan.Text) = "MPK/599/401/" Then

                    ShowAlert("error", "", "Sila isi no rujukan dan tekan simpan surat.")
                    retval = False

                End If

                If ddlTandatangan.SelectedIndex = 0 Then

                    ShowAlert("error", "", "Sila pilih tandatangan dan tekan simpan surat.")
                    retval = False

                End If

            End If

        End If

        Return retval
    End Function

    ''' <summary>True jika permohonan mempunyai sekurang-kurangnya satu perenggan surat (LESEN_PermohonanSurat) bagi jenis laporan yang diberi.</summary>
    Private Function HasSuratContent(permohonanId As Integer, jenisReportPrefix As String) As Boolean
        Using myConnection As New SqlConnection(ConfigurationManager.ConnectionStrings("webcon_ConnectionStr").ConnectionString)
            Dim sql As String = "SELECT COUNT(*) FROM LESEN_PermohonanSurat " &
                                "WHERE Permohonan_ID = @Permohonan_ID AND JenisReport LIKE @JenisReport " &
                                "AND LEN(LTRIM(RTRIM(ISNULL(CAST(IsiKandungan AS NVARCHAR(MAX)), '')))) > 0"
            Using myCommand As New SqlCommand(sql, myConnection)
                myCommand.Parameters.AddWithValue("@Permohonan_ID", permohonanId)
                myCommand.Parameters.AddWithValue("@JenisReport", jenisReportPrefix & "%")
                myConnection.Open()
                Return CInt(myCommand.ExecuteScalar()) > 0
            End Using
        End Using
    End Function

    Protected Sub btnSubmit_Click(sender As Object, e As EventArgs)

        Dim agensiType As String = If(IsDBNull(GridView1.SelectedDataKey.Values(3)), "J", GridView1.SelectedDataKey.Values(3))
        'Dim isSuccess As Boolean = checkMandatoryField()

        If agensiType <> "J" Then
            processSubmit()
        Else
            If checkMandatoryField() Then
                processSubmit()
            End If
        End If



    End Sub

    Private Sub processSubmit()
        If True Then

            Dim Permohonan_ID As Integer = CInt(GridView1.SelectedDataKey.Values(0))
            Dim AgensiID As Integer = If(IsDBNull(GridView1.SelectedDataKey.Values(1)), 0, CInt(GridView1.SelectedDataKey.Values(1)))
            Dim ApprStatusID As Integer = CInt(GridView1.SelectedDataKey.Values(2))

            Dim ddlSokongUlasan As DropDownList = DirectCast(fvSokongUlasan.FindControl("ddlSokongUlasan"), DropDownList)
            Dim txtNotaUlasan As TextBox = DirectCast(fvSokongUlasan.FindControl("txtNotaUlasan"), TextBox)
            Dim ddlPengesahSokongUlasan As DropDownList = DirectCast(fvSokongUlasan.FindControl("ddlPengesahSokongUlasan"), DropDownList)
            Dim txtPengesahNotaKelulusan As TextBox = DirectCast(fvSokongUlasan.FindControl("txtPengesahNotaKelulusan"), TextBox)
            Dim ikAssignCheck As Boolean = True

            Using myConnection As New SqlConnection(ConfigurationManager.ConnectionStrings("webcon_ConnectionStr").ConnectionString)

                Dim SQL As String = ""

                '2  Pilih Pegawai Lawatan Tapak Jabatan/Agensi
                '3  Lawatan Tapak Jabatan/Agensi
                '4	Pengesah Jabatan/Agensi
                '5	Pengesah Jabatan Lesen

                If AgensiID > 0 Then

                    Dim fldName As String = "IsLawatanTapakUlasan"
                    If ApprStatusID = 2 Then
                        fldName = "StatusID"

                        SQL = "UPDATE LESEN_PermohonanAgensi set " & fldName & " = 3, LastModDt = getdate(), ikAssign = @PengesahID /*,PengesahID = @PengesahID */ 
					where Permohonan_ID = @Permohonan_ID 
					and case when JabatanAgensi_ID is null then 0 else JabatanAgensi_ID end = @AgensiId "

                        ikAssignCheck = getikAssignCheck(Permohonan_ID)

                    ElseIf ApprStatusID = 3 Then
                        fldName = "IsLawatanTapakUlasan"

                        SQL = "UPDATE LESEN_PermohonanAgensi set " & fldName & " = 1, LastModDt = getdate() 
					where Permohonan_ID = @Permohonan_ID 
					and case when JabatanAgensi_ID is null then 0 else JabatanAgensi_ID end = @AgensiId "

                    ElseIf ApprStatusID = 4 Then
                        fldName = "IsPenilaian"

                        SQL = "UPDATE LESEN_PermohonanAgensi set " & fldName & " = 1, LastModDt = getdate(), 
					PengesahStatusID = @PengesahStatusID, PengesahNotaKelulusan = @PengesahNotaKelulusan,
					PengesahID = @PengesahID
					where Permohonan_ID = @Permohonan_ID 
					and case when JabatanAgensi_ID is null then 0 else JabatanAgensi_ID end = @AgensiId "

                        Try
                            Dim hdnFiedlJabatanAgensiType As HiddenField = DirectCast(fvSokongUlasan.FindControl("hdnFiedlJabatanAgensiType"), HiddenField)

                            If hdnFiedlJabatanAgensiType.Value = "L" Then
                                SQL = SQL & ";UPDATE LESEN_PermohonanAgensi set " & fldName & " = 1, LastModDt = getdate(),
								StatusID = @PengesahStatusID, NotaKelulusan = @PengesahNotaKelulusan
								where Permohonan_ID = @Permohonan_ID 
								and case when JabatanAgensi_ID is null then 0 else JabatanAgensi_ID end = @AgensiId "
                            End If
                        Catch ex As Exception

                        End Try


                    ElseIf ApprStatusID = 5 Then
                        fldName = "IsPeraku"

                        SQL = "UPDATE LESEN_PermohonanAgensi set " & fldName & " = 1, LastModDt = getdate(),
					StatusID = @StatusID, NotaKelulusan = @NotaKelulusan
					where Permohonan_ID = @Permohonan_ID 
					and case when JabatanAgensi_ID is null then 0 else JabatanAgensi_ID end = @AgensiId "

                    End If

                Else

                End If

                Dim myCommand As New SqlCommand(SQL, myConnection)

                myCommand.Parameters.AddWithValue("@Permohonan_ID", Permohonan_ID)
                myCommand.Parameters.AddWithValue("@AgensiId", AgensiID)
                myCommand.Parameters.AddWithValue("@ApprStatusID", ApprStatusID)
                myCommand.Parameters.AddWithValue("@SessionUserName", Session.Item("SessionUserName"))
                myCommand.Parameters.AddWithValue("@StatusID", ddlSokongUlasan.SelectedValue)
                myCommand.Parameters.AddWithValue("@NotaKelulusan", txtNotaUlasan.Text)
                myCommand.Parameters.AddWithValue("@PengesahStatusID", ddlPengesahSokongUlasan.SelectedValue)
                myCommand.Parameters.AddWithValue("@PengesahNotaKelulusan", txtPengesahNotaKelulusan.Text)
                myCommand.Parameters.AddWithValue("@PengesahID", Session.Item("sessionUsersId"))

                If ikAssignCheck = True Then

                    Dim statusLama As String = AuditAliran.Status(Permohonan_ID, AgensiID, False)

                    myConnection.Open()

                    Dim recordset As Integer = myCommand.ExecuteNonQuery()

                    '//start insert

                    If recordset Then
                        LogSubmitAudit(Permohonan_ID, AgensiID, ApprStatusID, statusLama, ddlSokongUlasan, txtNotaUlasan, ddlPengesahSokongUlasan, txtPengesahNotaKelulusan)
                        ShowAlert("success", "", "Rekod berjaya dihantar")
                        GridView1.DataBind()
                        backToList()
                    End If

                    myConnection.Close()

                Else
                    ShowAlert("error", "", "Sila Pilih Staff")

                End If

            End Using

        End If
    End Sub

    ''' <summary>Audit bagi butang Simpan / Hantar Ulasan (status 2 - 5) mengikut langkah semasa.</summary>
    Private Sub LogSubmitAudit(pid As Integer, agensiId As Integer, apprStatusId As Integer, statusLama As String,
                               ddlSokong As DropDownList, txtNota As TextBox, ddlPengesah As DropDownList, txtPengesahNota As TextBox)
        Dim tindakan As String = AuditAliran.HANTAR_ULASAN
        Dim catatan As String = ""
        Select Case apprStatusId
            Case 2
                tindakan = AuditAliran.TETAPKAN_PEGAWAI
            Case 4
                tindakan = AuditAliran.PENGESAHAN_ULASAN
                catatan = AuditAliran.Gabung(If(ddlPengesah IsNot Nothing AndAlso ddlPengesah.SelectedItem IsNot Nothing, "Keputusan: " & ddlPengesah.SelectedItem.Text, ""),
                                             AuditAliran.Nota("Nota", If(txtPengesahNota IsNot Nothing, txtPengesahNota.Text, "")))
            Case 5
                catatan = AuditAliran.Gabung(If(ddlSokong IsNot Nothing AndAlso ddlSokong.SelectedItem IsNot Nothing, "Keputusan: " & ddlSokong.SelectedItem.Text, ""),
                                             AuditAliran.Nota("Nota", If(txtNota IsNot Nothing, txtNota.Text, "")))
        End Select
        AuditAliran.Log(idWindowTitle.InnerText, tindakan, pid, agensiId, False, statusLama, catatan)
    End Sub

    Private Function getikAssignCheck(permohonan_ID As Integer) As Boolean
        Dim retval As Boolean = False

        Using myConnection As New SqlConnection(ConfigurationManager.ConnectionStrings("webcon_ConnectionStr").ConnectionString)

            Dim Sql As String = "select * from 
            LESEN_PermohonanAgensi a
            inner join LESEN_PermohonanAgensiStaff b on b.PermohonanAgensi_ID = a.PermohonanAgensi_ID
            where a.Permohonan_ID=@Permohonan_ID"

            Dim myCommand As New SqlCommand(Sql, myConnection)

            myCommand.Parameters.AddWithValue("@Permohonan_ID", permohonan_ID)

            myConnection.Open()

            Dim myReader As SqlDataReader = myCommand.ExecuteReader

            If myReader.Read Then
                retval = True
            End If
            '//start insert

            myConnection.Close()

        End Using

        Return retval
    End Function

    Protected Sub btnApprove_Click(sender As Object, e As EventArgs)

        Dim Permohonan_ID As Integer = CInt(GridView1.SelectedDataKey.Values(0))
        Dim AgensiID As Integer = If(IsDBNull(GridView1.SelectedDataKey.Values(1)), 0, CInt(GridView1.SelectedDataKey.Values(1)))
        Dim ApprStatusID As Integer = CInt(GridView1.SelectedDataKey.Values(2))
        Dim txtNotaKelulusanPengesah As TextBox = DirectCast(fvNotaKelulusan.FindControl("txtNotaKelulusanPengesah"), TextBox)
        Dim txtNotaKelulusan As TextBox = DirectCast(fvNotaKelulusan.FindControl("txtNotaKelulusan"), TextBox)
        Dim rblNotaKelulusanKJ As RadioButtonList = DirectCast(fvNotaKelulusan.FindControl("rblNotaKelulusanKJ"), RadioButtonList)

        Using myConnection As New SqlConnection(ConfigurationManager.ConnectionStrings("webcon_ConnectionStr").ConnectionString)

            Dim SQL As String = ""

            '2  mohon ulasan
            '3  Penilaian Jabatan/Agensi
            '4	Peraku Jabatan/Agensi
            '5	Penilaian Jabatan Lesen
            '8	Peraku Jabatan Lesen

            Dim statusUpdate As Integer = 7

            If ApprStatusID = 5 Then
                statusUpdate = 8
            ElseIf ApprStatusID = 8 Then
                statusUpdate = 10
            End If

            If AgensiID = 0 Then
                If ApprStatusID = 5 And Is24JamLulusSementara(Permohonan_ID) Then
                    ' 24 jam: Pengesah lulus dahulu (sementara); bila semua agensi selesai, trigger agensi kembalikan ke Pengesah
                    SQL = "UPDATE LESEN_Permohonan set StatusID = 10, StatusIDPengesah = 1, LastModDt = getdate(),
                LastModID = @SessionUserName ,NotaKelulusanPengesah = @NotaKelulusanPengesah,
                Lulus24JamID = @SessionUserName, Lulus24JamDt = getdate()
                where Permohonan_ID = @Permohonan_ID "
                ElseIf ApprStatusID = 5 Then
                    SQL = "UPDATE LESEN_Permohonan set StatusID = " & statusUpdate & ", StatusIDPengesah = 1, LastModDt = getdate(),
                LastModID = @SessionUserName ,NotaKelulusanPengesah = @NotaKelulusanPengesah
                where Permohonan_ID = @Permohonan_ID "
                ElseIf ApprStatusID = 8 Then
                    SQL = "UPDATE LESEN_Permohonan set StatusID = " & statusUpdate & ", LastModDt = getdate(), 
                LastModID = @SessionUserName ,NotaKelulusan = @NotaKelulusan, NotaKelulusanKJ = @NotaKelulusanKJ
                where Permohonan_ID = @Permohonan_ID "
                End If

            End If

            Dim myCommand As New SqlCommand(SQL, myConnection)

            myCommand.Parameters.AddWithValue("@Permohonan_ID", Permohonan_ID)
            myCommand.Parameters.AddWithValue("@AgensiId", AgensiID)
            myCommand.Parameters.AddWithValue("@ApprStatusID", ApprStatusID)
            myCommand.Parameters.AddWithValue("@SessionUserName", Session.Item("SessionUserName"))
            myCommand.Parameters.AddWithValue("@NotaKelulusanPengesah", txtNotaKelulusanPengesah.Text)
            myCommand.Parameters.AddWithValue("@NotaKelulusan", txtNotaKelulusan.Text)
            myCommand.Parameters.AddWithValue("@NotaKelulusanKJ", rblNotaKelulusanKJ.SelectedValue)

            Dim statusLama As String = AuditAliran.Status(Permohonan_ID, 0, False)

            myConnection.Open()

            Dim recordset As Integer = myCommand.ExecuteNonQuery()

            If recordset Then
                ' Audit: status 5 = Pengesah sokong, status 8 = Peraku lulus
                AuditAliran.Log(idWindowTitle.InnerText, If(ApprStatusID = 5, AuditAliran.SOKONG, AuditAliran.LULUS), Permohonan_ID, 0, False, statusLama,
                                AuditAliran.Gabung(AuditAliran.Nota("Nota Pengesah", txtNotaKelulusanPengesah.Text),
                                                   AuditAliran.Nota("Nota Kelulusan", txtNotaKelulusan.Text),
                                                   If(ApprStatusID = 8 AndAlso rblNotaKelulusanKJ.SelectedItem IsNot Nothing, "KJ: " & rblNotaKelulusanKJ.SelectedItem.Text, "")))
                ShowAlert("success", "", "Rekod berjaya dihantar")
            End If
            '//start insert

            myConnection.Close()

        End Using

        GridView1.DataBind()
        backToList()

    End Sub

    Protected Sub btnReject_Click(sender As Object, e As EventArgs)

        Dim Permohonan_ID As Integer = CInt(GridView1.SelectedDataKey.Values(0))
        Dim AgensiID As Integer = If(IsDBNull(GridView1.SelectedDataKey.Values(1)), 0, CInt(GridView1.SelectedDataKey.Values(1)))
        Dim ApprStatusID As Integer = CInt(GridView1.SelectedDataKey.Values(2))
        Dim txtNotaKelulusanPengesah As TextBox = DirectCast(fvNotaKelulusan.FindControl("txtNotaKelulusanPengesah"), TextBox)
        Dim txtNotaKelulusan As TextBox = DirectCast(fvNotaKelulusan.FindControl("txtNotaKelulusan"), TextBox)

        Using myConnection As New SqlConnection(ConfigurationManager.ConnectionStrings("webcon_ConnectionStr").ConnectionString)

            Dim SQL As String = ""

            '2  mohon ulasan
            '3  Penilaian Jabatan/Agensi
            '4	Peraku Jabatan/Agensi
            '5	Penilaian Jabatan Lesen
            '8	Peraku Jabatan Lesen

            Dim statusUpdate As Integer = 7

            If ApprStatusID = 5 Then
                statusUpdate = 6
            ElseIf ApprStatusID = 8 Then
                statusUpdate = 9
            ElseIf ApprStatusID = 10 Then
                statusUpdate = 6
            End If

            If AgensiID = 0 Then

                If ApprStatusID = 5 Then
                    SQL = "UPDATE LESEN_Permohonan set StatusID = " & statusUpdate & ",StatusIDPengesah = 0, 
                    LastModDt = getdate(), LastModID = @SessionUserName ,NotaKelulusanPengesah = @NotaKelulusanPengesah
                where Permohonan_ID = @Permohonan_ID "
                Else
                    SQL = "UPDATE LESEN_Permohonan set StatusID = " & statusUpdate & ", LastModDt = getdate(), 
                LastModID = @SessionUserName ,NotaKelulusan = @NotaKelulusan
                where Permohonan_ID = @Permohonan_ID "
                End If

            End If

            Dim myCommand As New SqlCommand(SQL, myConnection)

            myCommand.Parameters.AddWithValue("@Permohonan_ID", Permohonan_ID)
            myCommand.Parameters.AddWithValue("@AgensiId", AgensiID)
            myCommand.Parameters.AddWithValue("@ApprStatusID", ApprStatusID)
            myCommand.Parameters.AddWithValue("@SessionUserName", Session.Item("SessionUserName"))
            myCommand.Parameters.AddWithValue("@NotaKelulusanPengesah", txtNotaKelulusanPengesah.Text)
            myCommand.Parameters.AddWithValue("@NotaKelulusan", txtNotaKelulusan.Text)

            Dim statusLama As String = AuditAliran.Status(Permohonan_ID, 0, False)

            myConnection.Open()

            Dim recordset As Integer = myCommand.ExecuteNonQuery()

            If recordset Then
                ' Audit: status 5 = Pengesah tidak sokong, selain itu = tolak
                AuditAliran.Log(idWindowTitle.InnerText, If(ApprStatusID = 5, AuditAliran.TIDAK_SOKONG, AuditAliran.TOLAK), Permohonan_ID, 0, False, statusLama,
                                AuditAliran.Gabung(AuditAliran.Nota("Nota Pengesah", txtNotaKelulusanPengesah.Text),
                                                   AuditAliran.Nota("Nota Kelulusan", txtNotaKelulusan.Text)))
                ShowAlert("success", "", "Rekod berjaya dihantar")
            End If
            '//start insert

            myConnection.Close()

        End Using

        GridView1.DataBind()
        backToList()

    End Sub

    Protected Sub btnAddNewPenjaja_Click(sender As Object, e As EventArgs)
        Dim Permohonan_ID As Integer = CInt(GridView1.SelectedDataKey.Values(0))

        Using myConnection As New SqlConnection(ConfigurationManager.ConnectionStrings("webcon_ConnectionStr").ConnectionString)

            Dim SQL As String = ""

            SQL = "Insert Into LESEN_PenjajaUlasan (PermohonanID, CreatedDt, CreatorID) Values 
                 (@Permohonan_ID, getdate(), @SessionUserName) "

            Dim myCommand As New SqlCommand(SQL, myConnection)

            myCommand.Parameters.AddWithValue("@Permohonan_ID", Permohonan_ID)
            myCommand.Parameters.AddWithValue("@SessionUsersId", Session.Item("SessionUsersId"))
            myCommand.Parameters.AddWithValue("@SessionUserName", Session.Item("SessionUserName"))

            myConnection.Open()

            Dim recordset As Integer = myCommand.ExecuteNonQuery()

            If recordset Then
                gvTabPenjajaUlasan.EditIndex = CInt(gvTabPenjajaUlasan.Rows.Count)

            End If

            myConnection.Close()

            gvTabPenjajaUlasan.DataBind()

            Page.SetFocus(Me.ui_btnPageBottom.ClientID)

        End Using
    End Sub



    Protected Sub btnAddNew_Click(sender As Object, e As EventArgs)
        Dim Permohonan_ID As Integer = CInt(GridView1.SelectedDataKey.Values(0))
        Dim AgensiID As Integer = If(IsDBNull(GridView1.SelectedDataKey.Values(1)), 0, CInt(GridView1.SelectedDataKey.Values(1)))
        Dim ApprStatusID As Integer = CInt(GridView1.SelectedDataKey.Values(2))

        Using myConnection As New SqlConnection(ConfigurationManager.ConnectionStrings("webcon_ConnectionStr").ConnectionString)

            Dim SQL As String = ""

            SQL = "Insert Into LESEN_KadarBayaran (KadarBayaran_PermohonanID,KadarBayaran_PermohonanAgensiID,KadarBayaran_UserID,CreatedDt,CreatorID) Values 
                 (@Permohonan_ID,case when @AgensiId = 0 then NULL else @AgensiId end,@SessionUsersID, getdate(), @SessionUserName)  "

            Dim myCommand As New SqlCommand(SQL, myConnection)

            myCommand.Parameters.AddWithValue("@Permohonan_ID", Permohonan_ID)
            myCommand.Parameters.AddWithValue("@AgensiId", CInt(Session.Item("sessionEstateID")))
            myCommand.Parameters.AddWithValue("@ApprStatusID", ApprStatusID)
            myCommand.Parameters.AddWithValue("@SessionUsersId", Session.Item("SessionUsersId"))
            myCommand.Parameters.AddWithValue("@SessionUserName", Session.Item("SessionUserName"))

            myConnection.Open()

            Dim recordset As Integer = myCommand.ExecuteNonQuery()

            '//start insert - tab bayaran

            If recordset Then
                gvTabBayaran.EditIndex = CInt(gvTabBayaran.Rows.Count)

            End If

            myConnection.Close()

            gvTabBayaran.DataBind()

            Page.SetFocus(Me.ui_btnPageBottom.ClientID)

        End Using
    End Sub

    Protected Sub btnAddNewUpload_Click(sender As Object, e As EventArgs)
        Dim Permohonan_ID As Integer = CInt(GridView1.SelectedDataKey.Values(0))
        Dim AgensiID As Integer = If(IsDBNull(GridView1.SelectedDataKey.Values(1)), 0, CInt(GridView1.SelectedDataKey.Values(1)))
        Dim ApprStatusID As Integer = CInt(GridView1.SelectedDataKey.Values(2))

        Using myConnection As New SqlConnection(ConfigurationManager.ConnectionStrings("webcon_ConnectionStr").ConnectionString)

            Dim SQL As String = ""

            SQL = "Insert Into LESEN_UlasanFail (UlasanFail_PermohonanID,UlasanFail_PermohonanAgensiID,UlasanFail_UserID,CreatedDt,CreatorID) Values 
                 (@Permohonan_ID,case when @AgensiId = 0 then NULL else @AgensiId end,@SessionUsersID, getdate(), @SessionUserName)  "

            Dim myCommand As New SqlCommand(SQL, myConnection)

            myCommand.Parameters.AddWithValue("@Permohonan_ID", Permohonan_ID)
            myCommand.Parameters.AddWithValue("@AgensiId", CInt(Session.Item("sessionEstateID")))
            myCommand.Parameters.AddWithValue("@ApprStatusID", ApprStatusID)
            myCommand.Parameters.AddWithValue("@SessionUsersId", Session.Item("SessionUsersId"))
            myCommand.Parameters.AddWithValue("@SessionUserName", Session.Item("SessionUserName"))

            myConnection.Open()

            Dim recordset As Integer = myCommand.ExecuteNonQuery()

            '//start insert

            If recordset Then
                gvTabUlasan.EditIndex = CInt(gvTabUlasan.Rows.Count)

            End If

            myConnection.Close()

            gvTabUlasan.DataBind()

            Page.SetFocus(Me.ui_btnPageBottom.ClientID)

        End Using
    End Sub

    Private Sub gvTabUlasan_RowUpdated(sender As Object, e As GridViewUpdatedEventArgs) Handles gvTabUlasan.RowUpdated
        '//
    End Sub
    Private Sub gvTabUlasan_RowUpdating(sender As Object, e As GridViewUpdateEventArgs) Handles gvTabUlasan.RowUpdating
        Dim LinkButton1 As LinkButton
        Dim btnUpload As Button
        Dim txtUlasanFail_FilePath As FileUpload
        If Request.Browser.IsMobileDevice Then
            LinkButton1 = CType(gvTabUlasan.Rows(e.RowIndex).FindControl("LinkButton1Mobile"), LinkButton)
            btnUpload = CType(gvTabUlasan.Rows(e.RowIndex).FindControl("btnUploadMobile"), Button)
            txtUlasanFail_FilePath = CType(gvTabUlasan.Rows(e.RowIndex).FindControl("txtUlasanFail_FilePathMobile"), FileUpload)
        Else
            LinkButton1 = CType(gvTabUlasan.Rows(e.RowIndex).FindControl("LinkButton1"), LinkButton)
            btnUpload = CType(gvTabUlasan.Rows(e.RowIndex).FindControl("btnUpload"), Button)
            txtUlasanFail_FilePath = CType(gvTabUlasan.Rows(e.RowIndex).FindControl("txtUlasanFail_FilePath"), FileUpload)
        End If

        Dim updatePanelUlasan As UpdatePanel = CType(gvTabUlasan.Rows(e.RowIndex).FindControl("updatePanelUlasan"), UpdatePanel)
        Dim uid As Guid = Guid.NewGuid()
        Dim fn As String = System.IO.Path.GetFileName(txtUlasanFail_FilePath.PostedFile.FileName)

        Dim localPath As String = "~/doc/" & "" & uid.ToString & fn
        Dim SaveLocation As String = Server.MapPath(localPath)

        If (txtUlasanFail_FilePath.PostedFile IsNot Nothing) AndAlso (txtUlasanFail_FilePath.PostedFile.ContentLength > 0) Then

            '//delete previous file
            If e.OldValues("UlasanFail_FilePath") <> "" Then

                Dim deleteFilePath As String = Server.MapPath(e.OldValues("UlasanFail_FilePath"))

                If System.IO.File.Exists(deleteFilePath) Then
                    System.IO.File.Delete(deleteFilePath)
                End If

            End If

            If updateUploadFile(txtUlasanFail_FilePath, SaveLocation) Then

                e.NewValues("UlasanFail_FileName") = txtUlasanFail_FilePath.PostedFile.FileName
                e.NewValues("UlasanFail_ContentType") = txtUlasanFail_FilePath.PostedFile.ContentType
                e.NewValues("UlasanFail_FilePath") = localPath

            Else

            End If


        Else

            'e.NewValues("UlasanFail_FileName") = e.OldValues("UlasanFail_FileName")
            'e.NewValues("UlasanFail_ContentType") = e.OldValues("UlasanFail_ContentType")
            'e.NewValues("UlasanFail_FilePath") = e.OldValues("UlasanFail_FilePath")
        End If



    End Sub


    Private Function updateUploadFile(txtUlasanFail_FilePath As FileUpload, saveLocation As String) As Boolean
        'lblDummy.Text = saveLocation
        Dim retval As Boolean = True

        If (txtUlasanFail_FilePath.PostedFile IsNot Nothing) AndAlso (txtUlasanFail_FilePath.PostedFile.ContentLength > 0) Then

            Try
                Dim fileExtention As String = txtUlasanFail_FilePath.PostedFile.ContentType
                Dim fileLenght As Integer = txtUlasanFail_FilePath.PostedFile.ContentLength

                If fileExtention = "image/jpeg" OrElse fileExtention = "image/x-png" Then 'fileExtention = "image/png"

                    '//image
                    If fileLenght <= (1048576 * 10) Then '1048576 => 1M
                        Dim bmpPostedImage As System.Drawing.Bitmap = New System.Drawing.Bitmap(txtUlasanFail_FilePath.PostedFile.InputStream)
                        Dim fixedImage As Image = FixImageOrientation(bmpPostedImage)
                        Dim objImage As System.Drawing.Image = ScaleImage(fixedImage, 1024)
                        objImage.Save(saveLocation, ImageFormat.Jpeg)

                        'MessageBox("Fail berjaya dimuatnaik", Me)
                        ShowAlert("success", "", "Fail berjaya dimuatnaik")
                    Else
                        'MessageBox("Image size cannot be more then 5 MB!", Me)
                        ShowAlert("error", "", "Saiz imej tidak boleh melebihi 10MB!")
                        retval = False
                    End If
                Else

                    If fileExtention = "application/pdf" Then

                        '//not image
                        If fileLenght <= (1048576 * 10) Then '1048576 => 1M
                            'Dim bmpPostedImage As System.Drawing.Bitmap = New System.Drawing.Bitmap(txtUlasanFail_FilePath.PostedFile.InputStream)
                            'Dim objImage As System.Drawing.Image = ScaleImage(bmpPostedImage, 1024)
                            'objImage.Save(SaveLocation, ImageFormat.Jpeg)

                            Try
                                txtUlasanFail_FilePath.PostedFile.SaveAs(saveLocation)
                            Catch ex As Exception
                                MessageBox(ex.Message, Me)
                            End Try


                            'MessageBox("Fail berjaya dimuatnaik", Me)
                            ShowAlert("success", "", "Fail berjaya dimuatnaik")

                        Else
                            'MessageBox("Image size cannot be more then 5 MB!", Me)
                            ShowAlert("error", "", "Saiz fail tidak boleh melebihi 10MB!")
                            retval = False
                        End If

                    Else
                        'MessageBox("Format Fail PDF Sahaja!", Me)
                        ShowAlert("error", "", "Format fail JPEG atau PDF sahaja dibenarkan!")
                        retval = False
                    End If


                End If

            Catch ex As Exception
                MessageBox(ex.Message, Me)
                retval = False
                'lblmsg.Text = "Error: " & ex.Message
                'lblmsg.Style.Add("Color", "Red")
            End Try
        Else
            MessageBox("Muat naik fail gagal. Sila cuba sekali lagi", Me)
            retval = False
        End If

        Return retval
    End Function
    Public Shared Function FixImageOrientation(img As Image) As Image
        Const OrientationKey As Integer = &H112
        If img.PropertyIdList.Contains(OrientationKey) Then
            Dim prop = img.GetPropertyItem(OrientationKey)
            Dim orientation As Integer = BitConverter.ToUInt16(prop.Value, 0)

            Select Case orientation
                ' Case 3
                    ' img.RotateFlip(RotateFlipType.Rotate180FlipNone)
                ' Case 6
                    ' img.RotateFlip(RotateFlipType.Rotate90FlipNone)
                ' Case 8
                    ' img.RotateFlip(RotateFlipType.Rotate270FlipNone)
                Case 0, 1
                    ' No rotation required.
                Case 2
                    img.RotateFlip(RotateFlipType.RotateNoneFlipX)
                Case 3
                    img.RotateFlip(RotateFlipType.Rotate180FlipNone)
                Case 4
                    img.RotateFlip(RotateFlipType.Rotate180FlipX)
                Case 5
                    img.RotateFlip(RotateFlipType.Rotate90FlipX)
                Case 6
                    img.RotateFlip(RotateFlipType.Rotate90FlipNone)
                Case 7
                    img.RotateFlip(RotateFlipType.Rotate270FlipX)
                Case 8
                    img.RotateFlip(RotateFlipType.Rotate270FlipNone)
            End Select

            ' buang metadata supaya tak kacau lagi
            img.RemovePropertyItem(OrientationKey)
        End If
        Return img
    End Function

    Public Sub MessageBox(ByVal Msg As String, ByVal obj As System.Web.UI.Page)
        Dim jscript As String
        Dim x = "OURServices"
        ScriptManager.RegisterClientScriptBlock(Me.Page, Me.[GetType](), "Alert", "alert('" & Msg & "');", True)
    End Sub

    Public Property OriginalImageSize As Size
    Public Property NewImageSize As Size

    Public Shared Function ScaleImage(ByVal image As System.Drawing.Image, ByVal maxHeight As Integer) As System.Drawing.Image
        Dim ratio = CDbl(maxHeight) / image.Height
        Dim newWidth = CInt((image.Width * ratio))
        Dim newHeight = CInt((image.Height * ratio))
        Dim newImage = New Bitmap(newWidth, newHeight)

        Using g = Graphics.FromImage(newImage)
            g.DrawImage(image, 0, 0, newWidth, newHeight)
        End Using

        Return newImage
    End Function
    Protected Sub btnUpload_Click(sender As Object, e As EventArgs)

        Dim btn As Button = CType(sender, Button)
        Dim row As GridViewRow = CType(btn.NamingContainer, GridViewRow)

        'Dim btnUpload As Button = CType(row.FindControl("btnUpload"), Button)
        'Dim currPageScriptManager As ScriptManager = TryCast(ScriptManager.GetCurrent(Page), ScriptManager)

        'currPageScriptManager.RegisterAsyncPostBackControl(btnUpload)


        'Dim txtUlasanFail_FilePath As FileUpload = CType(row.FindControl("txtUlasanFail_FilePath"), FileUpload)
        'updateUploadFile(txtUlasanFail_FilePath)
    End Sub

    Private Sub gvTabUlasan_RowDataBound(sender As Object, e As GridViewRowEventArgs) Handles gvTabUlasan.RowDataBound

        If e.Row.RowType = DataControlRowType.DataRow Then
            Dim btnUpload As Button = CType(e.Row.Cells(0).FindControl("btnUpload"), Button)
            Dim LinkButton1 As LinkButton

            If Request.Browser.IsMobileDevice Then
                LinkButton1 = CType(e.Row.Cells(0).FindControl("LinkButton1Mobile"), LinkButton)
            Else
                LinkButton1 = CType(e.Row.Cells(0).FindControl("LinkButton1"), LinkButton)
            End If

            If btnUpload IsNot Nothing Then

                Dim currPageScriptManager As ScriptManager = TryCast(ScriptManager.GetCurrent(Page), ScriptManager)

                'RegisterAsyncPostBackControl
                'currPageScriptManager.RegisterPostBackControl(btnUpload)
                currPageScriptManager.RegisterPostBackControl(LinkButton1)

            End If

            If btnKembaliIK.Visible OrElse ModBukanGiliran Then
                Dim lbEditMobile As LinkButton = TryCast(e.Row.FindControl("lbEditMobile"), LinkButton)
                If lbEditMobile IsNot Nothing Then
                    lbEditMobile.Visible = False
                End If
            End If
        End If


    End Sub

    Private Sub gvTabBayaran_RowDataBound(sender As Object, e As GridViewRowEventArgs) Handles gvTabBayaran.RowDataBound
        If e.Row.RowType = DataControlRowType.DataRow AndAlso (btnKembaliIK.Visible OrElse ModBukanGiliran) Then
            Dim lbEditMobile As LinkButton = TryCast(e.Row.FindControl("lbEditMobile"), LinkButton)
            If lbEditMobile IsNot Nothing Then
                lbEditMobile.Visible = False
            End If
        End If
    End Sub

    Private Sub gvTabPenjajaUlasan_RowDataBound(sender As Object, e As GridViewRowEventArgs) Handles gvTabPenjajaUlasan.RowDataBound
        If e.Row.RowType = DataControlRowType.DataRow AndAlso (btnKembaliIK.Visible OrElse ModBukanGiliran) Then
            Dim lbEditMobile As LinkButton = TryCast(e.Row.FindControl("lbEditMobile"), LinkButton)
            If lbEditMobile IsNot Nothing Then
                lbEditMobile.Visible = False
            End If
        End If
    End Sub

    Private Sub gvTabUlasan_RowDeleting(sender As Object, e As GridViewDeleteEventArgs) Handles gvTabUlasan.RowDeleting


        If e.Values("UlasanFail_FilePath") <> "" Then

            Dim deleteFilePath As String = Server.MapPath(e.Values("UlasanFail_FilePath"))

            If System.IO.File.Exists(deleteFilePath) Then
                System.IO.File.Delete(deleteFilePath)
            End If


        End If

    End Sub

    Private Sub gvTabUlasan_DataBound(sender As Object, e As EventArgs) Handles gvTabUlasan.DataBound

    End Sub

    ' Seksyen Lampiran: lampiran permohonan ('LA') untuk semua; lampiran MPK ('U') hanya untuk agensi dalaman (Jabatan Lesen / jabatan dalaman)
    ' Disambungkan melalui OnSelecting dalam markup (kawalan berada dalam templat, tiada pemboleh ubah WithEvents)
    Protected Sub SqlDataSourceTabLampiran_Selecting(sender As Object, e As SqlDataSourceSelectingEventArgs)
        Dim estateId As Integer = If(IsNumeric(Session("sessionEstateID")), CInt(Session("sessionEstateID")), 0)
        Dim isAgensiDalaman As Boolean = getJabatanLesen(estateId) OrElse getJabatanDalaman(estateId)
        e.Command.Parameters("@IsAgensiDalaman").Value = If(isAgensiDalaman, 1, 0)
    End Sub

    Protected Sub GridViewReport_SelectedIndexChanged(ByVal sender As Object, ByVal e As System.EventArgs) Handles GridViewReport.SelectedIndexChanged
        FormViewReport.ChangeMode(DetailsViewMode.Edit)
    End Sub

    Private Sub FormViewReport_ItemInserted(sender As Object, e As FormViewInsertedEventArgs) Handles FormViewReport.ItemInserted
        GridViewReport.DataBind()
    End Sub

    Private Sub FormViewReport_ItemUpdated(sender As Object, e As FormViewUpdatedEventArgs) Handles FormViewReport.ItemUpdated
        ShowAlert("success", "", "Rekod berjaya dikemaskini")
        GridViewReport.DataBind()
    End Sub

    Private Sub GridViewReport_RowDeleted(sender As Object, e As GridViewDeletedEventArgs) Handles GridViewReport.RowDeleted
        ShowAlert("success", "", "Rekod berjaya dikemaskini")
        GridViewReport.DataBind()
    End Sub

    Private Sub GridView1_RowCommand(sender As Object, e As GridViewCommandEventArgs) Handles GridView1.RowCommand

        If e.CommandName = "Surat" Then
            Dim intRow As Integer = CInt(e.CommandArgument)
            Dim Permohonan_ID As String = CStr(Me.GridView1.DataKeys(intRow)("Permohonan_ID"))
            'Dim AgensiID As String = CStr(Me.GridView1.DataKeys(intRow)("AgensiID"))
            Dim AgensiID As String = If(IsDBNull(Me.GridView1.DataKeys(intRow)("AgensiID")), Session.Item("sessionOCS"), CStr(Me.GridView1.DataKeys(intRow)("AgensiID")))
            Dim JenisLesenIdList As String = CStr(Me.GridView1.DataKeys(intRow)("JenisLesenIdList"))

            Dim res As Boolean = UpdateTotalViews(Permohonan_ID, AgensiID)

            If res = False Then
                MessageBox("ERROR_UpdateTotalViews", Me)
            End If

            ViewSuratMohon(Permohonan_ID, AgensiID, JenisLesenIdList)

        End If

    End Sub

    Private Sub ViewSuratMohon(permohonanID As String, agensiID As String, JenisLesenIdList As String)
        Dim sql As String = ""
        'Dim jenisLesenDesc = {"mpk_suratmohonulasan", "mpk_suratmohonulasan_psr", "mpk_suratmohonulasan_anj", "mpk_suratmohonulasan_pjj", "mpk_suratmohonulasan_bb", "mpk_suratmohonulasan_ep"}
        Dim jenisLesenDescLuar = {"mpk_suratmohonulasan_l", "mpk_suratmohonulasan_psr_l", "mpk_suratmohonulasan_anj_l", "mpk_suratmohonulasan_pjj_l", "mpk_suratmohonulasan_bb_l", "mpk_suratmohonulasan_ep_l"}

        Try
            sql = "SELECT a.Permohonan_ID, a.TarikhMohon, a.CreatedDt, CAST(a.NamaSyarikat AS varchar(200)) AS NamaSyarikat, a.NoPendaftaran, a.NoAkaun, a.AlamatPremis, a.JenisPerniagaan, a.PemilikBaru, " &
            "a.AlamatBaru, a.JenisPerniagaanBaru, a.NamaBaruSyarikat, a.BillboardLokasi, a.LokasiPasar1, a.LokasiPasar2, a.LokasiPasar3, a.JenisPasar, a.JenisPerniagaanPasar, a.JumlahPetak, a.AnjingAlamat, " &
            "a.AnjingJenisMohon, a.AnjingJenisPremis, a.AlamatPenjajaan, a.JenisPerniagaanPenjaja, FORMAT(CAST(a.MasaPenjaja1 AS DATETIME), 'hh:mm tt') AS MasaPenjaja1, FORMAT(CAST(a.MasaPenjaja2 AS DATETIME), 'hh:mm tt') AS MasaPenjaja2, " &
            "a.TarikhBatal, a.PenganjurEkspo, a.NamaEkspo, a.LokasiEkspo, a.NoTelEkspo, a.TarikhEkspo1, a.TarikhEkspo2, " &
            "a.KontraktorIklan, a.NoTelKontraktor, a.UkuranBanting, a.BilBanting, a.TarikhBanting1, a.TarikhBanting2, a.NoResitBanting, a.NoSiriStiker, a.TarikhBanting3, " &
            "a.MasaEkspo1, a.MasaEkspo2, a.Rujukan, a.NoAkaunCukai, a.IsBatal, a.JenisLesenDescList, a.JenisLesenIdList, a.SaizIklanList, a.CahayaIklanList, a.UnitIklanList, a.LokasiList, a.BakaAnjingList, a.AnjingJantanList, " &
            "a.AnjingBetinaList, a.AnjingJantanMandulList, a.AnjingBetinaMandulList, e.JabatanAgensi_Address, e.JabatanAgensi_Kepada, b.Pemohon_Name, b.Pemohon_ICNo, b.Pemohon_PassportNo, b.Pemohon_Address, " &
            "b.Pemohon_Email, b.Pemohon_MobileNo, b.Pemohon_TelNo, g.Users_Fullname, g.Users_Signature " &
            "FROM LESEN_Permohonan a INNER JOIN LESEN_Pemohon b ON a.Permohonan_PemohonID = b.Pemohon_ID " &
            "INNER JOIN LESEN_PermohonanAgensi d ON a.Permohonan_ID = d.Permohonan_ID " &
            "INNER JOIN LESEN_JabatanAgensi e ON d.JabatanAgensi_ID = e.JabatanAgensi_ID " &
            "LEFT JOIN TBL_USERS g ON g.Users_Id = (case when e.JabatanAgensi_Type = 'J' then a.TandatanganMohonUlasanId when e.JabatanAgensi_Type = 'L' then a.TandatanganMohonUlasanLuarId end) " &
            "WHERE a.Permohonan_ID=" & permohonanID & " AND e.JabatanAgensi_ID = " & agensiID

            Dim ReportVar As String = jenisLesenDescLuar(0)

            'Select Case JenisLesenIdList
            '    Case "2", "25"
            '        ReportVar = jenisLesenDesc(1)
            '    Case "3"
            '        ReportVar = jenisLesenDesc(2)
            '    Case "4"
            '        ReportVar = jenisLesenDesc(3)
            '    Case "5"
            '        ReportVar = jenisLesenDesc(4)
            '    Case "15"
            '        ReportVar = jenisLesenDesc(5)
            'End Select

            'If CInt(agensiID) > 3 Then

            Select Case JenisLesenIdList
                Case "2", "25"
                    ReportVar = jenisLesenDescLuar(1)
                Case "3"
                    ReportVar = jenisLesenDescLuar(2)
                Case "4"
                    ReportVar = jenisLesenDescLuar(3)
                Case "5"
                    ReportVar = jenisLesenDescLuar(4)
                Case "15"
                    ReportVar = jenisLesenDescLuar(5)
            End Select

            'End If

            Dim pobjData(0, 1)
            Dim lStrReportName = ReportVar + ".rpt"

            'Dim sessionActiveMonthYearID As String = GlobalClass.getIDActiveMonthByEstateID(Session.Item("sessionEstateCode"), DirectCast(FormView1.FindControl("cmbYear"), DropDownList).SelectedValue, DirectCast(FormView1.FindControl("cmbMonth"), DropDownList).SelectedValue)

            pobjData(0, 0) = "paraSQL" : pobjData(0, 1) = sql

            Dim kunciReport As String = ReportVar & "_" & DateTime.Now.Ticks.ToString()
            Session.Item("ReportName" + kunciReport) = lStrReportName
            Session.Item("pobjData" + kunciReport) = pobjData
            Session.Item("pathUrl" + kunciReport) = "~/lesen/report/mohonulasan"
            'MessageBox(Session.Item("pathUrl" + kunciReport), Me)
            Session.Item("reportPrintType") = "pdf"

            ScriptManager.RegisterClientScriptBlock(Me.Page, Me.[GetType](), ReportVar, "window.open('../ReportViewer.aspx?name=" + kunciReport + "', '_blank', '');", True)
        Catch ex As Exception
            MessageBox(ex.Message, Me)
        End Try
    End Sub



    Protected Sub CheckBox1_CheckedChanged(sender As Object, e As EventArgs)

        Try
            Dim Permohonan_ID As Integer = GridView1.SelectedDataKey.Values(0)
            Dim AgensiID As Integer = GridView1.SelectedDataKey.Values(1)

            Dim row As GridViewRow = (CType((CType(sender, CheckBox)).NamingContainer, GridViewRow))
            Dim index As Integer = row.RowIndex
            Dim cb1 As CheckBox = CType(gvIK.Rows(index).FindControl("cbSelect"), CheckBox)
            Dim hdID As HiddenField = CType(gvIK.Rows(index).FindControl("hdID"), HiddenField)

            Using myConnection As New SqlConnection(ConfigurationManager.ConnectionStrings("webcon_ConnectionStr").ConnectionString)

                Dim SQL As String = ""

                If cb1.Checked Then
                    SQL = "insert into LESEN_PermohonanAgensiStaff (PermohonanAgensiStaffID_UsersID,PermohonanAgensi_ID)
							select top 1 @usersID, a.PermohonanAgensi_ID from LESEN_PermohonanAgensi a 
							where a.Permohonan_ID = @Permohonan_ID and a.JabatanAgensi_ID = @AgensiId "
                Else
                    SQL = "delete a
					from LESEN_PermohonanAgensiStaff a
					where a.PermohonanAgensiStaffID_UsersID = @usersID
					and PermohonanAgensi_ID IN (select x.PermohonanAgensi_ID from LESEN_PermohonanAgensi x where x.Permohonan_ID=@Permohonan_ID 
					and x.JabatanAgensi_ID=@AgensiId) "
                End If


                Dim myCommand As New SqlCommand(SQL, myConnection)

                myCommand.Parameters.AddWithValue("@Permohonan_ID", Permohonan_ID)
                myCommand.Parameters.AddWithValue("@AgensiId", AgensiID)
                myCommand.Parameters.AddWithValue("@usersID", CInt(hdID.Value))

                myConnection.Open()

                Dim recordset As Integer = myCommand.ExecuteNonQuery()

                '//start execute

                If recordset Then
                    gvTabUlasan.EditIndex = CInt(gvTabUlasan.Rows.Count)

                End If

                myConnection.Close()

            End Using

        Catch ex As Exception
            MessageBox(ex.Message, Me)
        End Try

    End Sub

    Private Function UpdateTotalViews(permohonanID As String, agensiID As String) As Boolean

        Try

            Using myConnection As New SqlConnection(ConfigurationManager.ConnectionStrings("webcon_ConnectionStr").ConnectionString)

                Dim SQL As String = "UPDATE LESEN_PermohonanAgensi SET totalViews = totalViews + 1 
                WHERE Permohonan_ID = @Permohonan_ID AND JabatanAgensi_ID = @AgensiId"


                Dim myCommand As New SqlCommand(SQL, myConnection)

                myCommand.Parameters.AddWithValue("@Permohonan_ID", permohonanID)
                myCommand.Parameters.AddWithValue("@AgensiId", agensiID)

                myConnection.Open()

                Dim recordset As Integer = myCommand.ExecuteNonQuery()

                If recordset > 0 Then
                    Return True

                Else
                    Return False

                End If

                myConnection.Close()

            End Using

        Catch ex As Exception
            MessageBox(ex.Message, Me)
            'Return False
        End Try

        Return False

    End Function

    Private Function GetIsSuratFail(pid As Integer) As Boolean

        Dim isFail As Boolean

        Using myConnection As New SqlConnection(ConfigurationManager.ConnectionStrings("webcon_ConnectionStr").ConnectionString)

            myConnection.Open()

            Dim SQL As String = "SELECT IsSuratPemeriksaanFail FROM LESEN_Permohonan WHERE Permohonan_ID = @Permohonan_ID"

            Dim myCommandSelect As New SqlCommand(SQL, myConnection)
            myCommandSelect.Parameters.AddWithValue("@Permohonan_ID", pid)

            Dim myReader As SqlDataReader = myCommandSelect.ExecuteReader

            Try
                If myReader.Read Then

                    isFail = CBool(myReader.Item("IsSuratPemeriksaanFail"))

                End If

            Catch ex As Exception
                MessageBox("ERROR", Me)
            End Try

            myReader.Close()
            myConnection.Close()

        End Using

        Return isFail

    End Function

    Protected Sub BT_ViewMail_Command(sender As Object, e As CommandEventArgs)

        'Dim jid As Integer = CInt(Me.FormView1.DataKey("JenisLesen_ID"))
        Dim pid As Integer = GridView1.SelectedDataKey.Values(0)

        If GetIsSuratFail(pid) Then
            ViewSuratPemeriksaanFail(pid)
        Else
            ViewSuratPemeriksaanAuto(pid, True)
            'If Session.Item("isDisablePrintSession") = "Y" Then
            '    ViewSuratPemeriksaanAuto(pid, False)
            'Else
            '    ViewSuratPemeriksaanAuto(pid, True)
            'End If

        End If

    End Sub

    Protected Sub BT_Generate_Command(sender As Object, e As CommandEventArgs)

        ' Status 5 ke atas: jana laporan hanya dibenarkan dalam mod jana surat lewat
        If CInt(GridView1.SelectedDataKey.Values(2)) >= 5 AndAlso Not ModJanaSuratLewat Then
            ShowAlert("error", "", "Laporan tidak boleh dijana pada status ini.")
            Return
        End If

        If TB_TarikhPeriksa.Text.Length = 0 Then

            ShowAlert("error", "", "Sila pilih tarikh pemeriksaan.")
            Return

        End If

        Dim jidList() As String = CStr(GridView1.SelectedDataKey.Values("JenisLesenIdList")).Split(","c)
        Dim jid As String = CStr(GridView1.SelectedDataKey.Values("JenisLesenIdList"))
        Dim pid As Integer = GridView1.SelectedDataKey.Values(0)
        Dim namatemplatList() As String = CStr(DDL_SuratTemplat.SelectedValue).Split(","c)
        Dim jenisrepot As String = namatemplatList(0)
        Dim namatemplat As String = namatemplatList(1)

        If jid = "4" Then

            If TabPenjajaUlasan.Visible = False Then
                TabPenjajaUlasan.Visible = True
            End If

            insertPenjajaUlasan(pid, 1)

            'Return

        End If

        'Dim jenisReport As String = "LIL"
        Dim rujukan As String = ""
        Dim tarikhmohon As String = ""
        Dim jenisperniagaan As String = ""
        Dim jenispasar As String = ""
        Dim jumlahpetak As String = ""
        Dim jenisperniagaanpasar As String = ""
        Dim lokasipasar As String = ""
        Dim totalamount As Double = 0

        Using myConnection As New SqlConnection(ConfigurationManager.ConnectionStrings("webcon_ConnectionStr").ConnectionString)

            myConnection.Open()

            Dim SQL4 As String = "SELECT Rujukan, CONVERT(varchar, TarikhMohon, 103) AS TarikhMohon, 
                    IIF(JenisPerniagaanBaru is null, JenisPerniagaan, JenisPerniagaanBaru) AS JenisPerniagaan, JenisPasar, 
                    JenisPerniagaanPasar, JumlahPetak, LokasiPasar1, LokasiPasar2, LokasiPasar3 
                    FROM LESEN_Permohonan WHERE Permohonan_ID = @Permohonan_ID"

            Dim myCommandSelect4 As New SqlCommand(SQL4, myConnection)
            myCommandSelect4.Parameters.AddWithValue("@Permohonan_ID", pid)

            Dim myReader4 As SqlDataReader = myCommandSelect4.ExecuteReader

            Try
                If myReader4.Read Then

                    rujukan = myReader4.Item("Rujukan").ToString
                    tarikhmohon = myReader4.Item("TarikhMohon").ToString
                    jenisperniagaan = myReader4.Item("JenisPerniagaan").ToString
                    jenispasar = myReader4.Item("JenisPasar").ToString
                    jenisperniagaanpasar = myReader4.Item("JenisPerniagaanPasar").ToString
                    jumlahpetak = myReader4.Item("JumlahPetak").ToString
                    lokasipasar = myReader4.Item("LokasiPasar1").ToString

                    If myReader4.Item("LokasiPasar2").ToString.Length > 0 Then
                        lokasipasar = lokasipasar & ", " & myReader4.Item("LokasiPasar2").ToString
                    End If

                    If myReader4.Item("LokasiPasar3").ToString.Length > 0 Then
                        lokasipasar = lokasipasar & ", " & myReader4.Item("LokasiPasar3").ToString
                    End If

                End If

            Catch ex As Exception
                MessageBox(ex.Message, Me)
            End Try

            myReader4.Close()
            myConnection.Close()

            myConnection.Open()

            Dim SQL As String = "DELETE FROM LESEN_PermohonanSurat WHERE Permohonan_ID=@Permohonan_ID AND JenisReport LIKE 'LIK%'; 
                    INSERT INTO LESEN_PermohonanSurat (Permohonan_ID, JenisReport, P1, P2, P3, IsiKandungan, CreatedDt, ModDt)
                    SELECT @Permohonan_ID AS Permohonan_ID, JenisReport, P1, P2, P3, 
                    REPLACE(
                        REPLACE(
                            REPLACE(
                                REPLACE(
                                    REPLACE(
                                        REPLACE(
                                            REPLACE(
                                                REPLACE(
                                                    REPLACE(CAST(IsiKandungan AS VARCHAR(MAX)), '{@TahunIni}', @@TahunIni), 
                                                '{@JumlahKadarBayaran}', @@JumlahKadarBayaran), 
                                            '{@Rujukan}', IIF(CHARINDEX(' ', @@Rujukan) > 0, @@Rujukan, REPLACE(@@Rujukan, 'MPK/599/401/', 'MPK/599/401/ ')) ),
                                        '{@TarikhPemeriksaan}',@@TarikhPemeriksaan),
                                    '{@JenisPasar}',@@JenisPasar),
                                '{@JenisPerniagaanPasar}',@@JenisPerniagaanPasar),
                            '{@JumlahPetak}',@@JumlahPetak),
                        '{@LokasiPasar}',@@LokasiPasar), 
                    '{@JenisPerniagaan}',@@JenisPerniagaan) AS IsiKandungan, 
                    GETDATE() AS CreatedDt, GETDATE() AS ModDt 
                    FROM LESEN_ReportTemplate
                    WHERE JenisLesen_ID=@JenisLesen_ID AND JenisReport=@JenisReport AND NamaTemplat=@NamaTemplat;"

            Dim myCommandSelect As New SqlCommand(SQL, myConnection)
            myCommandSelect.Parameters.AddWithValue("@JenisLesen_ID", jidList(0))
            myCommandSelect.Parameters.AddWithValue("@JenisReport", jenisrepot)
            myCommandSelect.Parameters.AddWithValue("@NamaTemplat", namatemplat)
            myCommandSelect.Parameters.AddWithValue("@Permohonan_ID", pid)

            myCommandSelect.Parameters.AddWithValue("@@TahunIni", DateTime.Now.Year.ToString)
            myCommandSelect.Parameters.AddWithValue("@@JumlahKadarBayaran", totalamount.ToString("N2"))
            myCommandSelect.Parameters.AddWithValue("@@Rujukan", rujukan)
            'myCommandSelect.Parameters.AddWithValue("@@TarikhMohon", tarikhmohon)
            myCommandSelect.Parameters.AddWithValue("@@JenisPerniagaan", jenisperniagaan.ToLower())
            myCommandSelect.Parameters.AddWithValue("@@JenisPasar", jenispasar)
            myCommandSelect.Parameters.AddWithValue("@@JenisPerniagaanPasar", jenisperniagaanpasar)
            myCommandSelect.Parameters.AddWithValue("@@JumlahPetak", jumlahpetak)
            myCommandSelect.Parameters.AddWithValue("@@LokasiPasar", StrConv(lokasipasar, VbStrConv.ProperCase))

            Dim cvtDate = CDate(TB_TarikhPeriksa.Text).ToString("dd/MM/yyyy")
            myCommandSelect.Parameters.AddWithValue("@@TarikhPemeriksaan", cvtDate)

            Try
                myCommandSelect.ExecuteNonQuery()
                ShowAlert("success", "", "Laporan pemeriksaan berjaya dijana.")
                GridViewReport.DataBind()
            Catch ex As Exception
                MessageBox(ex.Message, Me)
            End Try

            myConnection.Close()

        End Using

    End Sub

    Protected Sub BT_Generate1_Command(sender As Object, e As CommandEventArgs)

        If TB_TarikhPeriksa.Text.Length = 0 Then

            ShowAlert("error", "", "Sila pilih tarikh pemeriksaan.")
            Return

        End If

        Dim jidList() As String = CStr(GridView1.SelectedDataKey.Values("JenisLesenIdList")).Split(","c)
        Dim jid As String = CStr(GridView1.SelectedDataKey.Values("JenisLesenIdList"))
        Dim pid As Integer = GridView1.SelectedDataKey.Values(0)

        If jid = "4" Then

            If TabPenjajaUlasan.Visible = False Then
                TabPenjajaUlasan.Visible = True
            End If

            insertPenjajaUlasan(pid, 0)

            Return

        End If

        Dim jenisReport As String = "LIB"
        Dim rujukan As String = ""
        Dim tarikhmohon As String = ""
        Dim jenispasar As String = ""
        Dim jumlahpetak As String = ""
        Dim jenisperniagaanpasar As String = ""
        Dim lokasipasar As String = ""
        Dim totalamount As Double = 0

        Using myConnection As New SqlConnection(ConfigurationManager.ConnectionStrings("webcon_ConnectionStr").ConnectionString)

            myConnection.Open()

            Dim SQL4 As String = "SELECT Rujukan, CONVERT(varchar, TarikhMohon, 103) AS TarikhMohon, JenisPasar, JenisPerniagaanPasar, JumlahPetak, LokasiPasar1, LokasiPasar2, LokasiPasar3 FROM LESEN_Permohonan WHERE Permohonan_ID = @Permohonan_ID"

            Dim myCommandSelect4 As New SqlCommand(SQL4, myConnection)
            myCommandSelect4.Parameters.AddWithValue("@Permohonan_ID", pid)

            Dim myReader4 As SqlDataReader = myCommandSelect4.ExecuteReader

            Try
                If myReader4.Read Then

                    rujukan = myReader4.Item("Rujukan").ToString
                    tarikhmohon = myReader4.Item("TarikhMohon").ToString
                    jenispasar = myReader4.Item("JenisPasar").ToString
                    jenisperniagaanpasar = myReader4.Item("JenisPerniagaanPasar").ToString
                    jumlahpetak = myReader4.Item("JumlahPetak").ToString
                    lokasipasar = myReader4.Item("LokasiPasar1").ToString

                    If myReader4.Item("LokasiPasar2").ToString.Length > 0 Then
                        lokasipasar = lokasipasar & ", " & myReader4.Item("LokasiPasar2").ToString
                    End If

                    If myReader4.Item("LokasiPasar3").ToString.Length > 0 Then
                        lokasipasar = lokasipasar & ", " & myReader4.Item("LokasiPasar3").ToString
                    End If

                End If

            Catch ex As Exception
                MessageBox(ex.Message, Me)
            End Try

            myReader4.Close()
            myConnection.Close()

            myConnection.Open()

            Dim SQL As String = "DELETE FROM LESEN_PermohonanSurat WHERE Permohonan_ID=@Permohonan_ID AND JenisReport=@JenisReport; 
                    INSERT INTO LESEN_PermohonanSurat (Permohonan_ID, JenisReport, P1, P2, P3, IsiKandungan, CreatedDt, ModDt)
                    SELECT @Permohonan_ID AS Permohonan_ID, JenisReport, P1, P2, P3, 
                    REPLACE(
                        REPLACE(
                            REPLACE(
                                REPLACE(
                                    REPLACE(
                                        REPLACE(
                                            REPLACE(
                                                REPLACE(CAST(IsiKandungan AS VARCHAR(MAX)), '{@TahunIni}', @@TahunIni), 
                                            '{@JumlahKadarBayaran}', @@JumlahKadarBayaran), 
                                        '{@Rujukan}', IIF(CHARINDEX(' ', @@Rujukan) > 0, @@Rujukan, REPLACE(@@Rujukan, 'MPK/599/401/', 'MPK/599/401/ ')) ),
                                    '{@TarikhPemeriksaan}',@@TarikhPemeriksaan),
                                '{@JenisPasar}',@@JenisPasar),
                            '{@JenisPerniagaanPasar}',@@JenisPerniagaanPasar),
                        '{@JumlahPetak}',@@JumlahPetak),
                    '{@LokasiPasar}',@@LokasiPasar) AS IsiKandungan, 
                    GETDATE() AS CreatedDt, GETDATE() AS ModDt 
                    FROM LESEN_ReportTemplate
                    WHERE JenisLesen_ID=@JenisLesen_ID AND JenisReport=@JenisReport;"

            Dim myCommandSelect As New SqlCommand(SQL, myConnection)
            myCommandSelect.Parameters.AddWithValue("@JenisLesen_ID", jidList(0))
            myCommandSelect.Parameters.AddWithValue("@JenisReport", jenisReport)
            myCommandSelect.Parameters.AddWithValue("@Permohonan_ID", pid)

            myCommandSelect.Parameters.AddWithValue("@@TahunIni", DateTime.Now.Year.ToString)
            myCommandSelect.Parameters.AddWithValue("@@JumlahKadarBayaran", totalamount.ToString("N2"))
            myCommandSelect.Parameters.AddWithValue("@@Rujukan", rujukan)
            'myCommandSelect.Parameters.AddWithValue("@@TarikhMohon", tarikhmohon)
            myCommandSelect.Parameters.AddWithValue("@@JenisPasar", jenispasar)
            myCommandSelect.Parameters.AddWithValue("@@JenisPerniagaanPasar", jenisperniagaanpasar)
            myCommandSelect.Parameters.AddWithValue("@@JumlahPetak", jumlahpetak)
            myCommandSelect.Parameters.AddWithValue("@@LokasiPasar", lokasipasar)

            Dim cvtDate = CDate(TB_TarikhPeriksa.Text).ToString("dd/MM/yyyy")
            myCommandSelect.Parameters.AddWithValue("@@TarikhPemeriksaan", cvtDate)

            Try
                myCommandSelect.ExecuteNonQuery()
                ShowAlert("success", "", "Laporan pemeriksaan berjaya dijana.")
                GridViewReport.DataBind()
            Catch ex As Exception
                MessageBox(ex.Message, Me)
            End Try

            myConnection.Close()

        End Using

    End Sub

    Protected Sub btnSaveLetter_Click(sender As Object, e As EventArgs)

        If CB_SuratFail.Checked And ((FU_Lampiran1.Visible = True And FU_Lampiran1.HasFile = False) Or
            (HL_Lampiran1.Visible = True And HL_Lampiran1.Text.Length < 1)) Then

            ShowAlert("error", "", "Sila pilih fail surat yang ingin dimuat naik.")
            Return

        End If

        Dim isSuccess As Boolean = True
        Dim PermohonanID As Integer = CInt(GridView1.SelectedDataKey.Values(0))

        'MessageBox(PermohonanID, Me)

        If CB_SuratFail.Checked = False Then

            If TB_TarikhPeriksa.Text.Length = 0 Then

                ShowAlert("error", "", "Sila pilih tarikh pemeriksaan.")
                Return

            End If

            'If TB_TarikhSurat.Text.Length = 0 Then

            '    ShowAlert("error", "", "Sila pilih tarikh surat.")
            '    Return

            'End If

            If TB_NoRujukan.Text.Length = 0 Or Trim(TB_NoRujukan.Text) = "MPK/599/401/" Then

                ShowAlert("error", "", "Sila isi no rujukan.")
                Return

            End If

            If ddlTandatangan.SelectedIndex = 0 Then

                ShowAlert("error", "", "Sila pilih tandatangan.")
                Return

            End If

            Dim cvtDate = CDate(TB_TarikhPeriksa.Text).ToString("dd/MM/yyyy")

            Using myConnection As New SqlConnection(ConfigurationManager.ConnectionStrings("webcon_ConnectionStr").ConnectionString)

                myConnection.Open()

                Dim SQL As String = "UPDATE LESEN_Permohonan SET TandatanganPemeriksaanId = @TandatanganPemeriksaanId, TarikhPemeriksaan = @TarikhPemeriksaan,
                                    TarikhSuratPemeriksaan = @TarikhSuratPemeriksaan, RujukanInspektorat = @RujukanInspektorat 
                                    WHERE Permohonan_ID = @Permohonan_ID"

                Dim myCommandSelect As New SqlCommand(SQL, myConnection)
                myCommandSelect.Parameters.AddWithValue("@Permohonan_ID", PermohonanID)
                myCommandSelect.Parameters.AddWithValue("@TandatanganPemeriksaanId", ddlTandatangan.SelectedValue)
                myCommandSelect.Parameters.AddWithValue("@TarikhPemeriksaan", TB_TarikhPeriksa.Text)
                myCommandSelect.Parameters.AddWithValue("@TarikhSuratPemeriksaan", TB_TarikhSurat.Text)
                myCommandSelect.Parameters.AddWithValue("@RujukanInspektorat", TB_NoRujukan.Text)

                Try
                    Dim recordset As Integer = myCommandSelect.ExecuteNonQuery()

                Catch ex As Exception
                    isSuccess = False
                    MessageBox("ERROR", Me)

                End Try

                myConnection.Close()

            End Using

        End If

        Dim uid As Guid = Guid.NewGuid()

        If FU_Lampiran1.HasFile Then

            Dim fn As String = System.IO.Path.GetFileName(FU_Lampiran1.PostedFile.FileName)

            Dim localPath As String = "~/doc/" & "" & uid.ToString & fn
            Dim SaveLocation As String = Server.MapPath(localPath)

            If (FU_Lampiran1.PostedFile IsNot Nothing) AndAlso (FU_Lampiran1.PostedFile.ContentLength > 0) Then

                If updateUploadFile(FU_Lampiran1, SaveLocation) Then

                    Using myConnection As New SqlConnection(ConfigurationManager.ConnectionStrings("webcon_ConnectionStr").ConnectionString)

                        myConnection.Open()

                        ' Replace the previous file (if any) so there is only one 'SP' file per permohonan
                        Dim SQL As String = "DELETE FROM LESEN_PermohonanFail WHERE PermohonanFail_JenisLampiran = 'SP' AND PermohonanFail_PermohonanID = @Permohonan_ID;
                        INSERT INTO LESEN_PermohonanFail (PermohonanFail_PermohonanID, PermohonanFail_ContentType, PermohonanFail_FileName, PermohonanFail_FilePath, PermohonanFail_JenisLampiran)
                        VALUES (@Permohonan_ID, @ContentType, @FileName, @FilePath, 'SP')"

                        Dim myCommandSelect As New SqlCommand(SQL, myConnection)
                        myCommandSelect.Parameters.AddWithValue("@Permohonan_ID", PermohonanID)
                        myCommandSelect.Parameters.AddWithValue("@FileName", FU_Lampiran1.PostedFile.FileName)
                        myCommandSelect.Parameters.AddWithValue("@ContentType", FU_Lampiran1.PostedFile.ContentType)
                        myCommandSelect.Parameters.AddWithValue("@FilePath", localPath)

                        Try
                            Dim recordset As Integer = myCommandSelect.ExecuteNonQuery()
                            GetSuratFail(PermohonanID)
                        Catch ex As Exception
                            isSuccess = False
                            MessageBox("ERROR", Me)
                        End Try

                        myConnection.Close()

                    End Using

                Else

                End If

            Else

            End If
        Else

        End If

        If isSuccess Then
            isSuccess = SaveIsSuratFail(PermohonanID, CB_SuratFail.Checked)
        End If

        If isSuccess Then

            ShowAlert("success", "", "Surat pemeriksaan telah dikemaskini.")

        End If

    End Sub

    ''' <summary>
    ''' Saves the "muat naik surat manual" choice (CB_SuratFail) into IsSuratPemeriksaanFail,
    ''' so Lihat Laporan opens the uploaded file (1) or the generated report (0).
    ''' </summary>
    Private Function SaveIsSuratFail(pid As Integer, isFail As Boolean) As Boolean

        Using myConnection As New SqlConnection(ConfigurationManager.ConnectionStrings("webcon_ConnectionStr").ConnectionString)

            myConnection.Open()

            Dim SQL As String = "UPDATE LESEN_Permohonan SET IsSuratPemeriksaanFail = @IsSuratFail WHERE Permohonan_ID = @Permohonan_ID"

            Using myCommand As New SqlCommand(SQL, myConnection)
                myCommand.Parameters.AddWithValue("@Permohonan_ID", pid)
                myCommand.Parameters.AddWithValue("@IsSuratFail", isFail)

                Try
                    myCommand.ExecuteNonQuery()
                    Return True
                Catch ex As Exception
                    MessageBox("ERROR", Me)
                    Return False
                End Try
            End Using

        End Using

    End Function

    Private Sub GetSuratFail(pid As Integer)

        ' Tiada fail: papar kotak muat naik (jangan kekalkan keadaan tersembunyi dari rekod sebelumnya)
        FU_Lampiran1.Visible = True
        BT_Cancel1.Visible = False
        HL_Lampiran1.Visible = False
        BT_Update1.Visible = False
        BT_Delete1.Visible = False

        Using myConnection As New SqlConnection(ConfigurationManager.ConnectionStrings("webcon_ConnectionStr").ConnectionString)

            myConnection.Open()

            Dim SQL As String = "SELECT PermohonanFail_FileName, PermohonanFail_FilePath, PermohonanFail_JenisLampiran FROM LESEN_PermohonanFail WHERE PermohonanFail_JenisLampiran = 'SP' AND PermohonanFail_PermohonanID = @Permohonan_ID"

            Dim myCommandSelect As New SqlCommand(SQL, myConnection)
            myCommandSelect.Parameters.AddWithValue("@Permohonan_ID", pid)

            Dim myReader As SqlDataReader = myCommandSelect.ExecuteReader

            Try

                If myReader.Read Then

                    HL_Lampiran1.Text = myReader.Item("PermohonanFail_FileName").ToString
                    HL_Lampiran1.NavigateUrl = myReader.Item("PermohonanFail_FilePath").ToString

                    FU_Lampiran1.Visible = False
                    BT_Cancel1.Visible = False
                    HL_Lampiran1.Visible = True
                    BT_Update1.Visible = True
                    BT_Delete1.Visible = True

                End If

            Catch ex As Exception
                'MessageBox("ERROR", Me)
            End Try

            myReader.Close()
            myConnection.Close()

        End Using
    End Sub

    Private Sub GetSuratContent(pid As Integer)

        Using myConnection As New SqlConnection(ConfigurationManager.ConnectionStrings("webcon_ConnectionStr").ConnectionString)

            myConnection.Open()

            Dim SQL As String = "SELECT TandatanganPemeriksaanId, TarikhPemeriksaan, TarikhSuratPemeriksaan, RujukanInspektorat FROM LESEN_Permohonan WHERE Permohonan_ID = @Permohonan_ID"

            Dim myCommandSelect As New SqlCommand(SQL, myConnection)
            myCommandSelect.Parameters.AddWithValue("@Permohonan_ID", pid)

            Dim myReader As SqlDataReader = myCommandSelect.ExecuteReader

            Try
                If myReader.Read Then

                    If myReader.Item("TandatanganPemeriksaanId").ToString().Length > 0 Then
                        ddlTandatangan.SelectedValue = myReader.Item("TandatanganPemeriksaanId")
                    End If

                    If myReader.Item("RujukanInspektorat").ToString().Length > 0 Then
                        TB_NoRujukan.Text = myReader.Item("RujukanInspektorat")
                    End If

                    If IsDBNull(myReader.Item("TarikhPemeriksaan")) = False Then
                        TB_TarikhPeriksa.Text = CDate(myReader.Item("TarikhPemeriksaan")).ToString("yyyy-MM-dd")
                    End If

                    If IsDBNull(myReader.Item("TarikhSuratPemeriksaan")) = False Then
                        If CDate(myReader.Item("TarikhSuratPemeriksaan")).Year > 1900 Then
                            TB_TarikhSurat.Text = CDate(myReader.Item("TarikhSuratPemeriksaan")).ToString("yyyy-MM-dd")
                        End If
                    End If

                End If

            Catch ex As Exception
                MessageBox("ERROR", Me)
            End Try

            myReader.Close()
            myConnection.Close()

        End Using

    End Sub

    Private Sub ViewSuratPemeriksaanFail(permohonanID As String)

        Dim filepath As String = ""

        Using myConnection As New SqlConnection(ConfigurationManager.ConnectionStrings("webcon_ConnectionStr").ConnectionString)

            myConnection.Open()

            Dim SQL As String = "SELECT PermohonanFail_FilePath FROM LESEN_PermohonanFail WHERE PermohonanFail_PermohonanID = @permohonanID AND PermohonanFail_JenisLampiran = 'SP'"

            Dim myCommandSelect As New SqlCommand(SQL, myConnection)
            myCommandSelect.Parameters.AddWithValue("@permohonanID", permohonanID)

            Dim myReader As SqlDataReader = myCommandSelect.ExecuteReader

            Try
                If myReader.Read Then

                    filepath = myReader.Item("PermohonanFail_FilePath")
                    filepath = filepath.Remove(0, 1)
                    ScriptManager.RegisterClientScriptBlock(Me.Page, Me.[GetType](), "", "window.open('.." + filepath + "', '_blank', '');", True)
                End If

            Catch ex As Exception

            End Try

            myReader.Close()
            myConnection.Close()

        End Using

    End Sub

    Private Sub ViewSuratPemeriksaanAuto(permohonanID As String, isPDF As Boolean)

        Dim sql As String = ""
        Dim jenisLesenDesc = {"mpk_suratpemeriksaan"}

        Try

            sql = "SELECT a.Permohonan_ID, a.TarikhPemeriksaan, 'True' AS IsDigitalSign, CAST(a.TarikhSuratPemeriksaan AS datetime) AS TarikhSuratPemeriksaan, 
                CAST(a.NamaSyarikat AS varchar(200)) AS NamaSyarikat, 
                f.NoPendaftaran, f.NoAkaun, f.AlamatPremis, f.JenisPerniagaan, f.PemilikBaru, f.AlamatBaru, 
                f.JenisPerniagaanBaru, f.NamaBaruSyarikat, f.BillboardLokasi, f.LokasiPasar1, f.LokasiPasar2, 
                f.LokasiPasar3, f.JenisPasar, f.JenisPerniagaanPasar, f.JumlahPetak, f.AnjingAlamat, e.name AS AnjingJenisPremisDesc, 
                f.AnjingJenisPremis, f.AlamatPenjajaan, f.JenisPerniagaanPenjaja, f.TarikhBatal, f.PenganjurEkspo,  
                f.NamaEkspo, f.LokasiEkspo, f.NoTelEkspo, f.TarikhEkspo1, f.TarikhEkspo2, f.MasaEkspo1, f.MasaEkspo2, 
                f.KontraktorIklan, f.NoTelKontraktor, f.UkuranBanting, f.BilBanting, f.TarikhBanting1, f.TarikhBanting2, f.NoResitBanting, f.NoSiriStiker, f.TarikhBanting3, 
                a.Rujukan, a.RujukanInspektorat, a.NoAkaunCukai, a.IsBatal, a.JenisLesenDescList, a.JenisLesenIdList, f.SaizIklanList, 
                f.CahayaIklanList, f.UnitIklanList, f.LokasiList, f.BakaAnjingList, f.AnjingJantanList, f.AnjingBetinaList, 
                f.AnjingJantanMandulList, f.AnjingBetinaMandulList, 
                b.Pemohon_Name, b.Pemohon_Address, b.Pemohon_ICNo, b.Pemohon_MobileNo, b.Pemohon_TelNo, 
                c.Users_Fullname, c.Users_Signature, d.P1, d.P2, d.P3, d.IsiKandungan 
                FROM LESEN_Permohonan a 
                INNER JOIN LESEN_PermohonanPembetulan f ON a.Permohonan_ID = f.Permohonan_ID 
                INNER JOIN LESEN_Pemohon b ON b.Pemohon_ID=a.Permohonan_PemohonID 
                LEFT JOIN TBL_USERS c ON a.TandatanganPemeriksaanId=c.Users_Id 
                LEFT JOIN LESEN_PermohonanSurat d ON d.Permohonan_ID=a.Permohonan_ID AND d.JenisReport LIKE 'LIK%' 
                LEFT JOIN TBL_LOOKUPS e ON e.id = a.AnjingJenisPremis 
                WHERE a.Permohonan_ID=@permohonanID ORDER BY d.P1, d.P2, d.P3"

            sql = sql.Replace("@permohonanID", permohonanID)

            Dim ReportVar As String = jenisLesenDesc(0)

            Dim pobjData(0, 1)
            Dim lStrReportName = ReportVar + ".rpt"

            'Dim sessionActiveMonthYearID As String = GlobalClass.getIDActiveMonthByEstateID(Session.Item("sessionEstateCode"), DirectCast(FormView1.FindControl("cmbYear"), DropDownList).SelectedValue, DirectCast(FormView1.FindControl("cmbMonth"), DropDownList).SelectedValue)

            pobjData(0, 0) = "paraSQL" : pobjData(0, 1) = sql

            Dim kunciReport As String = ReportVar & "_" & DateTime.Now.Ticks.ToString()
            Session.Item("ReportName" + kunciReport) = lStrReportName
            Session.Item("pobjData" + kunciReport) = pobjData
            Session.Item("pathUrl" + kunciReport) = "~/lesen/report/pemeriksaan"
            'MessageBox(Session.Item("pathUrl" + kunciReport), Me)

            If isPDF Then
                Session.Item("reportPrintType") = "pdf"
            Else
                Session.Item("reportPrintType") = ""
            End If

            ScriptManager.RegisterClientScriptBlock(Me.Page, Me.[GetType](), ReportVar, "window.open('../ReportViewer.aspx?name=" + kunciReport + "', '_blank', '');", True)
        Catch ex As Exception
            MessageBox(ex.Message, Me)
        End Try
    End Sub

    Protected Sub btnSaveInfo_Click(sender As Object, e As EventArgs)

        Dim isSuccess As Boolean = True
        Dim PermohonanID As Integer = CInt(GridView1.SelectedDataKey.Values(0))

        Using myConnection As New SqlConnection(ConfigurationManager.ConnectionStrings("webcon_ConnectionStr").ConnectionString)

            myConnection.Open()

            Dim SQL As String = "UPDATE LESEN_PermohonanPembetulan SET SaizIklanList=@SaizIklanList, CahayaIklanList=@CahayaIklanList, UnitIklanList=@UnitIklanList, LokasiList = @LokasiList,
                        BakaAnjingList=@BakaAnjingList, AnjingJantanList=@AnjingJantanList, AnjingBetinaList=@AnjingBetinaList, AnjingJantanMandulList=@AnjingJantanMandulList, AnjingBetinaMandulList=@AnjingBetinaMandulList, 
                        NamaSyarikat = @NamaSyarikat, NoPendaftaran = @NoPendaftaran, NoAkaun = @NoAkaun, AlamatPremis = @AlamatPremis, JenisPerniagaan = @JenisPerniagaan, PemilikBaru = @PemilikBaru, 
                        AlamatBaru = @AlamatBaru, JenisPerniagaanBaru = @JenisPerniagaanBaru, NamaBaruSyarikat = @NamaBaruSyarikat, 
                        BillboardLokasi = @BillboardLokasi, LokasiPasar1 = @LokasiPasar1, LokasiPasar2 = @LokasiPasar2, LokasiPasar3 = @LokasiPasar3,
                        JenisPasar = @JenisPasar, JenisPerniagaanPasar = @JenisPerniagaanPasar, JumlahPetak = @JumlahPetak, AnjingAlamat = @AnjingAlamat, AnjingJenisPremis = @AnjingJenisPremis, 
                        JenisPenjaja = @JenisPenjaja, StatusTanahPenjaja = @StatusTanahPenjaja, AlamatPenjajaan = @AlamatPenjajaan, JenisPerniagaanPenjaja = @JenisPerniagaanPenjaja, 
                        MasaPenjaja1 = @MasaPenjaja1, MasaPenjaja2 = @MasaPenjaja2, JenisKenderaanPenjaja = @JenisKenderaanPenjaja, NoKenderaanPenjaja = @NoKenderaanPenjaja, 
                        PenganjurEkspo = @PenganjurEkspo, AlamatPenganjurEkspo = @AlamatPenganjurEkspo, PicEkspo = @PicEkspo, NoTelEkspo = @NoTelEkspo,  NamaEkspo = @NamaEkspo, LokasiEkspo = @LokasiEkspo, 
                        TarikhEkspo1 = @TarikhEkspo1, TarikhEkspo2 = @TarikhEkspo2, MasaEkspo1 = @MasaEkspo1, MasaEkspo2 = @MasaEkspo2, TentatifEkspo = @TentatifEkspo, JemputanEkspo = @JemputanEkspo, 
                        PembersihanEkspo = @PembersihanEkspo, TarikhKhemahEkspo1 = @TarikhKhemahEkspo1, TarikhKhemahEkspo2 = @TarikhKhemahEkspo2, KategoriEkspo = @KategoriEkspo, 
                        KontraktorIklan = @KontraktorIklan, NoTelKontraktor = @NoTelKontraktor, UkuranBanting = @UkuranBanting, BilBanting = @BilBanting, TarikhBanting1 = @TarikhBanting1, TarikhBanting2 = @TarikhBanting2, 
                        NoResitBanting = @NoResitBanting, NoSiriStiker=@NoSiriStiker, TarikhBanting3=@TarikhBanting3, LastModDt = GETDATE() 
                        WHERE Permohonan_ID = @Permohonan_ID"

            Dim myCommandSelect As New SqlCommand(SQL, myConnection)
            myCommandSelect.Parameters.AddWithValue("@Permohonan_ID", PermohonanID)
            myCommandSelect.Parameters.AddWithValue("@NamaSyarikat", TB_NamaSyarikat.Text)
            myCommandSelect.Parameters.AddWithValue("@SaizIklanList", HF_SaizIklanList.Value)
            myCommandSelect.Parameters.AddWithValue("@CahayaIklanList", HF_CahayaIklanList.Value)
            myCommandSelect.Parameters.AddWithValue("@UnitIklanList", HF_UnitIklanList.Value)
            myCommandSelect.Parameters.AddWithValue("@LokasiList", HF_LokasiList.Value)
            myCommandSelect.Parameters.AddWithValue("@BakaAnjingList", HF_BakaAnjingList.Value)
            myCommandSelect.Parameters.AddWithValue("@AnjingJantanList", HF_AnjingJantanList.Value)
            myCommandSelect.Parameters.AddWithValue("@AnjingBetinaList", HF_AnjingBetinaList.Value)
            myCommandSelect.Parameters.AddWithValue("@AnjingJantanMandulList", HF_AnjingJantanMandulList.Value)
            myCommandSelect.Parameters.AddWithValue("@AnjingBetinaMandulList", HF_AnjingBetinaMandulList.Value)
            myCommandSelect.Parameters.AddWithValue("@NoPendaftaran", TB_NoPendaftaran.Text)
            myCommandSelect.Parameters.AddWithValue("@NoAkaun", TB_NoAkaun.Text)
            myCommandSelect.Parameters.AddWithValue("@AlamatPremis", TB_AlamatPremis.Text)
            myCommandSelect.Parameters.AddWithValue("@JenisPerniagaan", TB_JenisPerniagaan.Text)
            myCommandSelect.Parameters.AddWithValue("@PemilikBaru", TB_PemilikBaru.Text)
            myCommandSelect.Parameters.AddWithValue("@AlamatBaru", TB_AlamatBaru.Text)
            myCommandSelect.Parameters.AddWithValue("@JenisPerniagaanBaru", TB_JenisPerniagaanBaru.Text)
            myCommandSelect.Parameters.AddWithValue("@NamaBaruSyarikat", TB_NamaBaruSyarikat.Text)
            myCommandSelect.Parameters.AddWithValue("@BillboardLokasi", TB_BillboardLokasi.Text)
            myCommandSelect.Parameters.AddWithValue("@LokasiPasar1", TB_LokasiPasar1.Text)
            myCommandSelect.Parameters.AddWithValue("@LokasiPasar2", TB_LokasiPasar2.Text)
            myCommandSelect.Parameters.AddWithValue("@LokasiPasar3", TB_LokasiPasar3.Text)
            myCommandSelect.Parameters.AddWithValue("@JenisPasar", DDL_JenisPasar.SelectedValue)
            myCommandSelect.Parameters.AddWithValue("@JenisPerniagaanPasar", TB_JenisPerniagaanPasar.Text)
            If Not String.IsNullOrWhiteSpace(TB_JumlahPetak.Text) AndAlso Val(TB_JumlahPetak.Text) > 0 Then
                myCommandSelect.Parameters.AddWithValue("@JumlahPetak", CInt(TB_JumlahPetak.Text))
            Else
                myCommandSelect.Parameters.AddWithValue("@JumlahPetak", DBNull.Value)
            End If
            myCommandSelect.Parameters.AddWithValue("@AnjingAlamat", TB_AnjingAlamat.Text)
            If Not String.IsNullOrEmpty(DDL_AnjingJenisPremis.SelectedValue) AndAlso DDL_AnjingJenisPremis.SelectedValue <> "0" Then
                myCommandSelect.Parameters.AddWithValue("@AnjingJenisPremis", CInt(DDL_AnjingJenisPremis.SelectedValue))
            Else
                myCommandSelect.Parameters.AddWithValue("@AnjingJenisPremis", DBNull.Value)
            End If
            If Not String.IsNullOrEmpty(DDL_JenisPenjaja.SelectedValue) AndAlso DDL_JenisPenjaja.SelectedValue <> "0" Then
                myCommandSelect.Parameters.AddWithValue("@JenisPenjaja", CInt(DDL_JenisPenjaja.SelectedValue))
            Else
                myCommandSelect.Parameters.AddWithValue("@JenisPenjaja", DBNull.Value)
            End If
            If Not String.IsNullOrEmpty(DDL_StatusTanahPenjaja.SelectedValue) AndAlso DDL_StatusTanahPenjaja.SelectedValue <> "0" Then
                myCommandSelect.Parameters.AddWithValue("@StatusTanahPenjaja", CInt(DDL_StatusTanahPenjaja.SelectedValue))
            Else
                myCommandSelect.Parameters.AddWithValue("@StatusTanahPenjaja", DBNull.Value)
            End If
            myCommandSelect.Parameters.AddWithValue("@AlamatPenjajaan", TB_AlamatPenjajaan.Text)
            myCommandSelect.Parameters.AddWithValue("@JenisPerniagaanPenjaja", TB_JenisPerniagaanPenjaja.Text)
            myCommandSelect.Parameters.AddWithValue("@MasaPenjaja1", TB_MasaPenjaja1.Text)
            myCommandSelect.Parameters.AddWithValue("@MasaPenjaja2", TB_MasaPenjaja2.Text)
            If Not String.IsNullOrEmpty(DDL_JenisKenderaanPenjaja.SelectedValue) AndAlso DDL_JenisKenderaanPenjaja.SelectedValue <> "0" Then
                myCommandSelect.Parameters.AddWithValue("@JenisKenderaanPenjaja", CInt(DDL_JenisKenderaanPenjaja.SelectedValue))
            Else
                myCommandSelect.Parameters.AddWithValue("@JenisKenderaanPenjaja", DBNull.Value)
            End If
            myCommandSelect.Parameters.AddWithValue("@NoKenderaanPenjaja", TB_NoKenderaanPenjaja.Text)
            myCommandSelect.Parameters.AddWithValue("@PenganjurEkspo", TB_PenganjurEkspo.Text)
            myCommandSelect.Parameters.AddWithValue("@AlamatPenganjurEkspo", TB_AlamatPenganjurEkspo.Text)
            myCommandSelect.Parameters.AddWithValue("@NamaEkspo", TB_NamaEkspo.Text)
            myCommandSelect.Parameters.AddWithValue("@LokasiEkspo", TB_LokasiEkspo.Text)
            myCommandSelect.Parameters.AddWithValue("@PicEkspo", TB_PicEkspo.Text)
            myCommandSelect.Parameters.AddWithValue("@NoTelEkspo", TB_NoTel.Text)
            If Not String.IsNullOrWhiteSpace(TB_TarikhEkspo1.Text) Then
                myCommandSelect.Parameters.AddWithValue("@TarikhEkspo1", TB_TarikhEkspo1.Text)
            Else
                myCommandSelect.Parameters.AddWithValue("@TarikhEkspo1", DBNull.Value)
            End If
            If Not String.IsNullOrWhiteSpace(TB_TarikhEkspo2.Text) Then
                myCommandSelect.Parameters.AddWithValue("@TarikhEkspo2", TB_TarikhEkspo2.Text)
            Else
                myCommandSelect.Parameters.AddWithValue("@TarikhEkspo2", DBNull.Value)
            End If
            myCommandSelect.Parameters.AddWithValue("@MasaEkspo1", TB_MasaEkspo1.Text)
            myCommandSelect.Parameters.AddWithValue("@MasaEkspo2", TB_MasaEkspo2.Text)
            myCommandSelect.Parameters.AddWithValue("@TentatifEkspo", TB_TentatifEkspo.Text)
            myCommandSelect.Parameters.AddWithValue("@JemputanEkspo", TB_JemputanEkspo.Text)
            myCommandSelect.Parameters.AddWithValue("@PembersihanEkspo", TB_PembersihanEkspo.Text)
            If Not String.IsNullOrWhiteSpace(TB_TarikhKhemahEkspo1.Text) Then
                myCommandSelect.Parameters.AddWithValue("@TarikhKhemahEkspo1", TB_TarikhKhemahEkspo1.Text)
            Else
                myCommandSelect.Parameters.AddWithValue("@TarikhKhemahEkspo1", DBNull.Value)
            End If
            If Not String.IsNullOrWhiteSpace(TB_TarikhKhemahEkspo2.Text) Then
                myCommandSelect.Parameters.AddWithValue("@TarikhKhemahEkspo2", TB_TarikhKhemahEkspo2.Text)
            Else
                myCommandSelect.Parameters.AddWithValue("@TarikhKhemahEkspo2", DBNull.Value)
            End If
            myCommandSelect.Parameters.AddWithValue("@KategoriEkspo", GetKategoriEkspoValue(DDL_KategoriEkspo, TB_KategoriEkspoLain))
            myCommandSelect.Parameters.AddWithValue("@KontraktorIklan", TB_KontraktorIklan.Text)
            myCommandSelect.Parameters.AddWithValue("@NoTelKontraktor", TB_NoTelKontraktor.Text)
            myCommandSelect.Parameters.AddWithValue("@UkuranBanting", TB_UkuranBanting.Text)
            If Not String.IsNullOrWhiteSpace(TB_BilBanting.Text) AndAlso Val(TB_BilBanting.Text) > 0 Then
                myCommandSelect.Parameters.AddWithValue("@BilBanting", CInt(TB_BilBanting.Text))
            Else
                myCommandSelect.Parameters.AddWithValue("@BilBanting", DBNull.Value)
            End If
            If Not String.IsNullOrWhiteSpace(TB_TarikhBanting1.Text) Then
                myCommandSelect.Parameters.AddWithValue("@TarikhBanting1", TB_TarikhBanting1.Text)
            Else
                myCommandSelect.Parameters.AddWithValue("@TarikhBanting1", DBNull.Value)
            End If
            If Not String.IsNullOrWhiteSpace(TB_TarikhBanting2.Text) Then
                myCommandSelect.Parameters.AddWithValue("@TarikhBanting2", TB_TarikhBanting2.Text)
            Else
                myCommandSelect.Parameters.AddWithValue("@TarikhBanting2", DBNull.Value)
            End If
            myCommandSelect.Parameters.AddWithValue("@NoResitBanting", TB_NoResitBanting.Text)
            myCommandSelect.Parameters.AddWithValue("@NoSiriStiker", TB_NoSiriStiker.Text)
            If Not String.IsNullOrWhiteSpace(TB_TarikhBanting3.Text) Then
                myCommandSelect.Parameters.AddWithValue("@TarikhBanting3", TB_TarikhBanting3.Text)
            Else
                myCommandSelect.Parameters.AddWithValue("@TarikhBanting3", DBNull.Value)
            End If

            Try
                Dim sebelum As Dictionary(Of String, String) = AuditAliran.Snapshot("LESEN_PermohonanPembetulan", "Permohonan_ID", PermohonanID)
                Dim recordset As Integer = myCommandSelect.ExecuteNonQuery()
                AuditAliran.LogPerubahan(idWindowTitle.InnerText, PermohonanID, False, sebelum,
                                         AuditAliran.Snapshot("LESEN_PermohonanPembetulan", "Permohonan_ID", PermohonanID), "Maklumat Pemeriksaan")
                ShowAlert("success", "", "Maklumat pemeriksaan telah dikemaskini.")
            Catch ex As Exception
                isSuccess = False
                MessageBox("ERROR", Me)
            End Try

            myConnection.Close()

        End Using

    End Sub

    Private Sub insertPenjajaUlasan(pid As Integer, isSokong As Integer)

        Dim listdesc As List(Of String) = New List(Of String)

        Using myConnection As New SqlConnection(ConfigurationManager.ConnectionStrings("webcon_ConnectionStr").ConnectionString)

            myConnection.Open()

            Dim SQL As String = "SELECT SyaratSebabDesc FROM LESEN_PenjajaSyaratSebab WHERE IsSokong=@IsSokong"

            Dim myCommandSelect As New SqlCommand(SQL, myConnection)
            myCommandSelect.Parameters.AddWithValue("@IsSokong", isSokong)

            Dim myReader As SqlDataReader = myCommandSelect.ExecuteReader

            Try
                While myReader.Read

                    listdesc.Add(myReader.Item("SyaratSebabDesc"))

                End While

            Catch ex As Exception

            End Try

            myReader.Close()
            myConnection.Close()

            myConnection.Open()

            Dim Sql2 = "DELETE FROM LESEN_PenjajaUlasan WHERE PermohonanID= @PermohonanID"

            Dim myCommand1 = New SqlCommand(Sql2, myConnection)
            myCommand1.Parameters.AddWithValue("@PermohonanID", pid)

            Dim result1 = myCommand1.ExecuteNonQuery()

            myCommand1.Dispose()
            myConnection.Close()

            For counter As Integer = 0 To listdesc.Count - 1

                myConnection.Open()

                Dim SQL1 As String = "INSERT INTO LESEN_PenjajaUlasan(PermohonanID, UlasanDesc, LastModID, LastModDt) 
                    VALUES (@PermohonanID, @UlasanDesc, @LastModID, GETDATE())"

                Dim myCommandSelect1 As New SqlCommand(SQL1, myConnection)
                myCommandSelect1.Parameters.AddWithValue("@PermohonanID", pid)
                myCommandSelect1.Parameters.AddWithValue("@LastModID", Session.Item("SessionUsersId"))
                myCommandSelect1.Parameters.AddWithValue("@UlasanDesc", listdesc(counter))

                Try
                    Dim result = myCommandSelect1.ExecuteNonQuery()
                    ShowAlert("success", "", "Laporan pemeriksaan berjaya dijana.")

                Catch ex As Exception
                    ShowAlert("error", "", "Gagal menjana laporan pemeriksaan.")

                End Try

                myConnection.Close()

            Next

        End Using

    End Sub

    Protected Sub BT_GenerateUlasan_Command(sender As Object, e As CommandEventArgs)

        If DDL_UlasanIK.SelectedValue = "0" Then
            Exit Sub
        End If

        Dim jidList() As String = CStr(GridView1.SelectedDataKey.Values("JenisLesenIdList")).Split(","c)
        'Dim jid As String = CStr(GridView1.SelectedDataKey.Values("JenisLesenIdList"))
        Dim pid As Integer = GridView1.SelectedDataKey.Values(0)
        Dim namatemplatList() As String = CStr(DDL_UlasanIK.SelectedValue).Split(","c)
        Dim isSokong As String = namatemplatList(0)
        Dim namatemplat As String = namatemplatList(1)

        'ShowAlert("success", "", "JID:" & jidList(0) & "/IsSokong:" & isSokong & "/NamaTemplat:" & namatemplat & "/PID:" & pid)

        Using myConnection As New SqlConnection(ConfigurationManager.ConnectionStrings("webcon_ConnectionStr").ConnectionString)

            myConnection.Open()

            Dim SQL As String = "DELETE FROM LESEN_UlasanFail WHERE UlasanFail_PermohonanID=@Permohonan_ID; 
                    INSERT INTO LESEN_UlasanFail (UlasanFail_PermohonanID, UlasanFail_Remarks, 
                    UlasanFail_PermohonanAgensiID, UlasanFail_UserID, CreatorID, CreatedDt, LastModDt)
                    SELECT @Permohonan_ID AS UlasanFail_PermohonanID, Ulasan AS UlasanFail_Remarks, 
                    CASE WHEN @AgensiId = 0 THEN NULL ELSE @AgensiId END AS UlasanFail_PermohonanAgensiID, 
                    @SessionUsersId AS UlasanFail_UserID, 'AUTO' AS CreatorID, GETDATE() AS CreatedDt, GETDATE() AS LastModDt 
                    FROM LESEN_UlasanIKTemplate
                    WHERE JenisLesen_ID=@JenisLesen_ID AND IsSokong=@IsSokong AND NamaTemplat=@NamaTemplat;"

            Dim myCommandSelect As New SqlCommand(SQL, myConnection)
            myCommandSelect.Parameters.AddWithValue("@JenisLesen_ID", jidList(0))
            myCommandSelect.Parameters.AddWithValue("@IsSokong", isSokong)
            myCommandSelect.Parameters.AddWithValue("@NamaTemplat", namatemplat)
            myCommandSelect.Parameters.AddWithValue("@Permohonan_ID", pid)
            myCommandSelect.Parameters.AddWithValue("@AgensiId", CInt(Session.Item("sessionEstateID")))
            myCommandSelect.Parameters.AddWithValue("@SessionUsersId", Session.Item("SessionUsersId"))

            Try
                myCommandSelect.ExecuteNonQuery()
                ShowAlert("success", "", "Ulasan berjaya dijana.")
                gvTabUlasan.DataBind()
            Catch ex As Exception
                ShowAlert("success", "", "Ulasan tidak berjaya dijana.")
                'MessageBox(ex.Message, Me)
            End Try

            myConnection.Close()

        End Using

    End Sub

    Private Sub gvTabBayaran_Load(sender As Object, e As EventArgs) Handles gvTabBayaran.Load

        'Try
        '    Dim ApprStatusID As Integer = CInt(GridView1.SelectedDataKey.Values(2))

        '    MsgBox(ApprStatusID)
        '    '2  mohon ulasan
        '    '3  Penilaian Jabatan/Agensi
        '    '4	Peraku Jabatan/Agensi
        '    '5	Penilaian Jabatan Lesen
        '    '8	Peraku Jabatan Lesen

        '    If ApprStatusID = 5 Or ApprStatusID = 8 Then
        '        gvTabBayaran.Columns(5).Visible = "false"
        '        gvTabBayaran.Columns(6).Visible = "false"
        '    End If
        'Catch ex As Exception

        'End Try

    End Sub

    Protected Sub lbLihatSurat_Click(sender As Object, e As EventArgs)

        Dim pid As Integer = CInt(GridView1.SelectedDataKey.Values(0))

        If GetIsSuratFail(pid) Then
            ViewSuratPemeriksaanFail(pid)
        Else
            ViewSuratPemeriksaanAuto(pid, True)
        End If

    End Sub

    Protected Sub DeleteSuratFail()

        Dim pid As Integer = CInt(GridView1.SelectedDataKey.Values(0))

        Using myConnection As New SqlConnection(ConfigurationManager.ConnectionStrings("webcon_ConnectionStr").ConnectionString)

            myConnection.Open()

            Dim SQL As String = "DELETE FROM LESEN_PermohonanFail WHERE PermohonanFail_JenisLampiran = 'SP' AND PermohonanFail_PermohonanID = @Permohonan_ID"

            Dim myCommandSelect As New SqlCommand(SQL, myConnection)
            myCommandSelect.Parameters.AddWithValue("@Permohonan_ID", pid)

            Try
                Dim result = myCommandSelect.ExecuteNonQuery()

                If result > 0 Then

                    ' No uploaded file any more, so Lihat Laporan should use the generated report
                    SaveIsSuratFail(pid, False)

                    FU_Lampiran1.Visible = True

                    BT_Cancel1.Visible = False
                    HL_Lampiran1.Visible = False
                    BT_Update1.Visible = False
                    BT_Delete1.Visible = False

                    ShowAlert("success", "", "Fail surat telah dipadam.")

                End If

            Catch ex As Exception
                MessageBox("Error", Me)
            End Try

            myConnection.Close()

        End Using

    End Sub

    Protected Sub BT_Update1_Click(sender As Object, e As EventArgs)

        FU_Lampiran1.Visible = True
        BT_Cancel1.Visible = True
        HL_Lampiran1.Visible = False
        BT_Update1.Visible = False
        BT_Delete1.Visible = False

    End Sub

    Protected Sub BT_Cancel1_Click(sender As Object, e As EventArgs)

        FU_Lampiran1.Visible = False
        BT_Cancel1.Visible = False
        HL_Lampiran1.Visible = True
        BT_Update1.Visible = True
        BT_Delete1.Visible = True

    End Sub

    Protected Sub BT_Delete1_Click(sender As Object, e As EventArgs)
        DeleteSuratFail()
    End Sub

    Protected Sub CB_SuratFail_CheckedChanged(sender As Object, e As EventArgs)

        Dim isFail As Boolean = CB_SuratFail.Checked

        divtemplatsurat.Visible = Not isFail
        BT_Generate.Visible = Not isFail
        pnlSuratFail.Visible = isFail
        pnlSuratAuto.Visible = Not isFail
        pnlSuratContentAuto.Visible = Not isFail

        ' Simpan diperlukan dalam kedua-dua mod: simpan fail muat naik atau maklumat surat janaan sistem
        btnSaveLetter.Visible = True

        ' Muat semula kawalan fail (pautan / Ubah / Padam atau kotak muat naik) mengikut fail sedia ada
        If isFail Then
            GetSuratFail(CInt(GridView1.SelectedDataKey.Values(0)))
        End If

    End Sub

    Private Sub rptWeek_ItemDataBound(sender As Object, e As RepeaterItemEventArgs) Handles rptWeek.ItemDataBound
        Try

            If e.Item.ItemType = ListItemType.AlternatingItem OrElse e.Item.ItemType = ListItemType.Item Then
                Dim hdn24jam As HiddenField = TryCast(e.Item.FindControl("hdn24jam"), HiddenField)

                If Session.Item("sessionIsPeraku") = "True" OrElse
                    (hdn24jam.Value = "True" AndAlso e.Item.ItemIndex = 0 AndAlso Is24JamLulusSementara(CInt(GridView1.SelectedDataKey.Values(0)))) Then
                    btnApprove.Text = "Lulus"
                    btnReject.Text = "Tolak"
                End If

            End If

        Catch ex As Exception

        End Try
    End Sub

    ' 24 jam di peringkat Pengesah, belum pernah lulus sementara dan masih ada agensi belum selesai
    Private Function Is24JamLulusSementara(Permohonan_ID As Integer) As Boolean
        Dim SQL As String = "SELECT COUNT(*) FROM LESEN_Permohonan p
            WHERE p.Permohonan_ID = @Permohonan_ID AND p.Is24Jam = 1 AND p.StatusID = 5 AND p.Lulus24JamDt IS NULL
            AND EXISTS (SELECT 1 FROM LESEN_ApprovalList a WHERE a.Permohonan_ID = p.Permohonan_ID AND a.ApprLevel = 2 AND a.IsComplete <> 1)"

        Using myConnection As New SqlConnection(ConfigurationManager.ConnectionStrings("webcon_ConnectionStr").ConnectionString)
            Dim myCommand As New SqlCommand(SQL, myConnection)
            myCommand.Parameters.AddWithValue("@Permohonan_ID", Permohonan_ID)
            myConnection.Open()
            Return CInt(myCommand.ExecuteScalar()) > 0
        End Using
    End Function

    Protected Sub rblNotaKelulusanKJ_SelectedIndexChanged(sender As Object, e As EventArgs)
        Dim rblNotaKelulusanKJ As RadioButtonList = DirectCast(fvNotaKelulusan.FindControl("rblNotaKelulusanKJ"), RadioButtonList)
        Dim divNotaKelulusanPeraku As HtmlGenericControl = DirectCast(fvNotaKelulusan.FindControl("divNotaKelulusanPeraku"), HtmlGenericControl)

        If rblNotaKelulusanKJ.SelectedValue = 1 Or rblNotaKelulusanKJ.SelectedValue = 2 Then
            btnApprove.Visible = True
            btnReject.Visible = False
        ElseIf rblNotaKelulusanKJ.SelectedValue = 4 Then
            btnApprove.Visible = False
            btnReject.Visible = True
        Else
            btnApprove.Visible = True
            btnReject.Visible = True
        End If

        If rblNotaKelulusanKJ.SelectedValue = 6 Or rblNotaKelulusanKJ.SelectedValue = 2 Then
            divNotaKelulusanPeraku.Visible = True
        Else
            divNotaKelulusanPeraku.Visible = False
        End If

    End Sub

    Protected Sub BT_ViewMU_Command(sender As Object, e As CommandEventArgs)
        Dim pid As Integer = GridView1.SelectedDataKey.Values(0)
        Dim JenisLesenID As Integer = GridView1.SelectedDataKey.Values(4)
        Dim AgensiID As String = "3"

        Dim res As Boolean = UpdateTotalViews(pid, AgensiID)

        If res = False Then
            MessageBox("ERROR_UpdateTotalViews", Me)
        End If

        ViewSuratMohon(pid, AgensiID, JenisLesenID)

    End Sub

    Private Sub updateIklanList(ByVal saizVal As String, ByVal cahayaVal As String, ByVal unitVal As String)

        If HF_SaizIklanList.Value.ToString.Length = 0 Then
            HF_SaizIklanList.Value = saizVal
        Else
            HF_SaizIklanList.Value += "," + saizVal
        End If

        If HF_CahayaIklanList.Value.ToString.Length = 0 Then
            HF_CahayaIklanList.Value = cahayaVal
        Else
            HF_CahayaIklanList.Value += "," + cahayaVal
        End If

        If HF_UnitIklanList.Value.ToString.Length = 0 Then
            HF_UnitIklanList.Value = unitVal
        Else
            HF_UnitIklanList.Value += "," + unitVal
        End If

    End Sub

    Private Sub updateAnjingList(ByVal bakaVal As String, ByVal jantanVal As String, ByVal betinaVal As String, ByVal jMandulVal As String, ByVal bMandulVal As String)

        If HF_BakaAnjingList.Value.ToString.Length = 0 Then
            HF_BakaAnjingList.Value = bakaVal
        Else
            HF_BakaAnjingList.Value += "," + bakaVal
        End If

        If HF_AnjingJantanList.Value.ToString.Length = 0 Then
            HF_AnjingJantanList.Value = jantanVal
        Else
            HF_AnjingJantanList.Value += "," + jantanVal
        End If

        If HF_AnjingBetinaList.Value.ToString.Length = 0 Then
            HF_AnjingBetinaList.Value = betinaVal
        Else
            HF_AnjingBetinaList.Value += "," + betinaVal
        End If

        If HF_AnjingJantanMandulList.Value.ToString.Length = 0 Then
            HF_AnjingJantanMandulList.Value = jMandulVal
        Else
            HF_AnjingJantanMandulList.Value += "," + jMandulVal
        End If

        If HF_AnjingBetinaMandulList.Value.ToString.Length = 0 Then
            HF_AnjingBetinaMandulList.Value = bMandulVal
        Else
            HF_AnjingBetinaMandulList.Value += "," + bMandulVal
        End If

    End Sub

    Private Sub updateLokasiList(ByVal lokasiVal As String)

        If HF_LokasiList.Value.ToString.Length = 0 Then
            HF_LokasiList.Value = lokasiVal
        Else
            HF_LokasiList.Value += "||" + lokasiVal
        End If

    End Sub


    Protected Sub btnAddIklan_Click(sender As Object, e As EventArgs)

        If Not String.IsNullOrWhiteSpace(TB_SaizIklan1.Text) And DDL_Iklan1.SelectedValue <> "" And Not String.IsNullOrWhiteSpace(TB_UnitIklan1.Text) Then
            Dim dt As DataTable

            If ViewState("IklanTable_ins") IsNot Nothing Then
                dt = DirectCast(ViewState("IklanTable_ins"), DataTable)
            Else
                dt = New DataTable()
                dt.Columns.Add("SaizIklan", GetType(String))
                dt.Columns.Add("Bercahaya", GetType(String))
                dt.Columns.Add("Unit", GetType(String))
            End If

            Dim newRow As DataRow = dt.NewRow()
            newRow("SaizIklan") = TB_SaizIklan1.Text
            newRow("Bercahaya") = DDL_Iklan1.SelectedValue.ToString
            newRow("Unit") = TB_UnitIklan1.Text 'If(IsNumeric(txtRank.Text), Convert.ToInt32(txtRank.Text), 0)
            dt.Rows.Add(newRow)

            ViewState("IklanTable_ins") = dt
            gvIklanList.DataSource = dt
            gvIklanList.DataBind()

            updateIklanList(newRow("SaizIklan"), newRow("Bercahaya"), newRow("Unit"))

            'Clear textboxes for next entry
            TB_SaizIklan1.Text = ""
            TB_UnitIklan1.Text = ""
            DDL_Iklan1.SelectedIndex = 0

        End If
    End Sub

    Protected Sub gvIklanList_RowDeleting(sender As Object, e As GridViewDeleteEventArgs)

        If ViewState("IklanTable_ins") IsNot Nothing Then
            Dim dt As DataTable = DirectCast(ViewState("IklanTable_ins"), DataTable)

            dt.Rows.RemoveAt(e.RowIndex)

            ViewState("IklanTable_ins") = dt

            gvIklanList.DataSource = dt
            gvIklanList.DataBind()

            HF_SaizIklanList.Value = ""
            HF_CahayaIklanList.Value = ""
            HF_UnitIklanList.Value = ""

            For Each row As DataRow In dt.Rows
                updateIklanList(row("SaizIklan"), row("Bercahaya"), row("Unit"))
            Next

        End If

    End Sub

    Protected Sub btnAddAnjing_Click(sender As Object, e As EventArgs)

        If Not String.IsNullOrWhiteSpace(TB_Jantan1.Text) And Not String.IsNullOrWhiteSpace(TB_Betina1.Text) And
            Not String.IsNullOrWhiteSpace(TB_JantanMandul1.Text) And Not String.IsNullOrWhiteSpace(TB_BetinaMandul1.Text) And
            Not String.IsNullOrWhiteSpace(DDL_BakaAnjing1.SelectedValue) Then
            Dim dt As DataTable

            If ViewState("AnjingTable_ins") IsNot Nothing Then
                dt = DirectCast(ViewState("AnjingTable_ins"), DataTable)
            Else
                dt = New DataTable()
                dt.Columns.Add("Baka", GetType(String))
                dt.Columns.Add("Jantan", GetType(String))
                dt.Columns.Add("Betina", GetType(String))
                dt.Columns.Add("JantanMandul", GetType(String))
                dt.Columns.Add("BetinaMandul", GetType(String))
            End If

            Dim newRow As DataRow = dt.NewRow()
            Dim bakaText As String = DDL_BakaAnjing1.SelectedItem.Text.Trim()
            If bakaText.ToUpper() = "LAIN-LAIN" AndAlso TB_BakaLain1 IsNot Nothing AndAlso Not String.IsNullOrWhiteSpace(TB_BakaLain1.Text) Then
                Dim customBaka As String = System.Text.RegularExpressions.Regex.Replace(TB_BakaLain1.Text.Trim(), "[^a-zA-Z\s]", "")
                bakaText = System.Text.RegularExpressions.Regex.Replace(customBaka, "\s+", " ").Trim().ToUpper()
            End If
            newRow("Baka") = bakaText
            newRow("Jantan") = TB_Jantan1.Text
            newRow("Betina") = TB_Betina1.Text
            newRow("JantanMandul") = TB_JantanMandul1.Text
            newRow("BetinaMandul") = TB_BetinaMandul1.Text
            dt.Rows.Add(newRow)

            ViewState("AnjingTable_ins") = dt
            gvAnjingList.DataSource = dt
            gvAnjingList.DataBind()

            updateAnjingList(newRow("Baka"), newRow("Jantan"), newRow("Betina"), newRow("JantanMandul"), newRow("BetinaMandul"))

            'Clear textboxes for next entry
            TB_Jantan1.Text = ""
            TB_Betina1.Text = ""
            TB_JantanMandul1.Text = ""
            TB_BetinaMandul1.Text = ""
            If TB_BakaLain1 IsNot Nothing Then
                TB_BakaLain1.Text = ""
            End If
            DDL_BakaAnjing1.SelectedIndex = 0

        End If
    End Sub

    Protected Sub gvAnjingList_RowDeleting(sender As Object, e As GridViewDeleteEventArgs)

        If ViewState("AnjingTable_ins") IsNot Nothing Then
            Dim dt As DataTable = DirectCast(ViewState("AnjingTable_ins"), DataTable)

            dt.Rows.RemoveAt(e.RowIndex)

            ViewState("AnjingTable_ins") = dt

            gvAnjingList.DataSource = dt
            gvAnjingList.DataBind()

            HF_BakaAnjingList.Value = ""
            HF_AnjingJantanList.Value = ""
            HF_AnjingBetinaList.Value = ""
            HF_AnjingJantanMandulList.Value = ""
            HF_AnjingBetinaMandulList.Value = ""

            For Each row As DataRow In dt.Rows
                updateAnjingList(row("Baka"), row("Jantan"), row("Betina"), row("JantanMandul"), row("BetinaMandul"))
            Next

        End If

    End Sub

    Protected Sub btnAddLokasi_Click(sender As Object, e As EventArgs)

        If Not String.IsNullOrWhiteSpace(TB_LokasiBanting.Text) Then
            Dim dt As DataTable

            If ViewState("LokasiTable_ins") IsNot Nothing Then
                dt = DirectCast(ViewState("LokasiTable_ins"), DataTable)
            Else
                dt = New DataTable()
                dt.Columns.Add("No", GetType(String))
                dt.Columns.Add("Lokasi", GetType(String))
            End If

            Dim newRow As DataRow = dt.NewRow()
            newRow("No") = (dt.Rows.Count + 1).ToString
            newRow("Lokasi") = TB_LokasiBanting.Text
            dt.Rows.Add(newRow)

            ViewState("LokasiTable_ins") = dt
            gvLokasiList.DataSource = dt
            gvLokasiList.DataBind()

            updateLokasiList(newRow("Lokasi"))

            'Clear textboxes for next entry
            TB_LokasiBanting.Text = ""

        End If
    End Sub

    Protected Sub gvLokasiList_RowDeleting(sender As Object, e As GridViewDeleteEventArgs)

        If ViewState("LokasiTable_ins") IsNot Nothing Then
            Dim dt As DataTable = DirectCast(ViewState("LokasiTable_ins"), DataTable)

            dt.Rows.RemoveAt(e.RowIndex)

            ViewState("LokasiTable_ins") = dt

            gvLokasiList.DataSource = dt
            gvLokasiList.DataBind()

            HF_LokasiList.Value = ""

            For Each row As DataRow In dt.Rows
                updateLokasiList(row("Lokasi"))
            Next

        End If

    End Sub

    Private Sub PanelAccessPembetulan(lesenid As Integer, clrflag As Boolean)

        If clrflag = True Then

            pnlbillboard.Visible = False
            pnlesen1.Visible = False
            pnlesen1a.Visible = False
            pnlesen1b.Visible = False
            pnlesen1c.Visible = False
            pnlesen1d.Visible = False
            pnlesen1e.Visible = False
            pnlesen2.Visible = False
            pnlesen3.Visible = False
            pnlesen4.Visible = False
            pnlesen5.Visible = False
            If pnlKategoriEkspoLain IsNot Nothing Then pnlKategoriEkspoLain.Style("display") = "none"
            pnlesen6.Visible = False

            Exit Sub

        End If

        Select Case lesenid
            Case 3                      'Lesen Anjing /
                pnlesen3.Visible = True
            Case 2, 25                      'Pasar Lambak, Tambah Petak /
                pnlesen2.Visible = True
            Case 4                      'Pasar Penjaja /
                pnlesen4.Visible = True
            Case 1, 30                      'Lesen Perniagaan, Permit sementara perniagaan /
                pnlesen1.Visible = True
                pnlesen1a.Visible = True
            Case 6, 7, 28                     'Tukar Alamat Perniagaan, Tambah Premis, Pengurangan Premis /
                pnlesen1.Visible = True
                pnlesen1a.Visible = True
                pnlesen1c.Visible = True

                If lesenid = 28 Then
                    Lbl_AlamatBaru.Text = "Alamat Pengurangan Premis"
                ElseIf lesenid = 7 Then
                    Lbl_AlamatBaru.Text = "Alamat Premis Tambahan"
                Else
                    Lbl_AlamatBaru.Text = "Alamat Baru"
                End If
            Case 13, 17, 18                      'Permit Kaki Lima, Lot Tepi Kedai, Lebuh Awam /
                pnlesen1.Visible = True
            Case 14                         'Pembatalan Lesen & Wang Amanah
                pnlesen1.Visible = True
                'pnlbatal.Visible = True
            Case 11, 23, 26                     'Tukar Nama Syarikat /
                pnlesen1.Visible = True
                pnlesen1a.Visible = True
                pnlesen1c.Visible = True
                pnlesen1e.Visible = True
            Case 9, 24                          'Tukar Pemilik Perniagaan /
                pnlesen1.Visible = True
                pnlesen1a.Visible = True
                pnlesen1c.Visible = True
                pnlesen1b.Visible = True
            Case 10, 12, 16                     'Tambah, Tukar, Pengurangan Visual Iklan /
                pnlesen1.Visible = True
                pnlesen1a.Visible = True
            Case 5                          ' billboard /
                pnlesen1.Visible = True
                pnlesen1a.Visible = True
                pnlbillboard.Visible = True
            Case 8, 29                     'Tambah, Pengurangan Jenis Perniagaan /
                pnlesen1.Visible = True
                pnlesen1c.Visible = True
                pnlesen1d.Visible = True

                Lbl_AlamatBaru.Text = "Alamat Baru"

                If lesenid = 8 Then
                    pnlesen1a.Visible = True
                    Lbl_JenisPerniagaanBaru.Text = "Jenis Perniagaan Tambahan"
                Else
                    Lbl_JenisPerniagaanBaru.Text = "Pengurangan Jenis Perniagaan"
                End If
            Case 15                     'Expo /
                pnlesen5.Visible = True
            Case 19                             'Nama + Alamat + Visual Iklan /
                pnlesen1.Visible = True
                pnlesen1a.Visible = True
                pnlesen1c.Visible = True
                pnlesen1e.Visible = True
            Case 20                             'Pemilik + Alamat + Visual Iklan /
                pnlesen1.Visible = True
                pnlesen1a.Visible = True
                pnlesen1b.Visible = True
                pnlesen1c.Visible = True
            Case 27                             'Banting
                pnlesen1.Visible = True
                pnlesen6.Visible = True

        End Select

    End Sub

    Protected Sub btnKembaliIK_Click(sender As Object, e As EventArgs)
        Dim Permohonan_ID As Integer = CInt(GridView1.SelectedDataKey.Values(0))
        LoadKembaliIKList(Permohonan_ID)
        OpenModalKembaliIK()
    End Sub

    Protected Sub btnTeruskanKembaliIK_Click(sender As Object, e As EventArgs)

        Dim Permohonan_ID As Integer = CInt(GridView1.SelectedDataKey.Values(0))
        Dim Catatan As String = txtCatatanKembaliIK.Text.Trim()

        Using myConnection As New SqlConnection(ConfigurationManager.ConnectionStrings("webcon_ConnectionStr").ConnectionString)

            Dim SQL As String = "
            INSERT INTO LESEN_KembaliIK (Permohonan_ID, Catatan, CreatedBy, CreatedDt)
            VALUES (@Permohonan_ID, @Catatan, @CreatedBy, GETDATE());

            UPDATE a SET a.IsComplete = 0
            FROM LESEN_ApprovalList a
            INNER JOIN LESEN_Permohonan b ON a.Permohonan_ID = b.Permohonan_ID
            INNER JOIN ApprovalStatus c ON a.ApprStatusID = c.ApprStatusID
            WHERE a.Permohonan_ID = @Permohonan_ID
            AND a.ApprStatusID = 3
        "

            Dim myCommand As New SqlCommand(SQL, myConnection)
            myCommand.Parameters.AddWithValue("@Permohonan_ID", Permohonan_ID)
            myCommand.Parameters.AddWithValue("@Catatan", Catatan)
            myCommand.Parameters.AddWithValue("@CreatedBy", Session.Item("SessionUserName"))

            Dim agensiId As Integer = If(IsDBNull(GridView1.SelectedDataKey.Values(1)), 0, CInt(GridView1.SelectedDataKey.Values(1)))
            Dim statusLama As String = AuditAliran.Status(Permohonan_ID, agensiId, False)

            myConnection.Open()
            myCommand.ExecuteNonQuery()
            myConnection.Close()

            AuditAliran.Log(idWindowTitle.InnerText, AuditAliran.KEMBALI_IK, Permohonan_ID, agensiId, False, statusLama, AuditAliran.Nota("Catatan", Catatan))

        End Using

        txtCatatanKembaliIK.Text = ""
        ShowAlert("success", "", "Rekod berjaya dikembalikan ke IK")
        GridView1.DataBind()
        backToList()

    End Sub

    Private Sub LoadKembaliIKList(Permohonan_ID As Integer)

        Using myConnection As New SqlConnection(ConfigurationManager.ConnectionStrings("webcon_ConnectionStr").ConnectionString)

            Dim SQL As String = "SELECT Catatan, CreatedBy, CreatedDt 
                              FROM LESEN_KembaliIK 
                              WHERE Permohonan_ID = @Permohonan_ID 
                              ORDER BY CreatedDt DESC"

            Dim myCommand As New SqlCommand(SQL, myConnection)
            myCommand.Parameters.AddWithValue("@Permohonan_ID", Permohonan_ID)

            Dim da As New SqlDataAdapter(myCommand)
            Dim dt As New DataTable()
            da.Fill(dt)

            rptKembaliIK.DataSource = dt
            rptKembaliIK.DataBind()

            lblNoRecordKembaliIK.Visible = (dt.Rows.Count = 0)

        End Using

    End Sub

    Private Sub OpenModalKembaliIK()
        ScriptManager.RegisterStartupScript(Me, Me.GetType(), "openModal",
      "document.getElementById('modalKembaliIK').classList.add('show');", True)
    End Sub

    Protected Sub GridView3_DataBound(sender As Object, e As EventArgs)
        Try
            Dim ApprStatusID As Integer = CInt(GridView1.SelectedDataKey.Values(2))

            If ApprStatusID = 3 Then
                pnlInfoNoticeKembaliIK.Visible = (GridView3.Rows.Count > 0)
            Else
                pnlInfoNoticeKembaliIK.Visible = False
            End If
        Catch ex As Exception
            pnlInfoNoticeKembaliIK.Visible = False
        End Try


    End Sub

    ' --- Kategori Ekspo Helpers ---
    Private Sub PopulateKategoriEkspo(kategoriValue As String, ddl As DropDownList, tbLain As TextBox, pnlLain As HtmlGenericControl)
        If ddl Is Nothing Then Exit Sub

        ddl.DataBind()

        If String.IsNullOrWhiteSpace(kategoriValue) Then
            ddl.SelectedIndex = 0
            If tbLain IsNot Nothing Then tbLain.Text = ""
            If pnlLain IsNot Nothing Then pnlLain.Style("display") = "none"
            Exit Sub
        End If

        Dim matchedItem As ListItem = Nothing
        Dim lainItem As ListItem = Nothing

        For Each item As ListItem In ddl.Items
            If String.Equals(item.Text.Trim(), kategoriValue.Trim(), StringComparison.OrdinalIgnoreCase) Then
                matchedItem = item
                Exit For
            End If
            If item.Text.Trim().ToUpper() = "LAIN-LAIN" Then
                lainItem = item
            End If
        Next

        If matchedItem IsNot Nothing Then
            ddl.ClearSelection()
            matchedItem.Selected = True
            If tbLain IsNot Nothing Then tbLain.Text = ""
            If pnlLain IsNot Nothing Then pnlLain.Style("display") = "none"
        ElseIf lainItem IsNot Nothing Then
            ddl.ClearSelection()
            lainItem.Selected = True
            If tbLain IsNot Nothing Then tbLain.Text = kategoriValue.Trim()
            If pnlLain IsNot Nothing Then pnlLain.Style("display") = "block"
        Else
            ddl.SelectedIndex = 0
            If tbLain IsNot Nothing Then tbLain.Text = kategoriValue.Trim()
            If pnlLain IsNot Nothing Then pnlLain.Style("display") = "block"
        End If
    End Sub

    Private Function GetKategoriEkspoValue(ddl As DropDownList, tbLain As TextBox) As Object
        If ddl Is Nothing OrElse ddl.SelectedItem Is Nothing Then
            Return DBNull.Value
        End If

        If String.IsNullOrWhiteSpace(ddl.SelectedValue) Then
            Return DBNull.Value
        End If

        Dim selText As String = ddl.SelectedItem.Text.Trim()
        If selText.ToUpper() = "LAIN-LAIN" Then
            If tbLain IsNot Nothing AndAlso Not String.IsNullOrWhiteSpace(tbLain.Text) Then
                Return tbLain.Text.Trim()
            Else
                Return selText
            End If
        ElseIf selText <> "-- Sila Pilih --" Then
            Return selText
        End If

        Return DBNull.Value
    End Function

End Class
