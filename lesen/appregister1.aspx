<%@ Page MaintainScrollPositionOnPostback="true" Title="" Language="VB" MasterPageFile="~/MasterMenu.master" AutoEventWireup="false" CodeFile="appregister1.aspx.vb" Inherits="appregister1" %>

<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="asp" %>

<asp:Content ID="HeaderContent" ContentPlaceHolderID="HeadContent" runat="Server">
        <style>
        .ajax__scroll_none {
            overflow: visible !important;
        }

        /* Tooltip Styling */
        .wrapperTooltip {
            cursor: help;
            position: relative;
            text-align: center;
            width: 100%;
            -webkit-transform: translateZ(0);
            -webkit-font-smoothing: antialiased;
            z-index: 9999999 !important;
        }

        .wrapperTooltip .tooltip {
            background: #1496bb;
            bottom: 100%;
            color: #fff;
            display: block;
            left: -20px;
            margin-bottom: 15px;
            opacity: 0;
            padding: 20px;
            pointer-events: none;
            position: absolute;
            width: 100%;
            box-shadow: 2px 2px 6px rgba(0, 0, 0, 0.28);
            z-index: 9999999 !important;
            transition: opacity 0.25s ease-out;
        }

        .wrapperTooltip .tooltip:before {
            bottom: -20px;
            content: " ";
            display: block;
            left: 0;
            position: absolute;
            width: 100%;
            z-index: 9999999 !important;
        }

        .wrapperTooltip .tooltip:after {
            border-left: solid transparent 10px;
            border-right: solid transparent 10px;
            border-top: solid #1496bb 10px;
            bottom: -10px;
            content: " ";
            height: 0;
            left: 50%;
            margin-left: -13px;
            position: absolute;
            width: 0;
            z-index: 9999999 !important;
        }

        .wrapperTooltip:hover .tooltip {
            opacity: 1;
            pointer-events: auto;
            z-index: 9999999 !important;
        }

        .Disabled {
            pointer-events: none;
            cursor: not-allowed;
            opacity: 0.65;
            box-shadow: none;
        }

        /* AjaxControlToolkit TabContainer Custom Styling */
        .ajax__tab_xp .ajax__tab_header,
        .ajax__tab_xp .ajax__tab_header .ajax__tab_outer,
        .ajax__tab_xp .ajax__tab_header .ajax__tab_inner,
        .ajax__tab_xp .ajax__tab_header .ajax__tab_tab,
        .ajax__tab_xp .ajax__tab_header_verticalleft,
        .ajax__tab_xp .ajax__tab_header_verticalright,
        .ajax__tab_xp .ajax__tab_header_bottom {
            background-image: none !important;
        }

        .ajax__tab_xp .ajax__tab_header {
            font-size: 11pt !important;
            height: 40px !important;
            color: #000 !important;
        }

        .ajax__tab_xp .ajax__tab_header .ajax__tab_inner {
            background-color: #E9ECEF !important;
            width: 150px !important;
            text-align: center !important;
            vertical-align: middle !important;
            border-top-right-radius: 10px !important;
            border-top-left-radius: 10px !important;
        }

        .ajax__tab_xp .ajax__tab_header .ajax__tab_inner a {
            color: #413a3a !important;
        }

        .ajax__tab_xp .ajax__tab_header .ajax__tab_active .ajax__tab_inner {
            background-color: #ffc107 !important;
            width: 150px !important;
            text-align: center !important;
            vertical-align: middle !important;
            border-top-right-radius: 10px !important;
            border-top-left-radius: 10px !important;
        }

        .ajax__tab_xp .ajax__tab_header .ajax__tab_active .ajax__tab_inner a {
            color: #fff !important;
            font-weight: 600 !important;
        }

        .styleDisplayNone {
            display: none;
        }

        .table-bordered {
            text-align: center;
        }

        /* Status Pills */
        .status-pill {
            display: inline-flex;
            align-items: flex-start;
            min-width: 190px;
            padding: 10px 12px;
            border-radius: 8px;
            font-weight: 600;
            font-size: 13px;
            text-align: left;
        }

        .status-pill-icon {
            margin: 2px 10px 0 0;
            font-size: 15px;
            line-height: 1;
        }

        .status-pill-content {
            display: block;
        }

        .status-pill-label {
            display: block;
            line-height: 1.25;
        }

        .status-pill-description {
            display: block;
            margin-top: 3px;
            color: #6c757d;
            font-size: 11px;
            font-weight: 400;
            line-height: 1.25;
        }

        .status-pill-sent {
            background-color: #e7f8ee;
            color: #1e9e57;
        }

        .status-pill-pending {
            background-color: #fdf3dd;
            color: #d99b1f;
        }

        .status-pill-notrequired {
            background-color: #f0f1f4;
            color: #6f7786;
        }

        /* QR Code Card */
        .qr-box {
            width: 225px;
            height: 90px;
            border: 1px solid #d5d5d5;
            background-color: #fff;
            display: flex;
            align-items: center;
            padding: 10px;
            text-decoration: none !important;
            color: inherit !important;
            border-radius: 2px;
        }

        .qr-box:hover {
            background-color: #f8f8f8;
        }

        .qr-icon {
            width: 75px;
            display: flex;
            align-items: center;
            justify-content: center;
        }

        .qr-icon i {
            font-size: 65px;
            line-height: 1;
        }

        .qr-text {
            padding-left: 8px;
        }

        .qr-title {
            font-weight: 600;
            font-size: 13px;
            margin-bottom: 5px;
        }

        .qr-description {
            font-size: 11px;
            line-height: 1.4;
            color: #555;
        }

        /* Banting Location List */
        .banting-lokasi-list {
            width: 100% !important;
            border: none !important;
            box-shadow: none !important;
        }
        .banting-lokasi-list > tbody > tr > td {
            border: none !important;
            padding: 0 !important;
            background: transparent !important;
            box-shadow: none !important;
        }
        .banting-lokasi-list .card {
            box-shadow: none !important;
        }

        /* Status Proses Timeline */
        .status-proses-card {
            background: #fff;
            border: 1px solid #e9ecef;
            border-radius: 10px;
            padding: 20px;
            margin-bottom: 20px;
        }

        .status-proses-title {
            font-size: 9pt;
            font-weight: 700;
            letter-spacing: 0.5px;
            color: #2E3192;
            text-transform: uppercase;
            margin-bottom: 20px;
        }

        .status-timeline {
            position: relative;
            padding-left: 8px;
        }

        .status-step {
            position: relative;
            padding-left: 34px;
            padding-bottom: 24px;
        }

        .status-step:last-child {
            padding-bottom: 0;
        }

        .status-step::before {
            content: '';
            position: absolute;
            left: 11px;
            top: 26px;
            bottom: -2px;
            width: 2px;
            background: #e9ecef;
        }

        .status-step:last-child::before {
            display: none;
        }

        .status-step.done::before {
            background: #28a745;
        }

        .status-step-icon {
            position: absolute;
            left: 0;
            top: 0;
            width: 24px;
            height: 24px;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 12px;
            color: #fff;
            background: #dee2e6;
            z-index: 1;
        }

        .status-step.done .status-step-icon {
            background: #28a745;
        }

        .status-step.current .status-step-icon {
            background: #2E3192;
            box-shadow: 0 0 0 4px rgba(46, 49, 146, 0.15);
        }

        .status-step.pending .status-step-icon {
            background: #fff;
            border: 2px solid #dee2e6;
        }

        .status-step-title {
            font-weight: 700;
            font-size: 9.5pt;
            color: #212529;
            margin-bottom: 3px;
        }

        .status-step.pending .status-step-title {
            color: #adb5bd;
            font-weight: 600;
        }

        .status-step-date {
            font-size: 8pt;
            color: #6c757d;
        }

        .status-step.current .status-step-date {
            color: #2E3192;
            font-weight: 600;
        }

        .status-step.pending .status-step-date {
            color: #adb5bd;
        }

        .status-step-agensi {
            font-size: 8pt;
            color: #6c757d;
            margin-top: 3px;
            display: flex;
            align-items: center;
            gap: 5px;
        }

        .status-step-agensi i {
            font-size: 9pt;
            color: #adb5bd;
        }

        .status-step-actionby {
            font-size: 8pt;
            font-weight: 600;
            color: #495057;
            margin-top: 4px;
            display: flex;
            align-items: center;
            gap: 5px;
        }

        .status-step-actionby i {
            font-size: 9pt;
            color: #2E3192;
        }

        .status-step.current .status-step-actionby {
            color: #2E3192;
        }

        .status-step.pending .status-step-agensi,
        .status-step.pending .status-step-actionby {
            color: #adb5bd;
        }

        /* =========================================================================
           Data Entry Form Styling Enhancements
           ========================================================================= */
        .form-section-header {
            display: flex;
            align-items: center;
            gap: 10px;
            font-size: 0.95rem;
            font-weight: 700;
            color: #1e3a8a;
            background: linear-gradient(90deg, #f0f4f9 0%, #f8fafc 100%);
            padding: 9px 15px;
            border-radius: 8px;
            border-left: 4px solid #2D6CDF;
            margin-top: 1.5rem;
            margin-bottom: 1.15rem;
        }
        .form-section-header i {
            font-size: 1.1rem;
            color: #2D6CDF;
        }
        .form-section-header.danger-section {
            background: linear-gradient(90deg, #fef2f2 0%, #fff 100%);
            border-left-color: #ef4444;
            color: #991b1b;
        }
        .form-section-header.danger-section i {
            color: #ef4444;
        }
        
        .form-group {
            margin-bottom: 1.1rem;
        }
        .form-group label, .form-label-custom {
            display: block;
            font-size: 0.83rem;
            font-weight: 600;
            color: #374151;
            margin-bottom: 0.35rem;
            line-height: 1.3;
        }

        .form-control, .form-select, select.form-control {
            height: 38px;
            padding: 6px 12px;
            font-size: 0.875rem;
            border-radius: 6px;
            border: 1px solid #d1d5db;
            background-color: #fff;
            transition: border-color 0.15s ease-in-out, box-shadow 0.15s ease-in-out;
        }
        textarea.form-control {
            height: auto !important;
            min-height: 76px;
            resize: vertical;
        }
        .form-control:focus, .form-select:focus {
            border-color: #2D6CDF;
            box-shadow: 0 0 0 3px rgba(45, 108, 223, 0.15);
            outline: 0;
        }
        .form-control:disabled, .form-control[readonly] {
            background-color: #f8fafc !important;
            border-color: #e2e8f0 !important;
            color: #4b5563 !important;
            cursor: not-allowed;
        }

        /* Select2 Sizing Harmonization */
        .select2.select2-container,
        .form-group .select2-container:not(.select2-container--open),
        .select2-container:not(.select2-container--open) {
            width: 100% !important;
            display: block !important;
        }

        /* Suis Arkib (custom-admin.css paksa .form-check-input 20x20 tanpa border) */
        .arkib-switch { min-height: 0; display: flex; align-items: center; }
        .arkib-switch .form-check-input {
            width: 2.2em !important; height: 1.15em !important; margin-top: 0; cursor: pointer;
            border: 1px solid #adb5bd !important;
        }
        .arkib-switch .form-check-input:checked { background-color: #2D6CDF; border-color: #2D6CDF !important; }
        .arkib-switch .form-check-label { font-size: 0.8rem; font-weight: 600; color: #475569; cursor: pointer; margin-left: 4px; }
        .select2-container .select2-selection--single {
            height: 38px !important;
            border: 1px solid #d1d5db !important;
            border-radius: 6px !important;
            padding: 4px 8px !important;
            display: flex !important;
            align-items: center !important;
            width: 100% !important;
            box-sizing: border-box !important;
        }
        .select2-container .select2-selection--multiple {
            min-height: 38px !important;
            border: 1px solid #d1d5db !important;
            border-radius: 6px !important;
            padding: 2px 6px !important;
            display: flex !important;
            flex-wrap: wrap !important;
            align-items: center !important;
            width: 100% !important;
            box-sizing: border-box !important;
            background-color: #fff !important;
        }
        .select2-container--default .select2-selection--multiple .select2-selection__choice {
            background-color: #e0e7ff !important;
            border: 1px solid #c7d2fe !important;
            color: #3730a3 !important;
            border-radius: 4px !important;
            padding: 1px 8px !important;
            font-size: 0.8rem !important;
            font-weight: 500 !important;
            margin: 2px 4px 2px 0 !important;
            line-height: 20px !important;
        }
        .select2-container--default .select2-selection--multiple .select2-selection__choice__remove {
            color: #4338ca !important;
            margin-right: 5px !important;
            font-weight: bold !important;
        }
        .select2-container--default .select2-selection--multiple .select2-selection__choice__remove:hover {
            color: #dc2626 !important;
        }
        .select2-container--default .select2-selection--multiple .select2-search--inline .select2-search__field {
            font-size: 0.875rem !important;
            margin-top: 3px !important;
            height: 26px !important;
            line-height: 26px !important;
            color: #374151 !important;
        }
        .select2-container--default.select2-container--focus .select2-selection--multiple {
            border-color: #2563eb !important;
            box-shadow: 0 0 0 2px rgba(37, 99, 235, 0.2) !important;
            outline: none !important;
        }
        .select2-container--default .select2-selection--single .select2-selection__rendered {
            line-height: 28px !important;
            font-size: 0.875rem !important;
            color: #374151 !important;
            padding-left: 4px !important;
            padding-right: 24px !important;
            overflow: hidden !important;
            text-overflow: ellipsis !important;
            white-space: nowrap !important;
            display: block !important;
            width: 100% !important;
        }
        .select2-container--default .select2-selection--single .select2-selection__arrow {
            height: 36px !important;
            right: 6px !important;
        }
        .select2-container--default.select2-container--focus .select2-selection--single {
            border-color: #2D6CDF !important;
            box-shadow: 0 0 0 3px rgba(45, 108, 223, 0.15) !important;
        }

        /* Select2 Open Dropdown Sizing & Styling - strictly follows the dropdownlist width */
        .select2-container--open {
            width: auto !important;
        }
        .select2-container--open .select2-dropdown {
            box-sizing: border-box !important;
            border: 1px solid #2D6CDF !important;
            border-radius: 6px !important;
            box-shadow: 0 8px 24px rgba(0, 0, 0, 0.12) !important;
            overflow: hidden !important;
        }
        .select2-container--open .select2-dropdown--below {
            border-top: none !important;
            border-top-left-radius: 0 !important;
            border-top-right-radius: 0 !important;
        }
        .select2-container--open .select2-dropdown--above {
            border-bottom: none !important;
            border-bottom-left-radius: 0 !important;
            border-bottom-right-radius: 0 !important;
        }
        .select2-container--open .select2-results__option {
            font-size: 0.875rem !important;
            padding: 8px 12px !important;
            line-height: 1.35 !important;
            word-break: break-word !important;
            white-space: normal !important;
        }
        .select2-container--open .select2-results__option--highlighted[aria-selected] {
            background-color: #2D6CDF !important;
            color: #ffffff !important;
        }

        /* Tag pill styling */
        .tag-container {
            display: flex;
            gap: 8px;
            flex-wrap: wrap;
            margin-top: 8px;
        }
        .tag-pill {
            background: #eff6ff;
            border: 1px solid #bfdbfe;
            color: #1e40af;
            padding: 4px 12px;
            border-radius: 20px;
            display: inline-flex;
            align-items: center;
            font-size: 0.83rem;
            font-weight: 600;
            box-shadow: 0 1px 2px rgba(0, 0, 0, 0.04);
        }
        .tag-pill .btn-remove-tag {
            color: #ef4444;
            margin-left: 8px;
            text-decoration: none;
            font-weight: 700;
            font-size: 1.1rem;
            line-height: 1;
            transition: transform 0.15s;
        }
        .tag-pill .btn-remove-tag:hover {
            color: #b91c1c;
            transform: scale(1.15);
        }

        /* Checkbox Box Card */
        .checkbox-box {
            background: #f8fafc;
            border: 1px solid #e2e8f0;
            border-radius: 8px;
            padding: 8px 12px;
            display: flex;
            align-items: center;
            gap: 10px;
            min-height: 38px;
            transition: background 0.15s, border-color 0.15s;
        }
        .checkbox-box:hover {
            background: #f1f5f9;
            border-color: #cbd5e1;
        }
        .checkbox-box input[type="checkbox"] {
            width: 18px;
            height: 18px;
            cursor: pointer;
            accent-color: #2D6CDF;
            margin: 0;
        }
        .checkbox-box label, .checkbox-box span {
            margin: 0;
            cursor: pointer;
            font-size: 0.85rem;
            font-weight: 600;
            user-select: none;
        }

        /* Validator Message */
        .cssRequiredField {
            font-size: 0.76rem !important;
            font-weight: 500 !important;
            color: #dc2626 !important;
            margin-top: 4px !important;
        }
        span.cssRequiredField[style*="display: inline"] {
            display: block !important;
        }
        span.cssRequiredField[style*="display: none"],
        span.cssRequiredField[style*="display:none"],
        span.cssRequiredField[style*="visibility: hidden"],
        span.cssRequiredField[style*="visibility:hidden"] {
            display: none !important;
        }

        /* Card Form Enhancements */
        .card.card-warning {
            border: 1px solid rgba(245, 158, 11, 0.25);
            border-radius: 12px;
            box-shadow: 0 4px 18px rgba(0, 0, 0, 0.05);
            overflow: hidden;
        }
        .card.card-warning > .card-header {
            background: linear-gradient(135deg, #f59e0b, #d97706);
            color: #fff;
            padding: 12px 20px;
        }
        .card.card-primary {
            border: 1px solid rgba(45, 108, 223, 0.25);
            border-radius: 12px;
            box-shadow: 0 4px 18px rgba(0, 0, 0, 0.05);
            overflow: hidden;
        }
        .card.card-primary > .card-header {
            background: linear-gradient(135deg, #2D6CDF, #1d4ed8);
            color: #fff;
            padding: 12px 20px;
        }
        .card-body {
            padding: 22px 24px;
        }
        .card-footer {
            background-color: #f8fafc;
            border-top: 1px solid #e2e8f0;
            padding: 14px 24px;
        }

        /* =========================================================================
           GridView1 & Table Modern Styling (FormView1 Compatibility)
           ========================================================================= */
        .custom-gridview {
            border-collapse: separate !important;
            border-spacing: 0 !important;
            width: 100% !important;
            margin-bottom: 0 !important;
            background-color: #fff;
            border: 1px solid #e2e8f0 !important;
            border-radius: 8px !important;
            overflow: hidden;
        }
        .custom-gridview th {
            background: linear-gradient(180deg, #f8fafc 0%, #f1f5f9 100%) !important;
            color: #1e3a8a !important;
            font-size: 0.81rem !important;
            font-weight: 700 !important;
            text-transform: uppercase;
            letter-spacing: 0.4px;
            padding: 11px 12px !important;
            vertical-align: middle !important;
            border-bottom: 2px solid #cbd5e1 !important;
            border-top: none !important;
            white-space: nowrap;
        }
        .custom-gridview th a {
            color: #1e3a8a !important;
            text-decoration: none !important;
            font-weight: 700 !important;
        }
        .custom-gridview th a:hover {
            color: #2D6CDF !important;
            text-decoration: underline !important;
        }
        .custom-gridview td {
            padding: 10px 12px !important;
            vertical-align: middle !important;
            font-size: 0.84rem !important;
            border-color: #e9ecef !important;
            color: #334155;
        }
        .custom-gridview tr:hover td {
            background-color: #f8fafc !important;
        }
        .custom-gridview .badge {
            font-size: 0.76rem !important;
            font-weight: 600 !important;
            padding: 4px 8px !important;
            border-radius: 6px !important;
        }
        .custom-gridview .badge-success {
            background-color: #10b981 !important;
            color: #fff !important;
        }
        .custom-gridview .badge-warning {
            background-color: #f59e0b !important;
            color: #fff !important;
        }
        .custom-gridview .badge-secondary {
            background-color: #64748b !important;
            color: #fff !important;
        }
        .custom-gridview tr:last-child td table {
            margin: 0 !important;
        }
        .custom-gridview tr:last-child td {
            background-color: #f8fafc !important;
            border-top: 1px solid #e2e8f0 !important;
            padding: 10px 16px !important;
        }
        .custom-gridview tr:last-child td table td {
            padding: 2px 4px !important;
            border: none !important;
            background: transparent !important;
        }
        .custom-gridview tr:last-child td table td a,
        .custom-gridview tr:last-child td table td span {
            display: inline-block;
            min-width: 32px;
            height: 32px;
            line-height: 30px;
            text-align: center;
            border-radius: 6px;
            font-size: 0.84rem;
            font-weight: 600;
            text-decoration: none !important;
            border: 1px solid #d1d5db;
            margin: 0 2px;
            transition: all 0.15s ease-in-out;
        }
        .custom-gridview tr:last-child td table td a {
            background-color: #fff;
            color: #2D6CDF;
        }
        .custom-gridview tr:last-child td table td a:hover {
            background-color: #eff6ff;
            border-color: #2D6CDF;
            color: #1d4ed8;
        }
        .custom-gridview tr:last-child td table td span {
            background-color: #2D6CDF;
            border-color: #2D6CDF;
            color: #fff;
        }

        /* -------------------------------------------------------------
           Pembetulan Maklumat Permohonan - Differences Display Styles
           ------------------------------------------------------------- */
        /* =========================================================================
           Modal Surat Balasan Agensi Styling (Matches Page Design)
           ========================================================================= */
        #modalSuratBalasan .modal-content {
            border: 1px solid rgba(45, 108, 223, 0.25);
            border-radius: 12px;
            box-shadow: 0 10px 30px rgba(15, 23, 42, 0.16);
            overflow: hidden;
        }
        #modalSuratBalasan .modal-header {
            background: linear-gradient(135deg, #2D6CDF, #1d4ed8);
            color: #fff;
            padding: 14px 20px;
            border-bottom: none;
        }
        #modalSuratBalasan .modal-title {
            font-size: 1rem;
            font-weight: 700;
            display: flex;
            align-items: center;
            gap: 8px;
        }
        #modalSuratBalasan .btn-modal-close {
            background: rgba(255, 255, 255, 0.18);
            border: 1px solid rgba(255, 255, 255, 0.35);
            color: #fff;
            width: 30px;
            height: 30px;
            border-radius: 6px;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            cursor: pointer;
            transition: background 0.15s ease;
        }
        #modalSuratBalasan .btn-modal-close:hover {
            background: rgba(255, 255, 255, 0.3);
        }
        #modalSuratBalasan .modal-body {
            padding: 20px 24px;
            background-color: #fff;
        }
        #modalSuratBalasan .modal-footer {
            background-color: #f8fafc;
            border-top: 1px solid #e2e8f0;
            padding: 12px 24px;
        }
        .surat-balasan-info-card {
            background: #f8fafc;
            border: 1px solid #e2e8f0;
            border-radius: 8px;
            padding: 12px 16px;
            margin-bottom: 16px;
            display: flex;
            flex-wrap: wrap;
            align-items: center;
            justify-content: space-between;
            gap: 10px;
        }
        .surat-balasan-actions {
            display: flex;
            flex-wrap: wrap;
            gap: 12px;
            justify-content: center;
            padding: 6px 0 18px 0;
            border-bottom: 1px dashed #e2e8f0;
            margin-bottom: 16px;
        }
        .surat-balasan-actions .btn {
            min-width: 165px;
            border-radius: 8px;
            font-size: 0.9rem;
            padding: 9px 18px;
        }
        .surat-balasan-log-scroll {
            max-height: 280px;
            overflow-y: auto;
            border-radius: 8px;
        }
        .badge-clicks-pill {
            background-color: #eff6ff;
            color: #1e40af;
            border: 1px solid #bfdbfe;
            font-weight: 700;
            font-size: 0.78rem;
            padding: 4px 10px;
            border-radius: 999px;
            display: inline-flex;
            align-items: center;
            gap: 4px;
        }

        .card-pembetulan.filter-diff-active [data-has-diff="false"] {
            display: none !important;
        }
        .card-pembetulan.filter-diff-active .row[data-row-has-diff="false"] {
            display: none !important;
        }
        .card-pembetulan.filter-diff-active [data-panel-has-diff="false"] {
            display: none !important;
        }

        .field-has-diff {
            position: relative;
        }
        .field-has-diff .form-control,
        .field-has-diff .select2-selection {
            border-color: #f59e0b !important;
            background-color: #fffdf5 !important;
            box-shadow: 0 0 0 2px rgba(245, 158, 11, 0.15) !important;
        }
        .field-has-diff .form-label-custom {
            color: #b45309 !important;
            font-weight: 700 !important;
        }
        .badge-diff-status {
            display: inline-flex;
            align-items: center;
            font-size: 0.72rem;
            font-weight: 600;
            padding: 0.2rem 0.5rem;
            border-radius: 9999px;
            background-color: #fef3c7;
            color: #92400e;
            border: 1px solid #fcd34d;
            vertical-align: middle;
        }
        .hint-orig-val {
            font-size: 0.75rem;
            color: #64748b;
            margin-top: 0.35rem;
            display: flex;
            align-items: center;
            flex-wrap: wrap;
            gap: 0.3rem;
            line-height: 1.3;
        }
        .hint-orig-val .badge-orig {
            background-color: #f1f5f9;
            color: #1e293b;
            border: 1px solid #cbd5e1;
            padding: 0.12rem 0.45rem;
            border-radius: 4px;
            font-weight: 600;
            font-size: 0.75rem;
            max-width: 100%;
            word-break: break-word;
        }
        .table-has-diff {
            border: 2px solid #f59e0b !important;
            border-radius: 6px;
        }

        /* Light Toggle Button Group in Dark Blue Card Header */
        #btnGroupDiffFilter {
            border: 1px solid rgba(255, 255, 255, 0.45);
            border-radius: 6px;
            overflow: hidden;
            background-color: rgba(255, 255, 255, 0.15);
        }
        #btnGroupDiffFilter .btn-light {
            background-color: #ffffff !important;
            color: #1e3a8a !important;
            border-color: #ffffff !important;
            font-weight: 700 !important;
            box-shadow: 0 1px 3px rgba(0, 0, 0, 0.2) !important;
        }
        #btnGroupDiffFilter .btn-outline-light {
            color: #ffffff !important;
            border-color: transparent !important;
            background-color: transparent !important;
            font-weight: 600 !important;
        }
        #btnGroupDiffFilter .btn-outline-light:hover {
            background-color: rgba(255, 255, 255, 0.22) !important;
            color: #ffffff !important;
        }
        .font-weight-bold {
            font-weight: 700 !important;
        }

        /* =========================================================================
           Lihat Ulasan Agensi (ikon + popup)
           ========================================================================= */
        .btn-ulasan-view {
            position: relative;
            width: 26px; height: 26px;
            display: inline-flex; align-items: center; justify-content: center;
            border-radius: 6px;
            border: none;
            background: transparent; color: #64748b;
            cursor: pointer; padding: 0;
            transition: background 0.15s ease, color 0.15s ease;
        }
        .btn-ulasan-view:hover { background: #eef3fd; color: #2D6CDF; }
        .btn-ulasan-view .bi { font-size: 0.95rem; line-height: 1; }
        .btn-ulasan-view.ulasan-semula::after {
            content: ""; position: absolute; top: 3px; right: 3px;
            width: 6px; height: 6px; border-radius: 50%;
            background: #dc3545; box-shadow: 0 0 0 2px #fff;
        }
        .ulasan-none { color: #cbd5e1; }

        #modalUlasanAgensi .modal-dialog { max-width: 500px; }
        #modalUlasanAgensi .modal-content { border: none; border-radius: 14px; box-shadow: 0 20px 50px rgba(15,23,42,0.22); overflow: hidden; }
        #modalUlasanAgensi .modal-header { background: linear-gradient(135deg, #2D6CDF, #1d4ed8); color: #fff; padding: 16px 22px !important; border-bottom: none; }
        #modalUlasanAgensi .modal-title { font-size: 1rem; font-weight: 600; display: flex; align-items: center; gap: 10px; color: #fff; margin: 0; }
        #modalUlasanAgensi .btn-modal-close { background: rgba(255,255,255,0.15); border: none; color: #fff; width: 30px; height: 30px; border-radius: 8px; display: inline-flex; align-items: center; justify-content: center; cursor: pointer; font-size: 0.85rem; }
        #modalUlasanAgensi .btn-modal-close:hover { background: rgba(255,255,255,0.28); }
        #modalUlasanAgensi .modal-body { padding: 0 !important; background: #fff; }
        .ulasan-wrap { padding: 20px 22px 22px; }
        .ulasan-meta { display: flex; justify-content: space-between; align-items: flex-start; gap: 12px; padding-bottom: 16px; margin-bottom: 16px; border-bottom: 1px solid #eef2f7; }
        .ulasan-meta .ulasan-cap { font-size: 0.7rem; font-weight: 600; text-transform: uppercase; letter-spacing: 0.05em; color: #94a3b8; margin-bottom: 3px; }
        .ulasan-meta .ulasan-agensi { font-weight: 600; font-size: 0.95rem; color: #1e293b; }
        .ulasan-badge { flex-shrink: 0; display: inline-flex; align-items: center; gap: 6px; font-size: 0.72rem; font-weight: 600; padding: 4px 10px; border-radius: 999px; white-space: nowrap; }
        .ulasan-badge::before { content: ""; width: 6px; height: 6px; border-radius: 50%; background: currentColor; }
        .ulasan-badge.st-1 { background: #fff7ed; color: #c2410c; }
        .ulasan-badge.st-2 { background: #ecfdf3; color: #15803d; }
        .ulasan-badge.st-3 { background: #fef2f2; color: #b91c1c; }
        .ulasan-block { margin-bottom: 14px; }
        .ulasan-block:last-child { margin-bottom: 0; }
        .ulasan-block .ulasan-label { display: flex; align-items: center; gap: 6px; font-size: 0.72rem; font-weight: 600; text-transform: uppercase; letter-spacing: 0.05em; color: #64748b; margin-bottom: 8px; }
        .ulasan-block .ulasan-label .bi { color: #2D6CDF; font-size: 0.85rem; }
        .ulasan-block.peraku .ulasan-label .bi { color: #7c3aed; }
        .ulasan-block .ulasan-teks { background: #f8fafc; border: 1px solid #e2e8f0; border-radius: 10px; padding: 12px 14px; white-space: pre-wrap; word-break: break-word; color: #334155; font-size: 0.9rem; line-height: 1.55; }
        .ulasan-block .ulasan-teks.kosong { color: #94a3b8; font-style: italic; }
        #modalUlasanAgensi .modal-footer { padding: 12px 22px !important; border-top: 1px solid #eef2f7; background: #fbfcfe; }
        #modalUlasanAgensi .btn-ulasan-tutup { background: #fff; border: 1px solid #cbd5e1; color: #334155; font-size: 0.85rem; font-weight: 500; padding: 6px 16px; border-radius: 8px; }
        #modalUlasanAgensi .btn-ulasan-tutup:hover { background: #f1f5f9; }
    </style>
</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="MainContent" runat="Server">

    <section class="content-header">
        <div class="container-fluid">



            <div class="row mb-2">
                <div class="col-sm-6">
                    <h1 class="m-0 text-dark">
                        <div runat="server" id="idWindowTitle"></div>
                    </h1>
                </div>
                <!-- /.col -->
                <div class="col-sm-6">
                    <ol class="breadcrumb float-sm-right">
                        <%--<li class="breadcrumb-item"><a href="#">Administration</a></li>
                        <li class="breadcrumb-item active">Project Menu</li>--%>
                        <%= GlobalClass.writeBreadcrumb(Request.QueryString("p_Id"), Request.QueryString("m_Id"), Session.Item("sessionSystemId")) %>
                    </ol>
                </div>
                <!-- /.col -->
            </div>
            <!-- /.row -->
        </div>
    </section>

    <%--<asp:UpdatePanel ID="updatePanel1" runat="server">
        <ContentTemplate>--%>
    <!-- Main content -->
    <section class="content">
        <div class="container-fluid">

            <%-- =========================================================================
                 SECTION 1: FormView1 - Permohonan (Edit & Insert Templates)
                 ========================================================================= --%>
            <asp:FormView ID="FormView1" runat="server" DataKeyNames="Permohonan_ID"
                DataSourceID="SqlDataSourceForm" Width="100%" DefaultMode="Edit">
                <EditItemTemplate>
                    <div class="card">
                        <div class="card-header d-flex justify-content-between align-items-center">
                            <h3 class="card-title mb-0 font-weight-bold"><i class="bi bi-pencil-square me-2"></i>Kemaskini Permohonan</h3>
                        </div>
                        <!-- /.card-header -->
                        <div class="card-body">
                            <asp:HiddenField ID="HF_Status" Value='<%# Bind("StatusID") %>' runat="server" />
                            <asp:HiddenField ID="HF_JenisLesenDescList" Value='<%# Bind("JenisLesenDescList") %>' runat="server" />
                            <asp:HiddenField ID="HF_JenisLesenIdList" Value='<%# Bind("JenisLesenIdList") %>' runat="server" />
                            <asp:HiddenField ID="HF_SaizIklanList" Value='<%# Bind("SaizIklanList") %>' runat="server" />
                            <asp:HiddenField ID="HF_CahayaIklanList" Value='<%# Bind("CahayaIklanList") %>' runat="server" />
                            <asp:HiddenField ID="HF_UnitIklanList" Value='<%# Bind("UnitIklanList") %>' runat="server" />
                            <asp:HiddenField ID="HF_LokasiList" Value='<%# Bind("LokasiList") %>' runat="server" />
                            <asp:HiddenField ID="HF_BakaAnjingList" Value='<%# Bind("BakaAnjingList") %>' runat="server" />
                            <asp:HiddenField ID="HF_AnjingJantanList" Value='<%# Bind("AnjingJantanList") %>' runat="server" />
                            <asp:HiddenField ID="HF_AnjingBetinaList" Value='<%# Bind("AnjingBetinaList") %>' runat="server" />
                            <asp:HiddenField ID="HF_AnjingJantanMandulList" Value='<%# Bind("AnjingJantanMandulList") %>' runat="server" />
                            <asp:HiddenField ID="HF_AnjingBetinaMandulList" Value='<%# Bind("AnjingBetinaMandulList") %>' runat="server" />
                            <asp:HiddenField ID="HF_KategoriEkspo" Value='<%# Bind("KategoriEkspo") %>' runat="server" />

                            <asp:Panel runat="server" ID="pnlpemohon">
                                <div class="form-section-header">
                                    <i class="bi bi-person-vcard"></i>
                                    <span>Maklumat Pemohon</span>
                                </div>

                                <asp:Panel runat="server" ID="panelSearch" Visible='<%# If(Eval("StatusID") = 0 And IsDBNull(Eval("SuratKelulusan1")), True, False) %>'>
                                    <asp:HiddenField ID="HF_PermohonanID" runat="server" Value='<%# Bind("Permohonan_ID") %>' />
                                    <div class="row mb-3">
                                        <div class="col-lg-8 col-md-10">
                                            <div class="form-group mb-0">
                                                <label class="form-label-custom"><i class="bi bi-search me-1 text-primary"></i>Pilih Pemohon:</label>
                                                <div class="d-flex flex-wrap align-items-center gap-2">
                                                    <div class="flex-grow-1" style="min-width: 280px;">
                                                        <asp:DropDownList ID="ddl_Pemohon" CssClass="form-control select2" runat="server" OnSelectedIndexChanged="ddl_Pemohon_SelectedIndexChanged"
                                                            DataSourceID="SqlDataSourcePemohon" DataTextField="PemohonDesc" DataValueField="Pemohon_ID" AutoPostBack="true" CausesValidation="false">
                                                        </asp:DropDownList>
                                                        <asp:SqlDataSource runat="server" ID="SqlDataSourcePemohon" ConnectionString='<%$ ConnectionStrings:webcon_ConnectionStr %>'
                                                            SelectCommand="SELECT NULL AS Pemohon_ID, '-- Sila Pilih --' AS PemohonDesc UNION ALL SELECT Pemohon_ID,  Pemohon_ICNo + ' - ' + Pemohon_Name AS PemohonDesc FROM LESEN_Pemohon WHERE Pemohon_IsActive = 1"></asp:SqlDataSource>
                                                    </div>
                                                    <asp:HyperLink runat="server" NavigateUrl="~/lesen/applicantregister.aspx?p_Id=3354&m_Id=3355" CssClass="btn btn-outline-primary d-inline-flex align-items-center">
                                                        <i class="bi bi-person-plus me-1"></i>Daftar Pemohon Baru
                                                    </asp:HyperLink>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                </asp:Panel>

                                <div class="row">
                                    <div class="col-md-3 col-lg-2">
                                        <div class="form-group">
                                            <label class="form-label-custom">Pemohon ID</label>
                                            <asp:TextBox ID="TB_PemohonID" runat="server" Enabled="false" Text='<%# Bind("Permohonan_PemohonID") %>' CssClass="form-control" />
                                        </div>
                                    </div>

                                    <div class="col-md-5 col-lg-4">
                                        <div class="form-group">
                                            <label class="form-label-custom">Nama Pemohon</label>
                                            <asp:TextBox ID="TB_Name" runat="server" Enabled="false" Text="NULL" CssClass="form-control" />
                                        </div>
                                    </div>

                                    <div class="col-md-4 col-lg-3">
                                        <div class="form-group">
                                            <label class="form-label-custom">Warganegara</label>
                                            <asp:TextBox ID="TB_Nat" runat="server" Enabled="false" Text="NULL" CssClass="form-control" />
                                        </div>
                                    </div>

                                    <div class="col-md-12 col-lg-3">
                                        <div class="form-group">
                                            <label class="form-label-custom"><i class="bi bi-envelope me-1 text-primary"></i>Emel</label>
                                            <asp:TextBox ID="TB_Email" runat="server" CssClass="form-control" placeholder="cth: pemohon@email.com" />
                                        </div>
                                    </div>
                                </div>

                                <div class="row">
                                    <div class="col-md-6">
                                        <div class="form-group">
                                            <label class="form-label-custom">Alamat</label>
                                            <asp:TextBox ID="TB_Address" Enabled="false" runat="server"
                                                Text="NULL" CssClass="form-control" TextMode="MultiLine" Rows="3" />
                                        </div>
                                    </div>

                                    <div class="col-md-6">
                                        <div class="form-group">
                                            <label class="form-label-custom">Catatan</label>
                                            <asp:TextBox ID="TB_Remarks" Enabled="false" runat="server"
                                                Text="NULL" CssClass="form-control" TextMode="MultiLine" Rows="3" />
                                        </div>
                                    </div>
                                </div>

                                <div class="row mb-3" hidden="hidden">
                                    <div class="col-md-4">
                                        <asp:LinkButton
                                            runat="server"
                                            ID="LinkButton7"
                                            CssClass="qr-box"
                                            OnClick="btnQrCode_Click"
                                            ToolTip="Print QR Code"
                                            CausesValidation="false">

                                            <div class="qr-icon">
                                                <i class="bi bi-qr-code"></i>
                                            </div>

                                            <div class="qr-text">
                                                <div class="qr-title">
                                                    Kod QR Permohonan
                                                </div>

                                                <div class="qr-description">
                                                    Imbas untuk melihat<br />
                                                    butiran permohonan
                                                </div>
                                            </div>

                                        </asp:LinkButton>
                                    </div>
                                </div>
                            </asp:Panel>

                            <asp:Panel runat="server" Enabled='<%# If(Eval("StatusID") = 0, True, True) %>'>
                                <div class="form-section-header">
                                    <i class="bi bi-file-earmark-text"></i>
                                    <span>Maklumat Permohonan</span>
                                </div>

                                <div class="row">
                                    <div class="col-md-4 col-lg-3">
                                        <div class="form-group">
                                            <label class="form-label-custom">Tarikh Mohon <span class="text-danger">*</span></label>
                                            <asp:TextBox ID="TB_TarikhMohon" runat="server"
                                                Text='<%# Bind("TarikhMohon", "{0:yyyy-MM-dd}") %>' TextMode="Date" CssClass="form-control" />
                                            <asp:RequiredFieldValidator ID="RequiredFieldValidator5" runat="server" CssClass="cssRequiredField"
                                                ControlToValidate="TB_TarikhMohon" ErrorMessage="Sila Pilih Tarikh Mohon" ValidationGroup="updateForm" Display="Dynamic"></asp:RequiredFieldValidator>
                                        </div>
                                    </div>

                                    <div class="col-md-8 col-lg-9">
                                        <div class="form-group mb-2">
                                            <label class="form-label-custom">Jenis Lesen / Permit</label>
                                            <asp:DropDownList ID="ddlItems" runat="server" DataSourceID="SqlDataSource1" CssClass="form-control select2"
                                                DataTextField="JenisLesen_Description" DataValueField="JenisLesen_ID" AutoPostBack="true"
                                                OnSelectedIndexChanged="ddlItems_SelectedIndexChanged" AppendDataBoundItems="true" CausesValidation="false">
                                            </asp:DropDownList>
                                            <asp:SqlDataSource runat="server" ID="SqlDataSource1" ConnectionString='<%$ ConnectionStrings:webcon_ConnectionStr %>'
                                            SelectCommand="select * from 
                                            (select NULL as JenisLesen_ID, '-- Sila Pilih --' as JenisLesen_Description
                                            union all
                                            select JenisLesen_ID, JenisLesen_Description from LESEN_JenisLesen 
                                            where JenisLesen_IsActive=1 and JenisLesen_Description not like '%DAN%'
                                            ) as tbl1 order by JenisLesen_Description ">
                                            </asp:SqlDataSource>
                                        </div>

                                        <div class="tag-container">
                                            <asp:Repeater ID="rptSelectedItems" runat="server" OnItemCommand="rptSelectedItems_ItemCommand">
                                                <ItemTemplate>
                                                    <div class="tag-pill">
                                                        <span><%# Eval("ItemText") %></span>
                                                        <asp:LinkButton ID="btnRemove" runat="server" 
                                                            CommandName="Remove" 
                                                            CommandArgument='<%# Eval("ItemValue") %>' 
                                                            CssClass="btn-remove-tag"
                                                            CausesValidation="false">&times;</asp:LinkButton>
                                                    </div>
                                                </ItemTemplate>
                                            </asp:Repeater>
                                        </div>
                                    </div>
                                </div>

                                <%--# Perniagaan Berisiko dan tidak berisiko #--%>
                                <asp:Panel ID="pnlesen1" runat="server" Visible="False">
                                    <div class="form-section-header">
                                        <i class="bi bi-shop"></i>
                                        <span>Maklumat Perniagaan / Premis</span>
                                    </div>

                                    <div class="row">
                                        <div class="col-md-6">
                                            <div class="form-group">
                                                <label class="form-label-custom">Nama Syarikat / Sediada</label>
                                                <asp:TextBox ID="TB_NamaSyarikat" runat="server"
                                                    Text='<%# Bind("NamaSyarikat") %>' CssClass="form-control" />
                                            </div>
                                        </div>

                                        <div class="col-md-3">
                                            <div class="form-group">
                                                <label class="form-label-custom">No Pendaftaran</label>
                                                <asp:TextBox ID="TB_NoPendaftaran" runat="server"
                                                    Text='<%# Bind("NoPendaftaran") %>' CssClass="form-control" />
                                            </div>
                                        </div>

                                        <div class="col-md-3">
                                            <div class="form-group">
                                                <label class="form-label-custom">No Akaun Lesen</label>
                                                <asp:TextBox ID="TB_NoAkaun" runat="server"
                                                    Text='<%# Bind("NoAkaun") %>' CssClass="form-control" />
                                            </div>
                                        </div>
                                    </div>

                                    <div class="row">
                                        <div class="col-md-6">
                                            <div class="form-group">
                                                <label class="form-label-custom">Alamat Premis / Sediada</label>
                                                <asp:TextBox ID="TB_AlamatPremis" runat="server"
                                                    Text='<%# Bind("AlamatPremis") %>' TextMode="MultiLine" Rows="3" CssClass="form-control" />
                                            </div>
                                        </div>

                                        <div class="col-md-6">
                                            <div class="form-group">
                                                <label class="form-label-custom">Jenis Perniagaan / Sediada</label>
                                                <asp:TextBox ID="TB_JenisPerniagaan" runat="server"
                                                    Text='<%# Bind("JenisPerniagaan") %>' TextMode="MultiLine" Rows="3" CssClass="form-control" />
                                            </div>
                                        </div>
                                    </div>

                                    <%--# Tukar Pemilik #--%>
                                    <asp:Panel ID="pnlesen1b" runat="server" Visible="False">
                                        <div class="row">
                                            <div class="col-md-6">
                                                <div class="form-group">
                                                    <label class="form-label-custom">Nama Pemilik Baru</label>
                                                    <asp:TextBox ID="TB_PemilikBaru" runat="server"
                                                        Text='<%# Bind("PemilikBaru") %>' CssClass="form-control" />
                                                </div>
                                            </div>
                                        </div>
                                    </asp:Panel>

                                    <%--# Tukar Alamat #--%>
                                    <asp:Panel ID="pnlesen1c" runat="server" Visible="False">
                                        <div class="row">
                                            <div class="col-md-6">
                                                <div class="form-group">
                                                    <asp:Label ID="Lbl_AlamatBaru" runat="server" Text="Alamat Baru" CssClass="form-label-custom" />
                                                    <asp:TextBox ID="TB_AlamatBaru" runat="server"
                                                        Text='<%# Bind("AlamatBaru") %>' TextMode="MultiLine" Rows="3" CssClass="form-control" />
                                                </div>
                                            </div>
                                        </div>
                                    </asp:Panel>

                                    <%--# Tambah Jenis Perniagaan #--%>
                                    <asp:Panel ID="pnlesen1d" runat="server" Visible="False">
                                        <div class="row">
                                            <div class="col-md-6">
                                                <div class="form-group">
                                                    <asp:Label ID="Lbl_JenisPerniagaanBaru" runat="server" Text="Jenis Perniagaan Tambahan" CssClass="form-label-custom" />
                                                    <asp:TextBox ID="TB_JenisPerniagaanBaru" runat="server"
                                                        Text='<%# Bind("JenisPerniagaanBaru") %>' CssClass="form-control" />
                                                </div>
                                            </div>
                                        </div>
                                    </asp:Panel>

                                    <%--# Tukar Nama Syarikat #--%>
                                    <asp:Panel ID="pnlesen1e" runat="server" Visible="False">
                                        <div class="row">
                                            <div class="col-md-6">
                                                <div class="form-group">
                                                    <label class="form-label-custom">Nama Baru Syarikat</label>
                                                    <asp:TextBox ID="TB_NamaBaruSyarikat" runat="server"
                                                        Text='<%# Bind("NamaBaruSyarikat") %>' CssClass="form-control" />
                                                </div>
                                            </div>
                                        </div>
                                    </asp:Panel>
                                </asp:Panel>

                                <%--# Banting #--%>
                                <asp:Panel ID="pnlesen6" runat="server" Visible="False">
                                    <div class="form-section-header">
                                        <i class="bi bi-flag"></i>
                                        <span>Maklumat Banting / Sepanduk</span>
                                    </div>

                                    <div class="row">
                                        <div class="col-md-3">
                                            <div class="form-group">
                                                <label class="form-label-custom">Jenis</label>
                                                <asp:DropDownList ID="DDL_JenisBanting" Text='<%# Bind("JenisBanting") %>' runat="server" 
                                                    CssClass="form-control select2">
                                                    <asp:ListItem Value="">-- Sila Pilih --</asp:ListItem>
                                                    <asp:ListItem Value="Banting">Banting</asp:ListItem>
                                                    <asp:ListItem Value="Sepanduk">Sepanduk</asp:ListItem>
                                                    <asp:ListItem Value="Sepanduk Besar">Sepanduk Besar</asp:ListItem>
                                                </asp:DropDownList>
                                            </div>
                                        </div>

                                        <div class="col-md-6">
                                            <div class="form-group">
                                                <label class="form-label-custom">Nama Syarikat Kontraktor Pemasang Iklan</label>
                                                <asp:TextBox ID="TB_KontraktorIklan" runat="server"
                                                    Text='<%# Bind("KontraktorIklan") %>' CssClass="form-control" />
                                            </div>
                                        </div>

                                        <div class="col-md-3">
                                            <div class="form-group">
                                                <label class="form-label-custom">No Telefon Syarikat Kontraktor</label>
                                                <asp:TextBox ID="TB_NoTelKontraktor" runat="server"
                                                    Text='<%# Bind("NoTelKontraktor") %>' CssClass="form-control" />
                                            </div>
                                        </div>
                                    </div>

                                    <div class="row">
                                        <div class="col-md-3">
                                            <div class="form-group">
                                                <label class="form-label-custom">Ukuran (Kaki)</label>
                                                <asp:TextBox ID="TB_UkuranBanting" runat="server"
                                                    Text='<%# Bind("UkuranBanting") %>' placeholder="Contoh: 5x10" CssClass="form-control" />
                                            </div>
                                        </div>

                                        <div class="col-md-3">
                                            <div class="form-group">
                                                <label class="form-label-custom">Bilangan Banting/Sepanduk</label>
                                                <asp:TextBox ID="TB_BilBanting" runat="server"
                                                    Text='<%# Bind("BilBanting") %>' CssClass="form-control" />
                                            </div>
                                        </div>

                                        <div class="col-md-3">
                                            <div class="form-group">
                                                <label class="form-label-custom">Tarikh Mula Pemasangan</label>
                                                <asp:TextBox ID="TB_TarikhBanting1" runat="server"
                                                    Text='<%# Bind("TarikhBanting1", "{0:yyyy-MM-dd}") %>' TextMode="Date" CssClass="form-control" />
                                            </div>
                                        </div>

                                        <div class="col-md-3">
                                            <div class="form-group">
                                                <label class="form-label-custom">Tarikh Akhir Pemasangan</label>
                                                <asp:TextBox ID="TB_TarikhBanting2" runat="server"
                                                    Text='<%# Bind("TarikhBanting2", "{0:yyyy-MM-dd}") %>' TextMode="Date" CssClass="form-control" />
                                            </div>
                                        </div>
                                    </div>

                                    <div class="row align-items-end mb-3">
                                        <div class="col-md-8 col-lg-9">
                                            <div class="form-group mb-0">
                                                <label class="form-label-custom">Lokasi / Tempat Pemasangan</label>
                                                <asp:TextBox ID="TB_LokasiBanting" runat="server" TextMode="MultiLine" Rows="2" CssClass="form-control" placeholder="Masukkan lokasi pemasangan banting..." />
                                            </div>
                                        </div>
                                        <div class="col-md-4 col-lg-3 mt-2 mt-md-0">
                                            <asp:LinkButton ID="btnAddLokasi" runat="server" CssClass="btn btn-primary w-100" OnClick="btnAddLokasi_Click" CausesValidation="false">
                                                <i class="bi bi-plus-circle me-1"></i> Tambah Lokasi
                                            </asp:LinkButton>
                                        </div>
                                    </div>

                                    <div class="row">
                                        <div class="col-md-12">
                                            <asp:GridView ID="gvLokasiList" runat="server" GridLines="None" ShowHeader="false" 
                                                CssClass="banting-lokasi-list no-action-dropdown" AutoGenerateColumns="False" 
                                                ShowHeaderWhenEmpty="true" EmptyDataText="<div class='text-muted small py-2'>Senarai lokasi kosong. Sila masukkan lokasi di atas dan klik 'Tambah'.</div>"
                                                DataKeyNames="Lokasi_ID" OnRowDataBound="gvLokasiList_RowDataBound">
                                                <Columns>
                                                    <asp:TemplateField ItemStyle-Width="100%" ItemStyle-CssClass="p-0 border-0">
                                                        <ItemTemplate>
                                                            <div class="card mb-3 shadow-none" style="border: 1px solid #ced4da; box-shadow: none;">
                                                                <div class="bg-light d-flex justify-content-between align-items-center py-2 px-3 lokasi-card-header">
                                                                    <!-- View Mode Panel -->
                                                                    <div class="lokasi-view-panel d-flex align-items-center flex-grow-1 me-2 overflow-hidden">
                                                                        <strong class="text-nowrap me-2">Lokasi #<%# Container.DataItemIndex + 1 %>:</strong>
                                                                        <span class="text-dark lokasi-text text-break"><%# Eval("Lokasi") %></span>
                                                                    </div>

                                                                    <!-- Edit Mode Panel -->
                                                                    <div class="lokasi-edit-panel d-none align-items-center flex-grow-1 me-2">
                                                                        <strong class="text-nowrap me-2">Lokasi #<%# Container.DataItemIndex + 1 %>:</strong>
                                                                        <asp:TextBox ID="txtEditLokasi" runat="server" Text='<%# Eval("Lokasi") %>' 
                                                                            CssClass="form-control form-control-sm lokasi-edit-input" placeholder="Masukkan lokasi..." 
                                                                            onkeydown="onLokasiEditKey(event, this);" />
                                                                    </div>

                                                                    <!-- Actions -->
                                                                    <div class="d-flex align-items-center text-nowrap">
                                                                        <!-- View Mode Actions (Edit & Delete) -->
                                                                        <div class="lokasi-actions-view d-inline-flex">
                                                                            <button type="button" class="btn btn-primary btn-sm me-1" 
                                                                                onclick="toggleLokasiEdit(this, true);" title="Kemaskini Lokasi">
                                                                                <i class="bi bi-pencil-square"></i>
                                                                            </button>
                                                                            <asp:LinkButton ID="btnRemoveLokasi" runat="server" OnClick="btnRemoveLokasi_Click" CommandArgument='<%# Eval("Lokasi_ID") %>' 
                                                                                CssClass="btn btn-danger btn-sm" CausesValidation="false" 
                                                                                OnClientClick="return confirm('Padam lokasi ini dan semua gambar banting yang telah dimuat naik?');" ToolTip="Padam Lokasi">
                                                                                <i class="bi bi-trash"></i>
                                                                            </asp:LinkButton>
                                                                        </div>

                                                                        <!-- Edit Mode Actions (Save & Cancel) -->
                                                                        <div class="lokasi-actions-edit d-none">
                                                                            <asp:LinkButton ID="btnSaveLokasi" runat="server" OnClick="btnSaveLokasi_Click" CommandArgument='<%# Eval("Lokasi_ID") %>' 
                                                                                CssClass="btn btn-success btn-sm p-4 me-1 btn-save-lokasi" CausesValidation="false" ToolTip="Simpan Lokasi">
                                                                                <i class="bi bi-check-lg"></i>
                                                                            </asp:LinkButton>
                                                                            <button type="button" class="btn btn-danger btn-sm" 
                                                                                onclick="toggleLokasiEdit(this, false);" title="Batal">
                                                                                <i class="bi bi-x-lg"></i>
                                                                            </button>
                                                                        </div>
                                                                    </div>
                                                                </div>
                                                                <div class="card-body p-3">
                                                                    <div class="row align-items-end mb-3">
                                                                        <div class="col-md-5">
                                                                            <label class="form-label small mb-1">Fail Gambar Banting:</label>
                                                                            <asp:FileUpload ID="fuBantingImg" runat="server" CssClass="form-control form-control-sm" accept="image/*" />
                                                                        </div>
                                                                        <div class="col-md-5">
                                                                            <label class="form-label small mb-1">Tajuk Visual:</label>
                                                                            <asp:TextBox ID="txtBantingRemarks" runat="server" CssClass="form-control form-control-sm" placeholder="Tajuk Visual" />
                                                                        </div>
                                                                        <div class="col-md-2 mt-2 mt-md-0 d-flex align-items-end">
                                                                            <asp:LinkButton ID="btnUploadBantingImg" runat="server" OnClick="btnUploadBantingImg_Click" CommandArgument='<%# Eval("Lokasi_ID") %>' 
                                                                                CssClass="btn btn-primary btn-sm" CausesValidation="false" ToolTip="Muat Naik Fail Gambar">
                                                                                <i class="bi bi-upload"></i>
                                                                            </asp:LinkButton>
                                                                        </div>
                                                                    </div>

                                                                    <div class="table-responsive">
                                                                        <asp:GridView ID="gvBantingImages" runat="server" AutoGenerateColumns="False" 
                                                                            CssClass="table table-sm table-bordered mb-0 no-action-dropdown"
                                                                            ShowHeaderWhenEmpty="true" EmptyDataText="Tiada gambar banting dimuat naik untuk lokasi ini lagi.">
                                                                            <HeaderStyle ForeColor="Black" BackColor="#f8f9fa" CssClass="small" />
                                                                            <Columns>
                                                                                <asp:TemplateField HeaderText="Bil." ItemStyle-Width="5%" ItemStyle-HorizontalAlign="Center" ItemStyle-VerticalAlign="Middle">
                                                                                    <ItemTemplate>
                                                                                        <span class="small"><%# Container.DataItemIndex + 1 %></span>
                                                                                    </ItemTemplate>
                                                                                </asp:TemplateField>
                                                                                <asp:TemplateField HeaderText="Imej" ItemStyle-Width="12%" ItemStyle-HorizontalAlign="Center" ItemStyle-VerticalAlign="Middle">
                                                                                    <ItemTemplate>
                                                                                        <a href='<%# If(Eval("FilePath") IsNot Nothing AndAlso Not IsDBNull(Eval("FilePath")), ResolveUrl(Eval("FilePath").ToString()), "") %>' target="_blank">
                                                                                            <img src='<%# If(Eval("FilePath") IsNot Nothing AndAlso Not IsDBNull(Eval("FilePath")), ResolveUrl(Eval("FilePath").ToString()), "") %>' style="height: 40px; width: 55px; object-fit: cover; border: 1px solid #ced4da;" />
                                                                                        </a>
                                                                                    </ItemTemplate>
                                                                                </asp:TemplateField>
                                                                                <asp:BoundField DataField="UniqueID" HeaderText="ID Unik" ItemStyle-Width="25%" ItemStyle-VerticalAlign="Middle" ItemStyle-CssClass="small font-weight-bold" />
                                                                                <asp:BoundField DataField="Remarks" HeaderText="Tajuk Visual" NullDisplayText="-" ItemStyle-Width="35%" ItemStyle-VerticalAlign="Middle" ItemStyle-CssClass="small" />
                                                                                <asp:TemplateField HeaderText="Kod QR" ItemStyle-Width="13%" ItemStyle-HorizontalAlign="Center" ItemStyle-VerticalAlign="Middle">
                                                                                    <ItemTemplate>
                                                                                        <asp:LinkButton ID="btnQrCodeBanting" runat="server" CssClass="btn btn-outline-primary btn-sm p-2" OnClick="btnQrCodeBanting_Click" 
                                                                                            CommandArgument='<%# Eval("UniqueID") %>' CausesValidation="false" ToolTip="Lihat &amp; Cetak Kod QR">
                                                                                            <i class="bi bi-qr-code"></i>
                                                                                        </asp:LinkButton>
                                                                                    </ItemTemplate>
                                                                                </asp:TemplateField>
                                                                                <asp:TemplateField HeaderText="Tindakan" ItemStyle-Width="10%" ItemStyle-HorizontalAlign="Center" ItemStyle-VerticalAlign="Middle">
                                                                                    <ItemTemplate>
                                                                                        <asp:LinkButton ID="btnDeleteBantingImg" runat="server" CssClass="btn btn-danger btn-sm" OnClick="btnDeleteBantingImg_Click" 
                                                                                            CommandArgument='<%# Eval("Imej_ID") %>' CausesValidation="false" OnClientClick="return confirm('Adakah anda pasti untuk padam gambar ini?');" ToolTip="Padam Gambar">
                                                                                            <i class="bi bi-trash"></i>
                                                                                        </asp:LinkButton>
                                                                                    </ItemTemplate>
                                                                                </asp:TemplateField>
                                                                            </Columns>
                                                                        </asp:GridView>
                                                                    </div>
                                                                </div>
                                                            </div>
                                                        </ItemTemplate>
                                                    </asp:TemplateField>
                                                </Columns>
                                            </asp:GridView>
                                        </div>
                                    </div>

                                    <div class="row">
                                        <div class="col-md-3">
                                            <div class="form-group">
                                                <label class="form-label-custom">Status Kelulusan DBP</label>
                                                <asp:DropDownList ID="DDL_StatusDBP" Text='<%# Bind("StatusBanting") %>' runat="server" 
                                                    CssClass="form-control select2">
                                                    <asp:ListItem Value="">-- Sila Pilih --</asp:ListItem>
                                                    <asp:ListItem Value="1">Lulus</asp:ListItem>
                                                    <asp:ListItem Value="0">Tidak Diluluskan</asp:ListItem>
                                                </asp:DropDownList>
                                            </div>
                                        </div>

                                        <div class="col-md-3">
                                            <div class="form-group">
                                                <label class="form-label-custom">No Pengesahan</label>
                                                <asp:TextBox ID="TB_NoPengesahan" runat="server"
                                                    Text='<%# Bind("NoPengesahanBanting") %>' CssClass="form-control" />
                                            </div>
                                        </div>

                                        <div class="col-md-3">
                                            <div class="form-group">
                                                <label class="form-label-custom">Tarikh Mula Pengesahan</label>
                                                <asp:TextBox ID="TB_TarikhPengesahanBanting1" runat="server"
                                                    Text='<%# Bind("TarikhPengesahanBanting1", "{0:yyyy-MM-dd}") %>' TextMode="Date" CssClass="form-control" />
                                            </div>
                                        </div>

                                        <div class="col-md-3">
                                            <div class="form-group">
                                                <label class="form-label-custom">Tarikh Akhir Pengesahan</label>
                                                <asp:TextBox ID="TB_TarikhPengesahanBanting2" runat="server"
                                                    Text='<%# Bind("TarikhPengesahanBanting2", "{0:yyyy-MM-dd}") %>' TextMode="Date" CssClass="form-control" />
                                            </div>
                                        </div>
                                    </div>

                                    <div class="row">
                                        <div class="col-md-3">
                                            <div class="form-group">
                                                <label class="form-label-custom">No Resit</label>
                                                <asp:TextBox ID="TB_NoResit1" runat="server"
                                                    Text='<%# Bind("NoResitBanting") %>' CssClass="form-control" />
                                            </div>
                                        </div>

                                        <div class="col-md-3">
                                            <div class="form-group">
                                                <label class="form-label-custom">No Siri Stiker</label>
                                                <asp:TextBox ID="TB_NoSiriStiker" runat="server"
                                                    Text='<%# Bind("NoSiriStiker") %>' CssClass="form-control" />
                                            </div>
                                        </div>

                                        <div class="col-md-3">
                                            <div class="form-group">
                                                <label class="form-label-custom">Tarikh</label>
                                                <asp:TextBox ID="TB_TarikhBanting3" runat="server"
                                                    Text='<%# Bind("TarikhBanting3", "{0:yyyy-MM-dd}") %>' TextMode="Date" CssClass="form-control" />
                                            </div>
                                        </div>

                                        <div class="col-md-3">
                                            <div class="form-group">
                                                <label class="form-label-custom">Bilangan Pembaharuan</label>
                                                <asp:DropDownList ID="DDL_RenewBanting" Text='<%# Bind("RenewBanting") %>' runat="server" 
                                                    CssClass="form-control select2">
                                                    <asp:ListItem Value="">-- Sila Pilih --</asp:ListItem>
                                                    <asp:ListItem Value="1">Kali Pertama</asp:ListItem>
                                                    <asp:ListItem Value="2">Kali Kedua</asp:ListItem>
                                                    <asp:ListItem Value="3">Kali Ketiga</asp:ListItem>
                                                </asp:DropDownList>
                                            </div>
                                        </div>
                                    </div>
                                </asp:Panel>

                                <%--# Papan iklan, Billboard #--%>
                                <asp:Panel ID="pnlesen1a" runat="server" Visible="False">
                                    <div class="form-section-header">
                                        <i class="bi bi-badge-ad"></i>
                                        <span>Maklumat Papan Iklan</span>
                                    </div>

                                    <div class="row align-items-end">
                                        <div class="col-md-3">
                                            <div class="form-group mb-md-0">
                                                <label class="form-label-custom">Saiz Iklan (kaki)</label>
                                                <asp:TextBox ID="TB_SaizIklan1" placeholder="Contoh: 10x5" runat="server" CssClass="form-control" />
                                            </div>
                                        </div>

                                        <div class="col-md-3">
                                            <div class="form-group mb-md-0">
                                                <label class="form-label-custom">Iklan Bercahaya</label>
                                                <asp:DropDownList ID="DDL_Iklan1" runat="server" CssClass="form-control select2">
                                                    <asp:ListItem Value="">-- Sila Pilih --</asp:ListItem>
                                                    <asp:ListItem Value="Bercahaya">Ya</asp:ListItem>
                                                    <asp:ListItem Value="Tidak Bercahaya">Tidak</asp:ListItem>
                                                </asp:DropDownList>
                                            </div>
                                        </div>

                                        <div class="col-md-3">
                                            <div class="form-group mb-md-0">
                                                <label class="form-label-custom">Bil. Unit</label>
                                                <asp:TextBox ID="TB_UnitIklan1" TextMode="Number" runat="server" CssClass="form-control" />
                                            </div>
                                        </div>

                                        <div class="col-md-3">
                                            <div class="form-group mb-0">
                                                <asp:LinkButton ID="btnAddIklan" runat="server" CssClass="btn btn-primary w-100" Text="Tambah" OnClick="btnAddIklan_Click" CausesValidation="false">
                                                    <i class="bi bi-plus-circle me-1"></i> Tambah Iklan
                                                </asp:LinkButton>
                                            </div>
                                        </div>
                                    </div>

                                    <div class="row mt-3">
                                        <div class="col-md-12 col-lg-8">
                                            <asp:GridView ID="gvIklanList" runat="server" HeaderStyle-ForeColor="Black" CssClass="table table-bordered table-sm" AutoGenerateColumns="False" 
                                                ShowHeaderWhenEmpty="true" EmptyDataText="Senarai kosong." OnRowDeleting="gvIklanList_RowDeleting">
                                                <Columns>
                                                    <asp:BoundField DataField="SaizIklan" HeaderText="Saiz Iklan (kaki)" />
                                                    <asp:BoundField DataField="Bercahaya" HeaderText="Bercahaya/Tidak Bercahaya" />
                                                    <asp:BoundField DataField="Unit" HeaderText="Bil. Unit" />
                                                    <asp:TemplateField>
                                                        <ItemTemplate>
                                                            <asp:LinkButton ID="btnRemove" runat="server" Text="Remove" 
                                                                CommandName="Delete" CssClass="btn btn-danger btn-sm" CausesValidation="false">
                                                                <i class="bi bi-trash"></i>
                                                            </asp:LinkButton>
                                                        </ItemTemplate>
                                                    </asp:TemplateField>
                                                </Columns>
                                            </asp:GridView>
                                        </div>
                                    </div>
                                </asp:Panel>

                                <%--# Billboard #--%>
                                <asp:Panel ID="pnlbillboard" runat="server" Visible="False">
                                    <div class="form-section-header">
                                        <i class="bi bi-display"></i>
                                        <span>Maklumat Billboard</span>
                                    </div>

                                    <div class="row">
                                        <div class="col-md-8 col-lg-6">
                                            <div class="form-group">
                                                <label class="form-label-custom">Lokasi Billboard</label>
                                                <asp:TextBox ID="TB_BillboardLokasi" runat="server"
                                                    Text='<%# Bind("BillboardLokasi") %>' TextMode="MultiLine" Rows="3" CssClass="form-control" />
                                            </div>
                                        </div>
                                    </div>
                                </asp:Panel>

                                <%--# Pasar Lambak #--%>
                                <asp:Panel ID="pnlesen2" runat="server" Visible="False">
                                    <div class="form-section-header">
                                        <i class="bi bi-basket"></i>
                                        <span>Maklumat Pasar</span>
                                    </div>

                                    <div class="row">
                                        <div class="col-md-4">
                                            <div class="form-group">
                                                <label class="form-label-custom">Lokasi Pasar #1</label>
                                                <asp:TextBox ID="TB_LokasiPasar1" runat="server"
                                                    Text='<%# Bind("LokasiPasar1") %>' TextMode="MultiLine" Rows="2" CssClass="form-control" />
                                            </div>
                                        </div>

                                        <div class="col-md-4">
                                            <div class="form-group">
                                                <label class="form-label-custom">Lokasi Pasar #2</label>
                                                <asp:TextBox ID="TB_LokasiPasar2" runat="server"
                                                    Text='<%# Bind("LokasiPasar2") %>' TextMode="MultiLine" Rows="2" CssClass="form-control" />
                                            </div>
                                        </div>

                                        <div class="col-md-4">
                                            <div class="form-group">
                                                <label class="form-label-custom">Lokasi Pasar #3</label>
                                                <asp:TextBox ID="TB_LokasiPasar3" runat="server"
                                                    Text='<%# Bind("LokasiPasar3") %>' TextMode="MultiLine" Rows="2" CssClass="form-control" />
                                            </div>
                                        </div>
                                    </div>

                                    <div class="row">
                                        <div class="col-md-4">
                                            <div class="form-group">
                                                <label class="form-label-custom">Jenis Pasar</label>
                                                <asp:DropDownList ID="DDL_JenisPasar" Text='<%# Bind("JenisPasar") %>' runat="server" 
                                                    CssClass="form-control select2">
                                                    <asp:ListItem Value="">-- Sila Pilih --</asp:ListItem>
                                                    <asp:ListItem>Pasar Pagi</asp:ListItem>
                                                    <asp:ListItem>Pasar Malam</asp:ListItem>
                                                    <asp:ListItem>Pasar Lambak</asp:ListItem>
                                                    <asp:ListItem>Pasar Sehari</asp:ListItem>
                                                </asp:DropDownList>
                                            </div>
                                        </div>

                                        <div class="col-md-4">
                                            <div class="form-group">
                                                <label class="form-label-custom">Jumlah Petak/Tapak/Lot</label>
                                                <asp:TextBox ID="TB_JumlahPetak" runat="server"
                                                    Text='<%# Bind("JumlahPetak") %>' CssClass="form-control" />
                                            </div>
                                        </div>

                                        <div class="col-md-4">
                                            <div class="form-group">
                                                <label class="form-label-custom">Jenis Perniagaan</label>
                                                <asp:TextBox ID="TB_JenisPerniagaanPasar" runat="server"
                                                    Text='<%# Bind("JenisPerniagaanPasar") %>' CssClass="form-control" />
                                            </div>
                                        </div>
                                    </div>
                                </asp:Panel>

                                <%--# Anjing #--%>
                                <asp:Panel ID="pnlesen3" runat="server" Visible="False">
                                    <div class="form-section-header">
                                        <i class="bi bi-heart-pulse"></i>
                                        <span>Maklumat Lesen Anjing</span>
                                    </div>

                                    <div class="row">
                                        <div class="col-md-8">
                                            <div class="form-group">
                                                <label class="form-label-custom">Alamat Lokasi</label>
                                                <asp:TextBox ID="TB_AnjingAlamat" runat="server"
                                                    Text='<%# Bind("AnjingAlamat") %>' TextMode="MultiLine" Rows="2" CssClass="form-control" />
                                                <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" CssClass="cssRequiredField"
                                                    ControlToValidate="TB_AnjingAlamat" ErrorMessage="Sila Isi Alamat" ValidationGroup="updateForm" Display="Dynamic"></asp:RequiredFieldValidator>
                                            </div>
                                        </div>

                                        <div class="col-md-4">
                                            <div class="form-group">
                                                <label class="form-label-custom">Jenis Premis</label>
                                                <asp:DropDownList ID="DDL_AnjingJenisPremis" Text='<%# Bind("AnjingJenisPremis") %>' CssClass="form-control select2" runat="server"
                                                    DataSourceID="SqlDataSourceAnjingJenisPremis" DataTextField="name" DataValueField="id">
                                                </asp:DropDownList>
                                                <asp:SqlDataSource runat="server" ID="SqlDataSourceAnjingJenisPremis" ConnectionString='<%$ ConnectionStrings:webcon_ConnectionStr %>'
                                                    SelectCommand="SELECT NULL AS id, '-- Sila Pilih --' AS name UNION ALL SELECT id, name 
                                                        FROM TBL_LOOKUPS WHERE lookupgrp_id = 10001 AND status = 1"></asp:SqlDataSource>
                                            </div>
                                        </div>
                                    </div>

                                    <div class="row align-items-end">
                                        <div class="col-md-3">
                                            <div class="form-group mb-md-0">
                                                <label class="form-label-custom">Jenis Baka</label>
                                                <asp:DropDownList ID="DDL_BakaAnjing1" CssClass="form-control select2" runat="server"
                                                    DataSourceID="SqlDataSourceAnjingBaka1" DataTextField="name" DataValueField="id">
                                                </asp:DropDownList>
                                                <asp:SqlDataSource runat="server" ID="SqlDataSourceAnjingBaka1" ConnectionString='<%$ ConnectionStrings:webcon_ConnectionStr %>'
                                                    SelectCommand="SELECT NULL AS id, '-- Sila Pilih --' AS name UNION ALL SELECT id, name 
                                                            FROM TBL_LOOKUPS WHERE lookupgrp_id = 10004 AND status = 1"></asp:SqlDataSource>
                                                <div id="pnlBakaLain1" class="mt-2 pnl-baka-lain" style="display:none;">
                                                    <asp:TextBox ID="TB_BakaLain1" runat="server" CssClass="form-control" placeholder="Nyatakan Jenis Baka" MaxLength="100" oninput="this.value = this.value.replace(/[^a-zA-Z\s]/g, '');"></asp:TextBox>
                                                </div>
                                            </div>
                                        </div>

                                        <div class="col-6 col-md-2">
                                            <div class="form-group mb-md-0">
                                                <label class="form-label-custom">Bil. Jantan</label>
                                                <asp:TextBox ID="TB_Jantan1" runat="server" TextMode="Number" CssClass="form-control" />
                                            </div>
                                        </div>

                                        <div class="col-6 col-md-2">
                                            <div class="form-group mb-md-0">
                                                <label class="form-label-custom">Bil. Betina</label>
                                                <asp:TextBox ID="TB_Betina1" runat="server" TextMode="Number" CssClass="form-control" />
                                            </div>
                                        </div>

                                        <div class="col-6 col-md-2">
                                            <div class="form-group mb-md-0">
                                                <label class="form-label-custom">Jantan Mandul</label>
                                                <asp:TextBox ID="TB_JantanMandul1" runat="server" TextMode="Number" CssClass="form-control" />
                                            </div>
                                        </div>

                                        <div class="col-6 col-md-3">
                                            <div class="form-group mb-0">
                                                <label class="form-label-custom">Betina Mandul</label>
                                                <div class="d-flex gap-2">
                                                    <asp:TextBox ID="TB_BetinaMandul1" runat="server" TextMode="Number" CssClass="form-control" />
                                                    <asp:LinkButton ID="btnAddAnjing" runat="server" CssClass="btn btn-primary text-nowrap" Text="Tambah" OnClick="btnAddAnjing_Click" CausesValidation="false">
                                                        <i class="bi bi-plus-circle me-1"></i> Tambah
                                                    </asp:LinkButton>
                                                </div>
                                            </div>
                                        </div>
                                    </div>

                                    <div class="row mt-3">
                                        <div class="col-md-12">
                                            <asp:GridView ID="gvAnjingList" runat="server" HeaderStyle-ForeColor="Black" CssClass="table table-bordered table-sm" AutoGenerateColumns="False" 
                                                ShowHeaderWhenEmpty="true" EmptyDataText="Senarai kosong." OnRowDeleting="gvAnjingList_RowDeleting">
                                                <Columns>
                                                    <asp:BoundField DataField="Baka" HeaderText="Baka Anjing" />
                                                    <asp:BoundField DataField="Jantan" HeaderText="Bil. Jantan" />
                                                    <asp:BoundField DataField="Betina" HeaderText="Bil. Betina" />
                                                    <asp:BoundField DataField="JantanMandul" HeaderText="Bil. Jantan Mandul" />
                                                    <asp:BoundField DataField="BetinaMandul" HeaderText="Bil. Betina Mandul" />
                                                    <asp:TemplateField>
                                                        <ItemTemplate>
                                                            <asp:LinkButton ID="btnRemove" runat="server"  
                                                                CommandName="Delete" CssClass="btn btn-danger btn-sm" CausesValidation="false">
                                                                <i class="bi bi-trash"></i>
                                                            </asp:LinkButton>
                                                        </ItemTemplate>
                                                    </asp:TemplateField>
                                                </Columns>
                                            </asp:GridView>
                                        </div>
                                    </div>
                                </asp:Panel>

                                <%--# Penjaja #--%>
                                <asp:Panel ID="pnlesen4" runat="server" Visible="False">
                                    <div class="form-section-header">
                                        <i class="bi bi-truck"></i>
                                        <span>Maklumat Penjaja</span>
                                    </div>

                                    <div class="row">
                                        <div class="col-md-4">
                                            <div class="form-group">
                                                <label class="form-label-custom">Jenis Penjaja</label>
                                                <asp:DropDownList ID="DDL_JenisPenjaja" Text='<%# Bind("JenisPenjaja") %>' CssClass="form-control select2" runat="server"
                                                    DataSourceID="SqlDataSourceJenisPenjaja" DataTextField="name" DataValueField="id">
                                                </asp:DropDownList>
                                                <asp:SqlDataSource runat="server" ID="SqlDataSourceJenisPenjaja" ConnectionString='<%$ ConnectionStrings:webcon_ConnectionStr %>'
                                                    SelectCommand="SELECT NULL AS id, '-- Sila Pilih --' AS name UNION ALL SELECT id, name 
                                                            FROM TBL_LOOKUPS WHERE lookupgrp_id = 10006 AND status = 1"></asp:SqlDataSource>
                                            </div>
                                        </div>

                                        <div class="col-md-4">
                                            <div class="form-group">
                                                <label class="form-label-custom">Status Tanah</label>
                                                <asp:DropDownList ID="DDL_StatusTanahPenjaja" Text='<%# Bind("StatusTanahPenjaja") %>' CssClass="form-control select2" runat="server"
                                                    DataSourceID="SqlDataSourceStatusTanahPenjaja" DataTextField="name" DataValueField="id">
                                                </asp:DropDownList>
                                                <asp:SqlDataSource runat="server" ID="SqlDataSourceStatusTanahPenjaja" ConnectionString='<%$ ConnectionStrings:webcon_ConnectionStr %>'
                                                    SelectCommand="SELECT NULL AS id, '-- Sila Pilih --' AS name UNION ALL SELECT id, name 
                                                            FROM TBL_LOOKUPS WHERE lookupgrp_id = 10007 AND status = 1"></asp:SqlDataSource>
                                            </div>
                                        </div>

                                        <div class="col-md-4">
                                            <div class="form-group">
                                                <label class="form-label-custom">Jenis Jualan</label>
                                                <asp:TextBox ID="TB_JenisPerniagaanPenjaja" runat="server"
                                                    Text='<%# Bind("JenisPerniagaanPenjaja") %>' CssClass="form-control" />
                                            </div>
                                        </div>
                                    </div>

                                    <div class="row">
                                        <div class="col-md-12">
                                            <div class="form-group">
                                                <label class="form-label-custom">Alamat Aktiviti Penjajaan</label>
                                                <asp:TextBox ID="TB_AlamatPenjajaan" runat="server"
                                                    Text='<%# Bind("AlamatPenjajaan") %>' TextMode="MultiLine" Rows="2" CssClass="form-control" />
                                            </div>
                                        </div>
                                    </div>

                                    <div class="row">
                                        <div class="col-md-3">
                                            <div class="form-group">
                                                <label class="form-label-custom">Masa Mula Jualan</label>
                                                <asp:TextBox ID="TB_MasaPenjaja1" runat="server" TextMode="Time"
                                                    Text='<%# Bind("MasaPenjaja1") %>' CssClass="form-control" />
                                            </div>
                                        </div>

                                        <div class="col-md-3">
                                            <div class="form-group">
                                                <label class="form-label-custom">Masa Tamat Jualan</label>
                                                <asp:TextBox ID="TB_MasaPenjaja2" runat="server" TextMode="Time"
                                                    Text='<%# Bind("MasaPenjaja2") %>' CssClass="form-control" />
                                            </div>
                                        </div>

                                        <div class="col-md-3">
                                            <div class="form-group">
                                                <label class="form-label-custom">Jenis Kenderaan (Penjaja Berkenderaan)</label>
                                                <asp:DropDownList ID="DDL_JenisKenderaanPenjaja" Text='<%# Bind("JenisKenderaanPenjaja") %>' CssClass="form-control select2" runat="server"
                                                    DataSourceID="SqlDataSourceJenisKenderaanPenjaja" DataTextField="name" DataValueField="id">
                                                </asp:DropDownList>
                                                <asp:SqlDataSource runat="server" ID="SqlDataSourceJenisKenderaanPenjaja" ConnectionString='<%$ ConnectionStrings:webcon_ConnectionStr %>'
                                                    SelectCommand="SELECT NULL AS id, '-- Sila Pilih --' AS name UNION ALL SELECT id, name 
                                                            FROM TBL_LOOKUPS WHERE lookupgrp_id = 10008 AND status = 1"></asp:SqlDataSource>
                                            </div>
                                        </div>

                                        <div class="col-md-3">
                                            <div class="form-group">
                                                <label class="form-label-custom">No Pendaftaran Kenderaan</label>
                                                <asp:TextBox ID="TB_NoKenderaanPenjaja" runat="server" 
                                                    Text='<%# Bind("NoKenderaanPenjaja") %>' CssClass="form-control" />
                                            </div>
                                        </div>
                                    </div>
                                </asp:Panel>

                                <%--# Ekspo #--%>
                                <asp:Panel ID="pnlesen5" runat="server" Visible="False">
                                    <div class="form-section-header">
                                        <i class="bi bi-calendar-event"></i>
                                        <span>Maklumat Acara / Program</span>
                                    </div>

                                    <div class="row">
                                        <div class="col-md-6">
                                            <div class="form-group">
                                                <label class="form-label-custom">Kategori Acara</label>
                                                <asp:DropDownList ID="DDL_KategoriEkspo" CssClass="form-control select2" style="width: 100%;" runat="server"
                                                    DataSourceID="SqlDataSourceKategoriEkspo" DataTextField="name" DataValueField="id">
                                                </asp:DropDownList>
                                                <asp:SqlDataSource runat="server" ID="SqlDataSourceKategoriEkspo" ConnectionString='<%$ ConnectionStrings:webcon_ConnectionStr %>'
                                                    SelectCommand="SELECT NULL AS id, '-- Sila Pilih --' AS name UNION ALL SELECT id, name FROM TBL_LOOKUPS WHERE lookupgrp_id = 10009 AND status = 1"></asp:SqlDataSource>
                                                <div id="pnlKategoriEkspoLain" runat="server" class="mt-2 pnl-kategori-ekspo-lain" style="display:none;">
                                                    <asp:TextBox ID="TB_KategoriEkspoLain" runat="server" CssClass="form-control" placeholder="Nyatakan Kategori Acara" MaxLength="100"></asp:TextBox>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                    
                                    <div class="row">
                                        <div class="col-md-5">
                                            <div class="form-group">
                                                <label class="form-label-custom">Nama Penganjur</label>
                                                <asp:TextBox ID="TB_PenganjurEkspo" runat="server"
                                                    Text='<%# Bind("PenganjurEkspo") %>' CssClass="form-control" />
                                            </div>
                                        </div>

                                        <div class="col-md-4">
                                            <div class="form-group">
                                                <label class="form-label-custom">PIC Penganjur</label>
                                                <asp:TextBox ID="TB_PicEkspo" runat="server"
                                                    Text='<%# Bind("PicEkspo") %>' CssClass="form-control" />
                                            </div>
                                        </div>

                                        <div class="col-md-3">
                                            <div class="form-group">
                                                <label class="form-label-custom">No. Tel. PIC</label>
                                                <asp:TextBox ID="TB_NoTel" runat="server"
                                                    Text='<%# Bind("NoTelEkspo") %>' CssClass="form-control" />
                                            </div>
                                        </div>
                                    </div>

                                    <div class="row">
                                        <div class="col-md-12">
                                            <div class="form-group">
                                                <label class="form-label-custom">Alamat Penganjur</label>
                                                <asp:TextBox ID="TB_AlamatPenganjurEkspo" runat="server"
                                                    Text='<%# Bind("AlamatPenganjurEkspo") %>' TextMode="MultiLine" Rows="2" CssClass="form-control" />
                                            </div>
                                        </div>
                                    </div>

                                    <div class="row">
                                        <div class="col-md-6">
                                            <div class="form-group">
                                                <label class="form-label-custom">Nama Aktiviti / Program</label>
                                                <asp:TextBox ID="TB_NamaEkspo" runat="server"
                                                    Text='<%# Bind("NamaEkspo") %>' CssClass="form-control" />
                                            </div>
                                        </div>

                                        <div class="col-md-6">
                                            <div class="form-group">
                                                <label class="form-label-custom">Lokasi Program</label>
                                                <asp:TextBox ID="TB_LokasiEkspo" runat="server"
                                                    Text='<%# Bind("LokasiEkspo") %>' TextMode="MultiLine" Rows="2" CssClass="form-control" />
                                            </div>
                                        </div>
                                    </div>

                                    <div class="row">
                                        <div class="col-md-3">
                                            <div class="form-group">
                                                <label class="form-label-custom">Tarikh Mula</label>
                                                <asp:TextBox ID="TB_TarikhEkspo1" runat="server"
                                                    Text='<%# Bind("TarikhEkspo1", "{0:yyyy-MM-dd}") %>' TextMode="Date" CssClass="form-control" />
                                            </div>
                                        </div>

                                        <div class="col-md-3">
                                            <div class="form-group">
                                                <label class="form-label-custom">Tarikh Tamat</label>
                                                <asp:TextBox ID="TB_TarikhEkspo2" runat="server"
                                                    Text='<%# Bind("TarikhEkspo2", "{0:yyyy-MM-dd}") %>' TextMode="Date" CssClass="form-control" />
                                            </div>
                                        </div>

                                        <div class="col-md-3">
                                            <div class="form-group">
                                                <label class="form-label-custom">Masa Mula</label>
                                                <asp:TextBox ID="TB_MasaEkspo1" runat="server"
                                                    Text='<%# Bind("MasaEkspo1") %>' TextMode="Time" CssClass="form-control" />
                                            </div>
                                        </div>

                                        <div class="col-md-3">
                                            <div class="form-group">
                                                <label class="form-label-custom">Masa Tamat</label>
                                                <asp:TextBox ID="TB_MasaEkspo2" runat="server"
                                                    Text='<%# Bind("MasaEkspo2") %>' TextMode="Time" CssClass="form-control" />
                                            </div>
                                        </div>
                                    </div>

                                    <div class="row">
                                        <div class="col-md-6">
                                            <div class="form-group">
                                                <label class="form-label-custom">Tentatif Program</label>
                                                <asp:TextBox ID="TB_TentatifEkspo" runat="server"
                                                    Text='<%# Bind("TentatifEkspo") %>' TextMode="MultiLine" Rows="3" CssClass="form-control" />
                                            </div>
                                        </div>

                                        <div class="col-md-6">
                                            <div class="form-group">
                                                <label class="form-label-custom">Selebriti / Penceramah / Artis Terlibat</label>
                                                <asp:TextBox ID="TB_JemputanEkspo" runat="server"
                                                    Text='<%# Bind("JemputanEkspo") %>' TextMode="MultiLine" Rows="3" CssClass="form-control" />
                                            </div>
                                        </div>
                                    </div>

                                    <div class="row">
                                        <div class="col-md-6">
                                            <div class="form-group">
                                                <label class="form-label-custom">Kontraktor Pembersihan</label>
                                                <asp:TextBox ID="TB_PembersihanEkspo" runat="server"
                                                    Text='<%# Bind("PembersihanEkspo") %>' CssClass="form-control" />
                                            </div>
                                        </div>

                                        <div class="col-md-3">
                                            <div class="form-group">
                                                <label class="form-label-custom">Tarikh Pasang Khemah</label>
                                                <asp:TextBox ID="TB_TarikhKhemahEkspo1" runat="server" TextMode="Date"
                                                    Text='<%# Bind("TarikhKhemahEkspo1", "{0:yyyy-MM-dd}") %>' CssClass="form-control" />
                                            </div>
                                        </div>

                                        <div class="col-md-3">
                                            <div class="form-group">
                                                <label class="form-label-custom">Tarikh Buka Khemah</label>
                                                <asp:TextBox ID="TB_TarikhKhemahEkspo2" runat="server" TextMode="Date"
                                                    Text='<%# Bind("TarikhKhemahEkspo2", "{0:yyyy-MM-dd}") %>' CssClass="form-control" />
                                            </div>
                                        </div>
                                    </div>
                                </asp:Panel>

                                <asp:Panel ID="pnlrujukan" runat="server">
                                    <div class="form-section-header">
                                        <i class="bi bi-info-circle"></i>
                                        <span>Maklumat Rujukan &amp; Pentadbiran</span>
                                    </div>

                                    <div class="row">
                                        <div class="col-md-4">
                                            <div class="form-group">
                                                <label class="form-label-custom">No Rujukan</label>
                                                <asp:TextBox ID="TB_Rujukan" runat="server"
                                                    Text='<%# Bind("Rujukan") %>' CssClass="form-control" />
                                            </div>
                                        </div>

                                        <div class="col-md-4">
                                            <div class="form-group">
                                                <label class="form-label-custom">No Akaun Cukai</label>
                                                <asp:TextBox ID="TB_NoAkaunCukai" runat="server"
                                                    Text='<%# Bind("NoAkaunCukai") %>' CssClass="form-control" />
                                            </div>
                                        </div>

                                        <div class="col-md-4">
                                            <div class="form-group">
                                                <label class="form-label-custom">Lokasi Fail</label>
                                                <asp:TextBox ID="TB_Remarks1" runat="server" TextMode="MultiLine" Rows="2"
                                                    Text='<%# Bind("RemarksFail") %>' CssClass="form-control" />
                                            </div>
                                        </div>
                                    </div>

                                    <div class="row my-2 g-3">
                                        <div class="col-md-6 col-lg-3">
                                            <div class="checkbox-box">
                                                <asp:CheckBox ID="CB_24h" Checked='<%# Bind("Is24jam") %>' runat="server" OnCheckedChanged="CB_24h_CheckedChanged" AutoPostBack="true" CausesValidation="false" />
                                                <span class="text-danger fw-bold">Kelulusan 24 jam?</span>
                                            </div>
                                        </div>
                                        <div class="col-md-6 col-lg-3">
                                            <div class="checkbox-box">
                                                <asp:CheckBox ID="CB_Berisiko" runat="server" Checked='<%# If(Eval("Berisiko") IsNot DBNull.Value AndAlso Eval("Berisiko").ToString() = "R", True, False) %>' OnCheckedChanged="CB_Berisiko_CheckedChanged" AutoPostBack="true" CausesValidation="false" />
                                                <span class="text-danger fw-bold">Lesen Berisiko?</span>
                                            </div>
                                        </div>
                                        <div class="col-md-6 col-lg-3" id="divKelulusanSementaraChk" runat="server" visible="false">
                                            <div class="checkbox-box">
                                                <asp:CheckBox ID="CB_KelulusanSementara" runat="server" Checked='<%# Bind("IsKelulusanSementara") %>' OnCheckedChanged="CB_KelulusanSementara_CheckedChanged" AutoPostBack="true" CausesValidation="false" />
                                                <span class="fw-bold text-primary">Kelulusan Sementara?</span>
                                            </div>
                                        </div>
                                        <div class="col-md-6 col-lg-3">
                                            <div class="checkbox-box">
                                                <asp:CheckBox ID="CB_Deposit" runat="server" Checked='<%# If(Eval("DepositAmount") Is DBNull.Value, False, True) %>' OnCheckedChanged="CB_Deposit_CheckedChanged" AutoPostBack="true" CausesValidation="false" />
                                                <span class="fw-bold text-dark">Ada Deposit?</span>
                                            </div>
                                        </div>
                                    </div>
                                </asp:Panel>
                            </asp:Panel>

                            <asp:Panel ID="pnldeposit" runat="server" Visible='<%# If(Eval("DepositAmount") Is DBNull.Value, False, True) %>'>
                                <div class="row">
                                    <div class="col-md-4">
                                        <div class="form-group">
                                            <label class="form-label-custom">Amaun Deposit (RM)</label>
                                            <asp:TextBox ID="TB_Depo" runat="server"
                                                Text='<%# Bind("DepositAmount") %>' TextMode="Number" placeholder="00.00" CssClass="form-control" />
                                        </div>
                                    </div>

                                    <div class="col-md-4">
                                        <div class="form-group">
                                            <label class="form-label-custom">Tarikh Bayar Deposit</label>
                                            <asp:TextBox ID="TB_TarikhDepo" runat="server"
                                                Text='<%# Bind("DepositDate", "{0:yyyy-MM-dd}") %>' TextMode="Date" CssClass="form-control" />
                                        </div>
                                    </div>

                                    <div class="col-md-4">
                                        <div class="form-group">
                                            <label class="form-label-custom">No Resit</label>
                                            <asp:TextBox ID="TB_NoResit" runat="server"
                                                Text='<%# Bind("DepositResitNo") %>' CssClass="form-control" />
                                        </div>
                                    </div>
                                </div>
                            </asp:Panel>

                            <asp:Panel ID="pnldeposit1" runat="server" Visible='<%# If(Eval("IsBatal") = True And Eval("DepositAmount") IsNot DBNull.Value, True, False) %>'>
                                <div class="row">
                                    <div class="col-md-4">
                                        <div class="form-group">
                                            <label class="form-label-custom">Amaun Pemulangan Wang Amanah (RM)</label>
                                            <asp:TextBox ID="TB_DepoPulang" runat="server"
                                                Text='<%# Bind("DepositPulangAmount") %>' TextMode="Number" placeholder="00.00" CssClass="form-control" />
                                        </div>
                                    </div>
                                </div>
                            </asp:Panel>

                            <asp:Panel ID="pnlbatal1" runat="server" Visible='<%# If(Eval("IsBatal") = False And Eval("StatusID") = 10, True, False) %>'>
                                <div class="row my-2">
                                    <div class="col-md-4 col-lg-3">
                                        <div class="checkbox-box border-danger-subtle bg-danger-subtle">
                                            <asp:CheckBox ID="CB_IsBatal" Checked='<%# Bind("IsBatal") %>' runat="server" OnCheckedChanged="CB_IsBatal_CheckedChanged" AutoPostBack="true" CausesValidation="false" />
                                            <span class="fw-bold text-danger">Pembatalan Permit / Lesen?</span>
                                        </div>
                                    </div>
                                </div>
                            </asp:Panel>

                            <asp:Panel ID="pnlbatal2" runat="server" Visible='<%# If(Eval("IsBatal") = True, True, False) %>' Enabled='<%# If(Eval("StatusID") = 10, False, True) %>'>
                                <div class="form-section-header danger-section">
                                    <i class="bi bi-x-circle"></i>
                                    <span>Maklumat Pembatalan</span>
                                </div>

                                <div class="row">
                                    <div class="col-md-4">
                                        <div class="form-group">
                                            <label class="form-label-custom">Jenis Pembatalan <span class="text-danger">*</span></label>
                                            <asp:DropDownList ID="DDL_JenisBatal" Text='<%# Bind("JenisBatal") %>' runat="server" OnSelectedIndexChanged="DDL_JenisBatal_SelectedIndexChanged"
                                                CssClass="form-control select2" AutoPostBack="true" CausesValidation="false">
                                                <asp:ListItem Value="">-- Sila Pilih --</asp:ListItem>
                                                <asp:ListItem Value="1">Dengan Permohonan</asp:ListItem>
                                                <asp:ListItem Value="2">Tanpa Permohonan</asp:ListItem>
                                            </asp:DropDownList>
                                            <asp:RequiredFieldValidator ID="RequiredFieldValidator36" runat="server" CssClass="cssRequiredField"
                                                ControlToValidate="DDL_JenisBatal" ErrorMessage="Sila Pilih Jenis Pembatalan" ForeColor="Red" ValidationGroup="updateForm" Display="Dynamic"></asp:RequiredFieldValidator>
                                        </div>
                                    </div>

                                    <div class="col-md-4">
                                        <div class="form-group">
                                            <asp:Panel ID="pnlbatal3" runat="server" Visible="false">
                                                <label class="form-label-custom">Sebab Pembatalan <span class="text-danger">*</span></label>
                                                <asp:DropDownList ID="DDL_SebabBatal1" Text='<%# Bind("SebabBatalPerm") %>' CssClass="form-control select2" runat="server"
                                                    DataSourceID="SqlDataSourceSebab1" DataTextField="name" DataValueField="id">
                                                </asp:DropDownList>
                                                <asp:SqlDataSource runat="server" ID="SqlDataSourceSebab1" ConnectionString='<%$ ConnectionStrings:webcon_ConnectionStr %>'
                                                    SelectCommand="SELECT NULL AS id, '-- Sila Pilih --' AS name UNION ALL SELECT id, name 
                                                        FROM TBL_LOOKUPS WHERE lookupgrp_id = 10002 AND status = 1"></asp:SqlDataSource>
                                                <asp:RequiredFieldValidator ID="RequiredFieldValidator32" runat="server" CssClass="cssRequiredField"
                                                    ControlToValidate="DDL_SebabBatal1" ErrorMessage="Sila Pilih Sebab" ForeColor="Red" ValidationGroup="updateForm" Display="Dynamic"></asp:RequiredFieldValidator>
                                            </asp:Panel>

                                            <asp:Panel ID="pnlbatal4" runat="server" Visible="false">
                                                <label class="form-label-custom">Sebab Pembatalan <span class="text-danger">*</span></label>
                                                <asp:DropDownList ID="DDL_SebabBatal2" Text='<%# Bind("SebabBatalTanpaPerm") %>' CssClass="form-control select2" runat="server"
                                                    DataSourceID="SqlDataSourceSebab2" DataTextField="name" DataValueField="id">
                                                </asp:DropDownList>
                                                <asp:SqlDataSource runat="server" ID="SqlDataSourceSebab2" ConnectionString='<%$ ConnectionStrings:webcon_ConnectionStr %>'
                                                    SelectCommand="SELECT NULL AS id, '-- Sila Pilih --' AS name UNION ALL SELECT id, name 
                                                        FROM TBL_LOOKUPS WHERE lookupgrp_id = 10003 AND status = 1"></asp:SqlDataSource>
                                                <asp:RequiredFieldValidator ID="RequiredFieldValidator37" runat="server" CssClass="cssRequiredField"
                                                    ControlToValidate="DDL_SebabBatal2" ErrorMessage="Sila Pilih Sebab" ForeColor="Red" ValidationGroup="updateForm" Display="Dynamic"></asp:RequiredFieldValidator>
                                            </asp:Panel>
                                        </div>
                                    </div>

                                    <div class="col-md-4">
                                        <div class="form-group">
                                            <label class="form-label-custom">Tindakan Pembatalan <span class="text-danger">*</span></label>
                                            <asp:DropDownList ID="DDL_TindakanBatal" Text='<%# Bind("TindakanBatal") %>' CssClass="form-control select2" runat="server"
                                                DataSourceID="SqlDataSourceTindakan" DataTextField="name" DataValueField="id">
                                            </asp:DropDownList>
                                            <asp:SqlDataSource runat="server" ID="SqlDataSourceTindakan" ConnectionString='<%$ ConnectionStrings:webcon_ConnectionStr %>'
                                                SelectCommand="SELECT NULL AS id, '-- Sila Pilih --' AS name UNION ALL SELECT id, name 
                                                    FROM TBL_LOOKUPS WHERE lookupgrp_id = 10005 AND status = 1"></asp:SqlDataSource>
                                            <asp:RequiredFieldValidator ID="RequiredFieldValidator35" runat="server" CssClass="cssRequiredField"
                                                ControlToValidate="DDL_TindakanBatal" ErrorMessage="Sila Pilih Tindakan" ForeColor="Red" ValidationGroup="updateForm" Display="Dynamic"></asp:RequiredFieldValidator>
                                        </div>
                                    </div>
                                </div>

                                <asp:Panel ID="pnlbatalTarikh" runat="server" CssClass="pnl-tarikh-batal" style="display:none;">
                                    <div class="row">
                                        <div class="col-md-4">
                                            <div class="form-group">
                                                <label class="form-label-custom">Tarikh</label>
                                                <asp:TextBox ID="TB_TarikhSebabBatal" runat="server"
                                                    Text='<%# Bind("TarikhSebabBatal", "{0:yyyy-MM-dd}") %>' TextMode="Date" CssClass="form-control" />
                                            </div>
                                        </div>
                                    </div>
                                </asp:Panel>

                                <asp:Panel ID="pnlbatal5" runat="server" Visible="false">
                                    <div class="row">
                                        <div class="col-md-12">
                                            <div class="form-group">
                                                <label class="form-label-custom">Catatan Pembatalan</label>
                                                <asp:TextBox ID="TB_Remarks2" runat="server" TextMode="MultiLine" Rows="2"
                                                    Text='<%# Bind("RemarksBatal") %>' CssClass="form-control" />
                                            </div>
                                        </div>
                                    </div>
                                </asp:Panel>
                            </asp:Panel>

                        </div>
                        <div class="card-footer d-flex flex-wrap gap-2 align-items-center">
                            <asp:LinkButton runat="server" CssClass="btn btn-primary" ValidationGroup="updateForm" Text="Kemaskini" CommandName="Update" ID="UpdateFormButton" CausesValidation="True">
                                <i class="bi bi-check-lg me-1"></i> Kemaskini
                            </asp:LinkButton>
                            <asp:LinkButton runat="server" CssClass="btn btn-success text-white" Visible='<%# If(Eval("StatusID") = 0, True, False) %>' ValidationGroup="updateForm" Text="Hantar" ID="SubmitApproval" OnCommand="OnClickBtnSubmit" CausesValidation="False" OnClientClick="return confirm('Hantar ke jabatan agensi sekarang?');">
                                <i class="bi bi-send me-1"></i> Hantar
                            </asp:LinkButton>
                            <asp:LinkButton runat="server" CssClass="btn btn-info text-white" Visible='<%# If(Eval("StatusID") = 10 And Eval("JenisLesenIdList") <> "27", True, False) %>' Text='<%# If(Eval("IsBatal") = False, "Surat Kelulusan", "Surat Pembatalan") %>' ID="ViewSuratKelulusanPembatalan" OnCommand="OnClickSuratKelulusanPembatalan" CausesValidation="False">
                                <i class="bi bi-file-earmark-pdf me-1"></i> <%# If(Eval("IsBatal") = False, "Surat Kelulusan", "Surat Pembatalan") %>
                            </asp:LinkButton>
                            <asp:LinkButton runat="server" CssClass="btn btn-info text-white" Visible='<%# If(Eval("StatusID") = 10 And Eval("JenisLesenIdList") = "27", True, False) %>' Text="Hantar Semula Emel" ID="BtnHantarSemulaEmel" OnCommand="OnClickHantarSemulaEmel" CausesValidation="False">
                                <i class="bi bi-envelope-arrow-up me-1"></i> Hantar Semula Emel
                            </asp:LinkButton>
                            <asp:LinkButton runat="server" Text="Kembali" ID="BackButton" CausesValidation="False" CssClass="btn btn-outline-secondary" OnClick="BackButton_Click">
                                <i class="bi bi-arrow-left me-1"></i> Kembali
                            </asp:LinkButton>
                        </div>
                    </div>
                </EditItemTemplate>

                <InsertItemTemplate>
                    <div class="card card-primary">
                        <div class="card-header d-flex justify-content-between align-items-center">
                            <h3 class="card-title mb-0 font-weight-bold text-white">
                                <i class="bi bi-file-earmark-plus me-2"></i>Kunci Masuk Permohonan
                            </h3>
                        </div>
                        <!-- /.card-header -->
                        <div class="card-body p-4">
                            <asp:HiddenField ID="HF_JenisLesenDescList" Value='<%# Bind("JenisLesenDescList") %>' runat="server" />
                            <asp:HiddenField ID="HF_JenisLesenIdList" Value='<%# Bind("JenisLesenIdList") %>' runat="server" />
                            <asp:HiddenField ID="HF_SaizIklanList" Value='<%# Bind("SaizIklanList") %>' runat="server" />
                            <asp:HiddenField ID="HF_CahayaIklanList" Value='<%# Bind("CahayaIklanList") %>' runat="server" />
                            <asp:HiddenField ID="HF_UnitIklanList" Value='<%# Bind("UnitIklanList") %>' runat="server" />
                            <asp:HiddenField ID="HF_LokasiList" Value='<%# Bind("LokasiList") %>' runat="server" />
                            <asp:HiddenField ID="HF_BakaAnjingList" Value='<%# Bind("BakaAnjingList") %>' runat="server" />
                            <asp:HiddenField ID="HF_AnjingJantanList" Value='<%# Bind("AnjingJantanList") %>' runat="server" />
                            <asp:HiddenField ID="HF_AnjingBetinaList" Value='<%# Bind("AnjingBetinaList") %>' runat="server" />
                            <asp:HiddenField ID="HF_AnjingJantanMandulList" Value='<%# Bind("AnjingJantanMandulList") %>' runat="server" />
                            <asp:HiddenField ID="HF_AnjingBetinaMandulList" Value='<%# Bind("AnjingBetinaMandulList") %>' runat="server" />
                            <asp:HiddenField ID="HF_KategoriEkspo" Value='<%# Bind("KategoriEkspo") %>' runat="server" />

                            <!-- Section: Carian / Pemilihan Pemohon -->
                            <div class="form-section-header">
                                <i class="bi bi-person-badge"></i>
                                <span>Maklumat Pemohon</span>
                            </div>

                            <div class="row mb-3">
                                <div class="col-lg-8 col-md-10">
                                    <div class="form-group mb-0">
                                        <label class="form-label-custom">Pilih Pemohon <span class="text-danger">*</span></label>
                                        <div class="d-flex flex-wrap align-items-center gap-2">
                                            <div class="flex-grow-1" style="min-width: 280px;">
                                                <asp:DropDownList ID="ddl_Pemohon" CssClass="form-control select2" runat="server" OnSelectedIndexChanged="ddl_Pemohon_SelectedIndexChanged"
                                                    DataSourceID="SqlDataSourcePemohon" DataTextField="PemohonDesc" DataValueField="Pemohon_ID" AutoPostBack="true" CausesValidation="false">
                                                </asp:DropDownList>
                                                <asp:SqlDataSource runat="server" ID="SqlDataSourcePemohon" ConnectionString='<%$ ConnectionStrings:webcon_ConnectionStr %>'
                                                    SelectCommand="SELECT NULL AS Pemohon_ID, '-- Sila Pilih --' AS PemohonDesc UNION ALL SELECT Pemohon_ID,  Pemohon_ICNo + ' - ' + Pemohon_Name AS PemohonDesc FROM LESEN_Pemohon WHERE Pemohon_IsActive = 1"></asp:SqlDataSource>
                                                <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" CssClass="cssRequiredField"
                                                    ControlToValidate="ddl_Pemohon" ErrorMessage="Sila Pilih Pemohon" ForeColor="Red" ValidationGroup="insertForm" Display="Dynamic"></asp:RequiredFieldValidator>
                                            </div>
                                            <asp:HyperLink runat="server" NavigateUrl="~/lesen/applicantregister.aspx?p_Id=3354&m_Id=3355" CssClass="btn btn-outline-primary d-inline-flex align-items-center">
                                                <i class="bi bi-person-plus me-1"></i> Daftar Pemohon Baru
                                            </asp:HyperLink>
                                        </div>
                                    </div>
                                </div>
                            </div>

                            <asp:Panel runat="server" ID="pnlpemohon" Visible="false">
                                <div class="row">
                                    <div class="col-md-3 col-lg-2">
                                        <div class="form-group">
                                            <label class="form-label-custom">Pemohon ID</label>
                                            <asp:TextBox ID="TB_PemohonID" runat="server" Enabled="false" Text='<%# Bind("Permohonan_PemohonID") %>' CssClass="form-control" />
                                        </div>
                                    </div>

                                    <div class="col-md-5 col-lg-4">
                                        <div class="form-group">
                                            <label class="form-label-custom">Nama Pemohon</label>
                                            <asp:TextBox ID="TB_Name" runat="server" Enabled="false" Text="NULL" CssClass="form-control" />
                                        </div>
                                    </div>

                                    <div class="col-md-4 col-lg-3">
                                        <div class="form-group">
                                            <label class="form-label-custom">Warganegara</label>
                                            <asp:TextBox ID="TB_Nat" runat="server" Enabled="false" Text="NULL" CssClass="form-control" />
                                        </div>
                                    </div>

                                    <div class="col-md-12 col-lg-3">
                                        <div class="form-group">
                                            <label class="form-label-custom"><i class="bi bi-envelope me-1 text-primary"></i>Emel</label>
                                            <asp:TextBox ID="TB_Email" runat="server" CssClass="form-control" placeholder="cth: pemohon@email.com" />
                                        </div>
                                    </div>
                                </div>

                                <div class="row">
                                    <div class="col-md-6">
                                        <div class="form-group">
                                            <label class="form-label-custom">Alamat</label>
                                            <asp:TextBox ID="TB_Address" Enabled="false" runat="server"
                                                Text="NULL" CssClass="form-control" TextMode="MultiLine" Rows="3" />
                                        </div>
                                    </div>

                                    <div class="col-md-6">
                                        <div class="form-group">
                                            <label class="form-label-custom">Catatan</label>
                                            <asp:TextBox ID="TB_Remarks" Enabled="false" runat="server"
                                                Text="NULL" CssClass="form-control" TextMode="MultiLine" Rows="3" />
                                        </div>
                                    </div>
                                </div>

                                <div class="row mb-3" hidden="hidden">
                                    <div class="col-md-6 col-lg-5">
                                        <asp:LinkButton
                                            runat="server"
                                            ID="LinkButton7"
                                            CssClass="qr-box mt-1"
                                            OnClick="btnQrCode_Click"
                                            ToolTip="Print QR Code"
                                            CausesValidation="false">
                                            <div class="qr-icon">
                                                <i class="bi bi-qr-code"></i>
                                            </div>
                                            <div class="qr-text">
                                                <div class="qr-title">Kod QR Permohonan</div>
                                                <div class="qr-description">Imbas untuk melihat butiran permohonan</div>
                                            </div>
                                        </asp:LinkButton>
                                    </div>
                                </div>
                            </asp:Panel>

                            <!-- Section: Butiran Permohonan -->
                            <div class="form-section-header">
                                <i class="bi bi-card-checklist"></i>
                                <span>Maklumat Permohonan</span>
                            </div>

                            <div class="row">
                                <div class="col-md-3">
                                    <div class="form-group">
                                        <label class="form-label-custom">Tarikh Mohon <span class="text-danger">*</span></label>
                                        <asp:TextBox ID="TB_TarikhMohon" runat="server"
                                            Text='<%# Bind("TarikhMohon", "{0:yyyy-MM-dd}") %>' TextMode="Date" CssClass="form-control" />
                                        <asp:RequiredFieldValidator ID="RequiredFieldValidator5" runat="server" CssClass="cssRequiredField"
                                            ControlToValidate="TB_TarikhMohon" ErrorMessage="Sila Pilih Tarikh" ForeColor="Red" ValidationGroup="insertForm" Display="Dynamic"></asp:RequiredFieldValidator>
                                    </div>
                                </div>

                                <div class="col-md-9">
                                    <div class="form-group">
                                        <label class="form-label-custom">Jenis Lesen / Permit <span class="text-danger">*</span></label>
                                        <asp:DropDownList ID="ddlItems" runat="server" DataSourceID="SqlDataSource1" CssClass="form-control select2"
                                            DataTextField="JenisLesen_Description" DataValueField="JenisLesen_ID" AutoPostBack="true"
                                            OnSelectedIndexChanged="ddlItems_SelectedIndexChanged" AppendDataBoundItems="true" CausesValidation="false">
                                        </asp:DropDownList>
                                        <asp:SqlDataSource runat="server" ID="SqlDataSource1" ConnectionString='<%$ ConnectionStrings:webcon_ConnectionStr %>'
                                        SelectCommand="select * from 
                                        (select NULL as JenisLesen_ID, '-- Sila Pilih --' as JenisLesen_Description
                                        union all
                                        select JenisLesen_ID, JenisLesen_Description from LESEN_JenisLesen 
                                        where JenisLesen_IsActive=1 and JenisLesen_Description not like '%DAN%'
                                        ) as tbl1 order by JenisLesen_Description ">
                                        </asp:SqlDataSource>
                                    </div>

                                    <div class="tag-container d-flex flex-wrap gap-2 mt-2">
                                        <asp:Repeater ID="rptSelectedItems" runat="server" OnItemCommand="rptSelectedItems_ItemCommand">
                                            <ItemTemplate>
                                                <div class="tag-pill">
                                                    <span><%# Eval("ItemText") %></span>
                                                    <asp:LinkButton ID="btnRemove" runat="server" 
                                                        CommandName="Remove" 
                                                        CommandArgument='<%# Eval("ItemValue") %>' 
                                                        CssClass="btn-remove-tag"
                                                        ToolTip="Buang jenis lesen"
                                                        CausesValidation="false">&times;</asp:LinkButton>
                                                </div>
                                            </ItemTemplate>
                                        </asp:Repeater>
                                    </div>
                                </div>
                            </div>

                            <%--# Perniagaan Berisiko dan tidak berisiko #--%>
                            <asp:Panel ID="pnlesen1" runat="server" Visible="False">
                                <div class="form-section-header">
                                    <i class="bi bi-shop"></i>
                                    <span>Maklumat Premis & Perniagaan</span>
                                </div>

                                <div class="row">
                                    <div class="col-md-6">
                                        <div class="form-group">
                                            <label class="form-label-custom">Nama Syarikat / Sediada <span class="text-danger">*</span></label>
                                            <asp:TextBox ID="TB_NamaSyarikat" runat="server"
                                                Text='<%# Bind("NamaSyarikat") %>' CssClass="form-control" />
                                            <asp:RequiredFieldValidator ID="RequiredFieldValidator8" runat="server" CssClass="cssRequiredField"
                                                ControlToValidate="TB_NamaSyarikat" ErrorMessage="Sila Isi Nama Syarikat" ForeColor="Red" ValidationGroup="insertForm" Display="Dynamic"></asp:RequiredFieldValidator>
                                        </div>
                                    </div>

                                    <div class="col-md-3">
                                        <div class="form-group">
                                            <label class="form-label-custom">No. Pendaftaran <span class="text-danger">*</span></label>
                                            <asp:TextBox ID="TB_NoPendaftaran" runat="server"
                                                Text='<%# Bind("NoPendaftaran") %>' CssClass="form-control" />
                                            <asp:RequiredFieldValidator ID="RequiredFieldValidator9" runat="server" CssClass="cssRequiredField"
                                                ControlToValidate="TB_NoPendaftaran" ErrorMessage="Sila Isi No. Pendaftaran" ForeColor="Red" ValidationGroup="insertForm" Display="Dynamic"></asp:RequiredFieldValidator>
                                        </div>
                                    </div>

                                    <div class="col-md-3">
                                        <div class="form-group">
                                            <label class="form-label-custom">No. Akaun Lesen</label>
                                            <asp:TextBox ID="TB_NoAkaun" runat="server"
                                                Text='<%# Bind("NoAkaun") %>' CssClass="form-control" />
                                        </div>
                                    </div>
                                </div>

                                <div class="row">
                                    <div class="col-md-6">
                                        <div class="form-group">
                                            <label class="form-label-custom">Alamat Premis / Sediada <span class="text-danger">*</span></label>
                                            <asp:TextBox ID="TB_AlamatPremis" runat="server"
                                                Text='<%# Bind("AlamatPremis") %>' TextMode="MultiLine" Rows="3" CssClass="form-control" />
                                            <asp:RequiredFieldValidator ID="RequiredFieldValidator10" runat="server" CssClass="cssRequiredField"
                                                ControlToValidate="TB_AlamatPremis" ErrorMessage="Sila Isi Alamat Premis" ForeColor="Red" ValidationGroup="insertForm" Display="Dynamic"></asp:RequiredFieldValidator>
                                        </div>
                                    </div>

                                    <div class="col-md-6">
                                        <div class="form-group">
                                            <label class="form-label-custom">Jenis Perniagaan / Sediada <span class="text-danger">*</span></label>
                                            <asp:TextBox ID="TB_JenisPerniagaan" runat="server"
                                                Text='<%# Bind("JenisPerniagaan") %>' CssClass="form-control" />
                                            <asp:RequiredFieldValidator ID="RequiredFieldValidator11" runat="server" CssClass="cssRequiredField"
                                                ControlToValidate="TB_JenisPerniagaan" ErrorMessage="Sila Isi Jenis Perniagaan" ForeColor="Red" ValidationGroup="insertForm" Display="Dynamic"></asp:RequiredFieldValidator>
                                        </div>
                                    </div>
                                </div>

                                <%--# Tukar Pemilik #--%>
                                <asp:Panel ID="pnlesen1b" runat="server" Visible="False">
                                    <div class="form-section-header">
                                        <i class="bi bi-person-gear"></i>
                                        <span>Maklumat Pertukaran Pemilik</span>
                                    </div>
                                    <div class="row">
                                        <div class="col-md-6">
                                            <div class="form-group">
                                                <label class="form-label-custom">Nama Pemilik Baru <span class="text-danger">*</span></label>
                                                <asp:TextBox ID="TB_PemilikBaru" runat="server"
                                                    Text='<%# Bind("PemilikBaru") %>' CssClass="form-control" />
                                                <asp:RequiredFieldValidator ID="RequiredFieldValidator12" runat="server" CssClass="cssRequiredField"
                                                    ControlToValidate="TB_PemilikBaru" ErrorMessage="Sila Isi Nama Pemilik Baru" ForeColor="Red" ValidationGroup="insertForm" Display="Dynamic"></asp:RequiredFieldValidator>
                                            </div>
                                        </div>
                                    </div>
                                </asp:Panel>

                                <%--# Batal #--%>
                                <asp:Panel ID="pnlbatal" runat="server" Visible="False">
                                    <div class="form-section-header danger-section">
                                        <i class="bi bi-calendar-x"></i>
                                        <span>Tarikh Pembatalan</span>
                                    </div>
                                    <div class="row">
                                        <div class="col-md-3">
                                            <div class="form-group">
                                                <label class="form-label-custom">Tarikh Batal</label>
                                                <asp:TextBox ID="TB_TarikhBatal" runat="server"
                                                    Text='<%# Bind("TarikhBatal", "{0:yyyy-MM-dd}") %>' TextMode="Date" CssClass="form-control" />
                                            </div>
                                        </div>
                                    </div>
                                </asp:Panel>

                                <%--# Tukar Alamat #--%>
                                <asp:Panel ID="pnlesen1c" runat="server" Visible="False">
                                    <div class="form-section-header">
                                        <i class="bi bi-geo-alt"></i>
                                        <span>Maklumat Pertukaran Alamat</span>
                                    </div>
                                    <div class="row">
                                        <div class="col-md-6">
                                            <div class="form-group">
                                                <asp:Label ID="Lbl_AlamatBaru" runat="server" Text="Alamat Baru" CssClass="form-label-custom" />
                                                <asp:TextBox ID="TB_AlamatBaru" runat="server"
                                                    Text='<%# Bind("AlamatBaru") %>' TextMode="MultiLine" Rows="3" CssClass="form-control" />
                                                <asp:RequiredFieldValidator ID="RequiredFieldValidator13" runat="server" CssClass="cssRequiredField"
                                                    ControlToValidate="TB_AlamatBaru" ErrorMessage="Sila Isi Alamat Baru" ForeColor="Red" ValidationGroup="insertForm" Display="Dynamic"></asp:RequiredFieldValidator>
                                            </div>
                                        </div>
                                    </div>
                                </asp:Panel>

                                <%--# Tambah Jenis Perniagaan #--%>
                                <asp:Panel ID="pnlesen1d" runat="server" Visible="False">
                                    <div class="form-section-header">
                                        <i class="bi bi-plus-square"></i>
                                        <span>Tambah Jenis Perniagaan</span>
                                    </div>
                                    <div class="row">
                                        <div class="col-md-6">
                                            <div class="form-group">
                                                <asp:Label ID="Lbl_JenisPerniagaanBaru" runat="server" Text="Jenis Perniagaan Tambahan" CssClass="form-label-custom" />
                                                <asp:TextBox ID="TB_JenisPerniagaanBaru" runat="server"
                                                    Text='<%# Bind("JenisPerniagaanBaru") %>' CssClass="form-control" />
                                                <asp:RequiredFieldValidator ID="RequiredFieldValidator14" runat="server" CssClass="cssRequiredField"
                                                    ControlToValidate="TB_JenisPerniagaanBaru" ErrorMessage="Sila Isi Jenis Perniagaan Tambahan" ForeColor="Red" ValidationGroup="insertForm" Display="Dynamic"></asp:RequiredFieldValidator>
                                            </div>
                                        </div>
                                    </div>
                                </asp:Panel>

                                <%--# Tukar Nama Syarikat #--%>
                                <asp:Panel ID="pnlesen1e" runat="server" Visible="False">
                                    <div class="form-section-header">
                                        <i class="bi bi-pencil"></i>
                                        <span>Tukar Nama Syarikat</span>
                                    </div>
                                    <div class="row">
                                        <div class="col-md-6">
                                            <div class="form-group">
                                                <label class="form-label-custom">Nama Baru Syarikat <span class="text-danger">*</span></label>
                                                <asp:TextBox ID="TB_NamaBaruSyarikat" runat="server"
                                                    Text='<%# Bind("NamaBaruSyarikat") %>' CssClass="form-control" />
                                                <asp:RequiredFieldValidator ID="RequiredFieldValidator15" runat="server" CssClass="cssRequiredField"
                                                    ControlToValidate="TB_NamaBaruSyarikat" ErrorMessage="Sila Isi Nama Baru Syarikat" ForeColor="Red" ValidationGroup="insertForm" Display="Dynamic"></asp:RequiredFieldValidator>
                                            </div>
                                        </div>
                                    </div>
                                </asp:Panel>
                            </asp:Panel>

                            <%--# Banting #--%>
                            <asp:Panel ID="pnlesen6" runat="server" Visible="False">
                                <div class="form-section-header">
                                    <i class="bi bi-flag"></i>
                                    <span>Maklumat Banting / Sepanduk</span>
                                </div>

                                <div class="row">
                                    <div class="col-md-3">
                                        <div class="form-group">
                                            <label class="form-label-custom">Kategori <span class="text-danger">*</span></label>
                                            <asp:DropDownList ID="DDL_JenisBanting" Text='<%# Bind("JenisBanting") %>' runat="server" 
                                                CssClass="form-control select2">
                                                <asp:ListItem Value="">-- Sila Pilih --</asp:ListItem>
                                                <asp:ListItem Value="Banting">Banting</asp:ListItem>
                                                <asp:ListItem Value="Sepanduk">Sepanduk</asp:ListItem>
                                                <asp:ListItem Value="Sepanduk Besar">Sepanduk Besar</asp:ListItem>
                                            </asp:DropDownList>
                                            <asp:RequiredFieldValidator ID="RequiredFieldValidator42" runat="server" CssClass="cssRequiredField"
                                                ControlToValidate="DDL_JenisBanting" ErrorMessage="Sila Pilih Kategori" ForeColor="Red" ValidationGroup="insertForm" Display="Dynamic"></asp:RequiredFieldValidator>
                                        </div>
                                    </div>

                                    <div class="col-md-5">
                                        <div class="form-group">
                                            <label class="form-label-custom">Nama Syarikat Kontraktor Pemasang Iklan</label>
                                            <asp:TextBox ID="TB_KontraktorIklan" runat="server"
                                                Text='<%# Bind("KontraktorIklan") %>' CssClass="form-control" />
                                        </div>
                                    </div>

                                    <div class="col-md-4">
                                        <div class="form-group">
                                            <label class="form-label-custom">No. Telefon Syarikat Kontraktor</label>
                                            <asp:TextBox ID="TB_NoTelKontraktor" runat="server"
                                                Text='<%# Bind("NoTelKontraktor") %>' CssClass="form-control" />
                                        </div>
                                    </div>
                                </div>

                                <div class="row">
                                    <div class="col-md-3">
                                        <div class="form-group">
                                            <label class="form-label-custom">Ukuran (Kaki)</label>
                                            <asp:TextBox ID="TB_UkuranBanting" runat="server"
                                                Text='<%# Bind("UkuranBanting") %>' placeholder="Contoh: 5x10" CssClass="form-control" />
                                        </div>
                                    </div>

                                    <div class="col-md-3">
                                        <div class="form-group">
                                            <label class="form-label-custom">Bilangan Banting / Sepanduk</label>
                                            <asp:TextBox ID="TB_BilBanting" runat="server"
                                                Text='<%# Bind("BilBanting") %>' CssClass="form-control" />
                                        </div>
                                    </div>

                                    <div class="col-md-3">
                                        <div class="form-group">
                                            <label class="form-label-custom">Tarikh Mula Pemasangan</label>
                                            <asp:TextBox ID="TB_TarikhBanting1" runat="server"
                                                Text='<%# Bind("TarikhBanting1", "{0:yyyy-MM-dd}") %>' TextMode="Date" CssClass="form-control" />
                                        </div>
                                    </div>

                                    <div class="col-md-3">
                                        <div class="form-group">
                                            <label class="form-label-custom">Tarikh Akhir Pemasangan</label>
                                            <asp:TextBox ID="TB_TarikhBanting2" runat="server"
                                                Text='<%# Bind("TarikhBanting2", "{0:yyyy-MM-dd}") %>' TextMode="Date" CssClass="form-control" />
                                        </div>
                                    </div>
                                </div>

                                <div class="row">
                                    <div class="col-md-12">
                                        <div class="alert alert-info d-flex align-items-center py-2 px-3 mb-3 small">
                                            <i class="bi bi-info-circle-fill me-2 fs-6"></i>
                                            <div><strong>Peringatan:</strong> Penambahan senarai lokasi dan muat naik gambar banting hanya boleh dilakukan selepas maklumat permohonan disimpan.</div>
                                        </div>
                                    </div>
                                </div>

                                <div class="row">
                                    <div class="col-md-3">
                                        <div class="form-group">
                                            <label class="form-label-custom">Status Kelulusan DBP <span class="text-danger">*</span></label>
                                            <asp:DropDownList ID="DDL_StatusDBP" Text='<%# Bind("StatusBanting") %>' runat="server" 
                                                CssClass="form-control select2">
                                                <asp:ListItem Value="">-- Sila Pilih --</asp:ListItem>
                                                <asp:ListItem Value="1">Lulus</asp:ListItem>
                                                <asp:ListItem Value="2">Tidak Diluluskan</asp:ListItem>
                                            </asp:DropDownList>
                                            <asp:RequiredFieldValidator ID="RequiredFieldValidator7" runat="server" CssClass="cssRequiredField"
                                                ControlToValidate="DDL_StatusDBP" ErrorMessage="Sila Pilih Status DBP" ForeColor="Red" ValidationGroup="insertForm" Display="Dynamic"></asp:RequiredFieldValidator>
                                        </div>
                                    </div>

                                    <div class="col-md-3">
                                        <div class="form-group">
                                            <label class="form-label-custom">No. Pengesahan DBP <span class="text-danger">*</span></label>
                                            <asp:TextBox ID="TB_NoPengesahan" runat="server"
                                                Text='<%# Bind("NoPengesahanBanting") %>' CssClass="form-control" />
                                            <asp:RequiredFieldValidator ID="RequiredFieldValidator26" runat="server" CssClass="cssRequiredField"
                                                ControlToValidate="TB_NoPengesahan" ErrorMessage="Sila Isi No. Pengesahan" ForeColor="Red" ValidationGroup="insertForm" Display="Dynamic"></asp:RequiredFieldValidator>
                                        </div>
                                    </div>

                                    <div class="col-md-3">
                                        <div class="form-group">
                                            <label class="form-label-custom">Tarikh Mula Pengesahan <span class="text-danger">*</span></label>
                                            <asp:TextBox ID="TB_TarikhPengesahanBanting1" runat="server"
                                                Text='<%# Bind("TarikhPengesahanBanting1", "{0:yyyy-MM-dd}") %>' TextMode="Date" CssClass="form-control" />
                                            <asp:RequiredFieldValidator ID="RequiredFieldValidator30" runat="server" CssClass="cssRequiredField"
                                                ControlToValidate="TB_TarikhPengesahanBanting1" ErrorMessage="Sila Pilih Tarikh Mula" ForeColor="Red" ValidationGroup="insertForm" Display="Dynamic"></asp:RequiredFieldValidator>
                                        </div>
                                    </div>

                                    <div class="col-md-3">
                                        <div class="form-group">
                                            <label class="form-label-custom">Tarikh Akhir Pengesahan <span class="text-danger">*</span></label>
                                            <asp:TextBox ID="TB_TarikhPengesahanBanting2" runat="server"
                                                Text='<%# Bind("TarikhPengesahanBanting2", "{0:yyyy-MM-dd}") %>' TextMode="Date" CssClass="form-control" />
                                            <asp:RequiredFieldValidator ID="RequiredFieldValidator31" runat="server" CssClass="cssRequiredField"
                                                ControlToValidate="TB_TarikhPengesahanBanting2" ErrorMessage="Sila Pilih Tarikh Akhir" ForeColor="Red" ValidationGroup="insertForm" Display="Dynamic"></asp:RequiredFieldValidator>
                                        </div>
                                    </div>
                                </div>

                                <div class="row">
                                    <div class="col-md-3">
                                        <div class="form-group">
                                            <label class="form-label-custom">No. Resit <span class="text-danger">*</span></label>
                                            <asp:TextBox ID="TB_NoResit1" runat="server"
                                                Text='<%# Bind("NoResitBanting") %>' CssClass="form-control" />
                                            <asp:RequiredFieldValidator ID="RequiredFieldValidator39" runat="server" CssClass="cssRequiredField"
                                                ControlToValidate="TB_NoResit1" ErrorMessage="Sila Isi No. Resit" ForeColor="Red" ValidationGroup="insertForm" Display="Dynamic"></asp:RequiredFieldValidator>
                                        </div>
                                    </div>

                                    <div class="col-md-3">
                                        <div class="form-group">
                                            <label class="form-label-custom">No. Siri Stiker <span class="text-danger">*</span></label>
                                            <asp:TextBox ID="TB_NoSiriStiker" runat="server"
                                                Text='<%# Bind("NoSiriStiker") %>' CssClass="form-control" />
                                            <asp:RequiredFieldValidator ID="RequiredFieldValidator40" runat="server" CssClass="cssRequiredField"
                                                ControlToValidate="TB_NoSiriStiker" ErrorMessage="Sila Isi No. Siri Stiker" ForeColor="Red" ValidationGroup="insertForm" Display="Dynamic"></asp:RequiredFieldValidator>
                                        </div>
                                    </div>

                                    <div class="col-md-3">
                                        <div class="form-group">
                                            <label class="form-label-custom">Tarikh Resit</label>
                                            <asp:TextBox ID="TB_TarikhBanting3" runat="server"
                                                Text='<%# Bind("TarikhBanting3", "{0:yyyy-MM-dd}") %>' TextMode="Date" CssClass="form-control" />
                                        </div>
                                    </div>

                                    <div class="col-md-3">
                                        <div class="form-group">
                                            <label class="form-label-custom">Bilangan Pembaharuan <span class="text-danger">*</span></label>
                                            <asp:DropDownList ID="DDL_RenewBanting" Text='<%# Bind("RenewBanting") %>' runat="server" 
                                                CssClass="form-control select2">
                                                <asp:ListItem Value="">-- Sila Pilih --</asp:ListItem>
                                                <asp:ListItem Value="1">Kali Pertama</asp:ListItem>
                                                <asp:ListItem Value="2">Kali Kedua</asp:ListItem>
                                                <asp:ListItem Value="3">Kali Ketiga</asp:ListItem>
                                            </asp:DropDownList>
                                            <asp:RequiredFieldValidator ID="RequiredFieldValidator41" runat="server" CssClass="cssRequiredField"
                                                ControlToValidate="DDL_RenewBanting" ErrorMessage="Sila Pilih Pembaharuan" ForeColor="Red" ValidationGroup="insertForm" Display="Dynamic"></asp:RequiredFieldValidator>
                                        </div>
                                    </div>
                                </div>
                            </asp:Panel>

                            <%--# Papan iklan, Billboard #--%>
                            <asp:Panel ID="pnlesen1a" runat="server" Visible="False">
                                <div class="form-section-header">
                                    <i class="bi bi-badge-ad"></i>
                                    <span>Maklumat Papan Iklan</span>
                                </div>

                                <div class="row align-items-end">
                                    <div class="col-md-4">
                                        <div class="form-group">
                                            <label class="form-label-custom">Saiz Iklan (kaki)</label>
                                            <asp:TextBox ID="TB_SaizIklan1" placeholder="Contoh: 10x5" runat="server" CssClass="form-control" />
                                        </div>
                                    </div>

                                    <div class="col-md-4">
                                        <div class="form-group">
                                            <label class="form-label-custom">Iklan Bercahaya</label>
                                            <asp:DropDownList ID="DDL_Iklan1" runat="server" CssClass="form-control select2">
                                                <asp:ListItem Value="">-- Sila Pilih --</asp:ListItem>
                                                <asp:ListItem Value="Bercahaya">Ya</asp:ListItem>
                                                <asp:ListItem Value="Tidak Bercahaya">Tidak</asp:ListItem>
                                            </asp:DropDownList>
                                        </div>
                                    </div>

                                    <div class="col-md-4">
                                        <div class="form-group">
                                            <label class="form-label-custom">Bil. Unit</label>
                                            <div class="d-flex gap-2">
                                                <asp:TextBox ID="TB_UnitIklan1" runat="server" CssClass="form-control" />
                                                <asp:LinkButton ID="btnAddIklan" runat="server" CssClass="btn btn-primary d-inline-flex align-items-center text-nowrap" Text="Tambah" OnClick="btnAddIklan_Click" CausesValidation="false">
                                                    <i class="bi bi-plus-lg me-1"></i> Tambah
                                                </asp:LinkButton>
                                            </div>
                                        </div>
                                    </div>
                                </div>

                                <div class="row mt-2">
                                    <div class="col-md-12 col-lg-8">
                                        <asp:GridView ID="gvIklanList" runat="server" HeaderStyle-ForeColor="Black" CssClass="table table-bordered table-hover align-middle shadow-none" AutoGenerateColumns="False" 
                                            ShowHeaderWhenEmpty="true" EmptyDataText="Senarai kosong." OnRowDeleting="gvIklanList_RowDeleting">
                                            <Columns>
                                                <asp:BoundField DataField="SaizIklan" HeaderText="Saiz Iklan (kaki)" />
                                                <asp:BoundField DataField="Bercahaya" HeaderText="Bercahaya / Tidak" />
                                                <asp:BoundField DataField="Unit" HeaderText="Bil. Unit" />
                                                <asp:TemplateField ItemStyle-Width="60px" ItemStyle-CssClass="text-center">
                                                    <ItemTemplate>
                                                        <asp:LinkButton ID="btnRemove" runat="server"  
                                                            CommandName="Delete" CssClass="btn btn-outline-danger btn-sm" ToolTip="Padam" CausesValidation="false">
                                                            <i class="bi bi-trash"></i>
                                                        </asp:LinkButton>
                                                    </ItemTemplate>
                                                </asp:TemplateField>
                                            </Columns>
                                        </asp:GridView>
                                    </div>
                                </div>
                            </asp:Panel>

                            <%--#  Billboard #--%>
                            <asp:Panel ID="pnlbillboard" runat="server" Visible="False">
                                <div class="form-section-header">
                                    <i class="bi bi-display"></i>
                                    <span>Maklumat Billboard</span>
                                </div>

                                <div class="row">
                                    <div class="col-md-8">
                                        <div class="form-group">
                                            <label class="form-label-custom">Lokasi Billboard <span class="text-danger">*</span></label>
                                            <asp:TextBox ID="TB_BillboardLokasi" runat="server"
                                                Text='<%# Bind("BillboardLokasi") %>' TextMode="MultiLine" Rows="3" CssClass="form-control" />
                                            <asp:RequiredFieldValidator ID="RequiredFieldValidator20" runat="server" CssClass="cssRequiredField"
                                                ControlToValidate="TB_BillboardLokasi" ErrorMessage="Sila Isi Lokasi Billboard" ForeColor="Red" ValidationGroup="insertForm" Display="Dynamic"></asp:RequiredFieldValidator>
                                        </div>
                                    </div>
                                </div>
                            </asp:Panel>

                            <%--# Pasar Lambak #--%>
                            <asp:Panel ID="pnlesen2" runat="server" Visible="False">
                                <div class="form-section-header">
                                    <i class="bi bi-basket"></i>
                                    <span>Maklumat Pasar Lambak / Pagi / Malam</span>
                                </div>

                                <div class="row">
                                    <div class="col-md-6">
                                        <div class="form-group">
                                            <label class="form-label-custom">Lokasi Pasar #1 <span class="text-danger">*</span></label>
                                            <asp:TextBox ID="TB_LokasiPasar1" runat="server"
                                                Text='<%# Bind("LokasiPasar1") %>' TextMode="MultiLine" Rows="2" CssClass="form-control" />
                                            <asp:RequiredFieldValidator ID="RequiredFieldValidator16" runat="server" CssClass="cssRequiredField"
                                                ControlToValidate="TB_LokasiPasar1" ErrorMessage="Sila Isi Lokasi Pasar #1" ForeColor="Red" ValidationGroup="insertForm" Display="Dynamic"></asp:RequiredFieldValidator>
                                        </div>
                                    </div>

                                    <div class="col-md-6">
                                        <div class="form-group">
                                            <label class="form-label-custom">Lokasi Pasar #2</label>
                                            <asp:TextBox ID="TB_LokasiPasar2" runat="server"
                                                Text='<%# Bind("LokasiPasar2") %>' TextMode="MultiLine" Rows="2" CssClass="form-control" />
                                        </div>
                                    </div>
                                </div>

                                <div class="row">
                                    <div class="col-md-6">
                                        <div class="form-group">
                                            <label class="form-label-custom">Lokasi Pasar #3</label>
                                            <asp:TextBox ID="TB_LokasiPasar3" runat="server"
                                                Text='<%# Bind("LokasiPasar3") %>' TextMode="MultiLine" Rows="2" CssClass="form-control" />
                                        </div>
                                    </div>

                                    <div class="col-md-6">
                                        <div class="form-group">
                                            <label class="form-label-custom">Jenis Pasar <span class="text-danger">*</span></label>
                                            <asp:DropDownList ID="DDL_JenisPasar" Text='<%# Bind("JenisPasar") %>' runat="server" OnSelectedIndexChanged="DDL_JenisPasar_SelectedIndexChanged"
                                                CssClass="form-control select2" AutoPostBack="true" CausesValidation="false">
                                                <asp:ListItem Value="">-- Sila Pilih --</asp:ListItem>
                                                <asp:ListItem>Pasar Pagi</asp:ListItem>
                                                <asp:ListItem>Pasar Malam</asp:ListItem>
                                                <asp:ListItem>Pasar Lambak</asp:ListItem>
                                                <asp:ListItem>Pasar Sehari</asp:ListItem>
                                            </asp:DropDownList>
                                            <asp:RequiredFieldValidator ID="RequiredFieldValidator17" runat="server" CssClass="cssRequiredField"
                                                ControlToValidate="DDL_JenisPasar" ErrorMessage="Sila Pilih Jenis Pasar" ForeColor="Red" ValidationGroup="insertForm" Display="Dynamic"></asp:RequiredFieldValidator>
                                        </div>
                                    </div>
                                </div>

                                <div class="row">
                                    <div class="col-md-6">
                                        <div class="form-group">
                                            <label class="form-label-custom">Jenis Jualan <span class="text-danger">*</span></label>
                                            <asp:TextBox ID="TB_JenisPerniagaanPasar" runat="server"
                                                Text='<%# Bind("JenisPerniagaanPasar") %>' CssClass="form-control" />
                                            <asp:RequiredFieldValidator ID="RequiredFieldValidator18" runat="server" CssClass="cssRequiredField"
                                                ControlToValidate="TB_JenisPerniagaanPasar" ErrorMessage="Sila Isi Jenis Jualan" ForeColor="Red" ValidationGroup="insertForm" Display="Dynamic"></asp:RequiredFieldValidator>
                                        </div>
                                    </div>

                                    <div class="col-md-6">
                                        <div class="form-group">
                                            <label class="form-label-custom">Jumlah Petak / Tapak / Lot <span class="text-danger">*</span></label>
                                            <asp:TextBox ID="TB_JumlahPetak" runat="server"
                                                Text='<%# Bind("JumlahPetak") %>' CssClass="form-control" />
                                            <asp:RequiredFieldValidator ID="RequiredFieldValidator19" runat="server" CssClass="cssRequiredField"
                                                ControlToValidate="TB_JumlahPetak" ErrorMessage="Sila Isi Jumlah Petak" ForeColor="Red" ValidationGroup="insertForm" Display="Dynamic"></asp:RequiredFieldValidator>
                                        </div>
                                    </div>
                                </div>
                            </asp:Panel>

                            <%--# Anjing #--%>
                            <asp:Panel ID="pnlesen3" runat="server" Visible="False">
                                <div class="form-section-header">
                                    <i class="bi bi-shield-check"></i>
                                    <span>Maklumat Lesen Anjing</span>
                                </div>

                                <div class="row">
                                    <div class="col-md-6">
                                        <div class="form-group">
                                            <label class="form-label-custom">Alamat Lokasi <span class="text-danger">*</span></label>
                                            <asp:TextBox ID="TB_AnjingAlamat" runat="server"
                                                Text='<%# Bind("AnjingAlamat") %>' TextMode="MultiLine" Rows="2" CssClass="form-control" />
                                            <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" CssClass="cssRequiredField"
                                                ControlToValidate="TB_AnjingAlamat" ErrorMessage="Sila Isi Alamat Lokasi" ForeColor="Red" ValidationGroup="insertForm" Display="Dynamic"></asp:RequiredFieldValidator>
                                        </div>
                                    </div>

                                    <div class="col-md-6">
                                        <div class="form-group">
                                            <label class="form-label-custom">Jenis Premis <span class="text-danger">*</span></label>
                                            <asp:DropDownList ID="DDL_AnjingJenisPremis" Text='<%# Bind("AnjingJenisPremis") %>' CssClass="form-control select2" runat="server"
                                                DataSourceID="SqlDataSourceAnjingJenisPremis" DataTextField="name" DataValueField="id">
                                            </asp:DropDownList>
                                            <asp:SqlDataSource runat="server" ID="SqlDataSourceAnjingJenisPremis" ConnectionString='<%$ ConnectionStrings:webcon_ConnectionStr %>'
                                                SelectCommand="SELECT NULL AS id, '-- Sila Pilih --' AS name UNION ALL SELECT id, name 
                                                        FROM TBL_LOOKUPS WHERE lookupgrp_id = 10001 AND status = 1"></asp:SqlDataSource>
                                            <asp:RequiredFieldValidator ID="RequiredFieldValidator3" runat="server" CssClass="cssRequiredField"
                                                ControlToValidate="DDL_AnjingJenisPremis" ErrorMessage="Sila Pilih Jenis Premis" ForeColor="Red" ValidationGroup="insertForm" Display="Dynamic"></asp:RequiredFieldValidator>
                                        </div>
                                    </div>
                                </div>

                                <div class="row align-items-end">
                                    <div class="col-md-4 col-lg-3">
                                        <div class="form-group">
                                            <label class="form-label-custom">Jenis Baka</label>
                                            <asp:DropDownList ID="DDL_BakaAnjing1" CssClass="form-control select2" runat="server"
                                                DataSourceID="SqlDataSourceAnjingBaka1" DataTextField="name" DataValueField="id">
                                            </asp:DropDownList>
                                            <asp:SqlDataSource runat="server" ID="SqlDataSourceAnjingBaka1" ConnectionString='<%$ ConnectionStrings:webcon_ConnectionStr %>'
                                                SelectCommand="SELECT NULL AS id, '-- Sila Pilih --' AS name UNION ALL SELECT id, name 
                                                        FROM TBL_LOOKUPS WHERE lookupgrp_id = 10004 AND status = 1"></asp:SqlDataSource>
                                            <div id="pnlBakaLain1" class="mt-2 pnl-baka-lain" style="display:none;">
                                                <asp:TextBox ID="TB_BakaLain1" runat="server" CssClass="form-control" placeholder="Nyatakan Jenis Baka" MaxLength="100" oninput="this.value = this.value.replace(/[^a-zA-Z\s]/g, '');"></asp:TextBox>
                                            </div>
                                        </div>
                                    </div>

                                    <div class="col-md-4 col-lg-2">
                                        <div class="form-group">
                                            <label class="form-label-custom">Bil. Jantan</label>
                                            <asp:TextBox ID="TB_Jantan1" runat="server" TextMode="Number" CssClass="form-control" />
                                        </div>
                                    </div>

                                    <div class="col-md-4 col-lg-2">
                                        <div class="form-group">
                                            <label class="form-label-custom">Bil. Betina</label>
                                            <asp:TextBox ID="TB_Betina1" runat="server" TextMode="Number" CssClass="form-control" />
                                        </div>
                                    </div>

                                    <div class="col-md-6 col-lg-2">
                                        <div class="form-group">
                                            <label class="form-label-custom">Bil. Jantan Mandul</label>
                                            <asp:TextBox ID="TB_JantanMandul1" runat="server" TextMode="Number" CssClass="form-control" />
                                        </div>
                                    </div>

                                    <div class="col-md-6 col-lg-3">
                                        <div class="form-group">
                                            <label class="form-label-custom">Bil. Betina Mandul</label>
                                            <div class="d-flex gap-2">
                                                <asp:TextBox ID="TB_BetinaMandul1" runat="server" TextMode="Number" CssClass="form-control" />
                                                <asp:LinkButton ID="btnAddAnjing" runat="server" CssClass="btn btn-primary d-inline-flex align-items-center text-nowrap" Text="Tambah" OnClick="btnAddAnjing_Click" CausesValidation="false">
                                                    <i class="bi bi-plus-lg me-1"></i> Tambah
                                                </asp:LinkButton>
                                            </div>
                                        </div>
                                    </div>
                                </div>

                                <div class="row mt-2">
                                    <div class="col-md-12">
                                        <asp:GridView ID="gvAnjingList" runat="server" HeaderStyle-ForeColor="Black" CssClass="table table-bordered table-hover align-middle shadow-none" AutoGenerateColumns="False" 
                                            ShowHeaderWhenEmpty="true" EmptyDataText="Senarai kosong." OnRowDeleting="gvAnjingList_RowDeleting">
                                            <Columns>
                                                <asp:BoundField DataField="Baka" HeaderText="Baka Anjing" />
                                                <asp:BoundField DataField="Jantan" HeaderText="Bil. Jantan" />
                                                <asp:BoundField DataField="Betina" HeaderText="Bil. Betina" />
                                                <asp:BoundField DataField="JantanMandul" HeaderText="Bil. Jantan Mandul" />
                                                <asp:BoundField DataField="BetinaMandul" HeaderText="Bil. Betina Mandul" />
                                                <asp:TemplateField ItemStyle-Width="60px" ItemStyle-CssClass="text-center">
                                                    <ItemTemplate>
                                                        <asp:LinkButton ID="btnRemove" runat="server"  
                                                            CommandName="Delete" CssClass="btn btn-outline-danger btn-sm" ToolTip="Padam" CausesValidation="false">
                                                            <i class="bi bi-trash"></i>
                                                        </asp:LinkButton>
                                                    </ItemTemplate>
                                                </asp:TemplateField>
                                            </Columns>
                                        </asp:GridView>
                                    </div>
                                </div>
                            </asp:Panel>

                            <%--# Penjaja #--%>
                            <asp:Panel ID="pnlesen4" runat="server" Visible="False">
                                <div class="form-section-header">
                                    <i class="bi bi-truck"></i>
                                    <span>Maklumat Penjaja</span>
                                </div>

                                <div class="row">
                                    <div class="col-md-6">
                                        <div class="form-group">
                                            <label class="form-label-custom">Jenis Penjaja</label>
                                            <asp:DropDownList ID="DDL_JenisPenjaja" Text='<%# Bind("JenisPenjaja") %>' CssClass="form-control select2" runat="server"
                                                DataSourceID="SqlDataSourceJenisPenjaja" DataTextField="name" DataValueField="id">
                                            </asp:DropDownList>
                                            <asp:SqlDataSource runat="server" ID="SqlDataSourceJenisPenjaja" ConnectionString='<%$ ConnectionStrings:webcon_ConnectionStr %>'
                                                SelectCommand="SELECT NULL AS id, '-- Sila Pilih --' AS name UNION ALL SELECT id, name 
                                                        FROM TBL_LOOKUPS WHERE lookupgrp_id = 10006 AND status = 1"></asp:SqlDataSource>
                                        </div>
                                    </div>

                                    <div class="col-md-6">
                                        <div class="form-group">
                                            <label class="form-label-custom">Status Tanah</label>
                                            <asp:DropDownList ID="DDL_StatusTanahPenjaja" Text='<%# Bind("StatusTanahPenjaja") %>' CssClass="form-control select2" runat="server"
                                                DataSourceID="SqlDataSourceStatusTanahPenjaja" DataTextField="name" DataValueField="id">
                                            </asp:DropDownList>
                                            <asp:SqlDataSource runat="server" ID="SqlDataSourceStatusTanahPenjaja" ConnectionString='<%$ ConnectionStrings:webcon_ConnectionStr %>'
                                                SelectCommand="SELECT NULL AS id, '-- Sila Pilih --' AS name UNION ALL SELECT id, name 
                                                        FROM TBL_LOOKUPS WHERE lookupgrp_id = 10007 AND status = 1"></asp:SqlDataSource>
                                        </div>
                                    </div>
                                </div>

                                <div class="row">
                                    <div class="col-md-6">
                                        <div class="form-group">
                                            <label class="form-label-custom">Alamat Aktiviti Penjajaan <span class="text-danger">*</span></label>
                                            <asp:TextBox ID="TB_AlamatPenjajaan" runat="server"
                                                Text='<%# Bind("AlamatPenjajaan") %>' TextMode="MultiLine" Rows="2" CssClass="form-control" />
                                            <asp:RequiredFieldValidator ID="RequiredFieldValidator21" runat="server" CssClass="cssRequiredField"
                                                ControlToValidate="TB_AlamatPenjajaan" ErrorMessage="Sila Isi Alamat Aktiviti" ForeColor="Red" ValidationGroup="insertForm" Display="Dynamic"></asp:RequiredFieldValidator>
                                        </div>
                                    </div>

                                    <div class="col-md-6">
                                        <div class="form-group">
                                            <label class="form-label-custom">Jenis Jualan <span class="text-danger">*</span></label>
                                            <asp:TextBox ID="TB_JenisPerniagaanPenjaja" runat="server"
                                                Text='<%# Bind("JenisPerniagaanPenjaja") %>' CssClass="form-control" />
                                            <asp:RequiredFieldValidator ID="RequiredFieldValidator22" runat="server" CssClass="cssRequiredField"
                                                ControlToValidate="TB_JenisPerniagaanPenjaja" ErrorMessage="Sila Isi Jenis Jualan" ForeColor="Red" ValidationGroup="insertForm" Display="Dynamic"></asp:RequiredFieldValidator>
                                        </div>
                                    </div>
                                </div>

                                <div class="row">
                                    <div class="col-md-3">
                                        <div class="form-group">
                                            <label class="form-label-custom">Masa Mula Jualan <span class="text-danger">*</span></label>
                                            <asp:TextBox ID="TB_MasaPenjaja1" runat="server" TextMode="Time"
                                                Text='<%# Bind("MasaPenjaja1") %>' CssClass="form-control" />
                                            <asp:RequiredFieldValidator ID="RequiredFieldValidator4" runat="server" CssClass="cssRequiredField"
                                                ControlToValidate="TB_MasaPenjaja1" ErrorMessage="Sila Isi Masa Mula" ForeColor="Red" ValidationGroup="insertForm" Display="Dynamic"></asp:RequiredFieldValidator>
                                        </div>
                                    </div>

                                    <div class="col-md-3">
                                        <div class="form-group">
                                            <label class="form-label-custom">Masa Tamat Jualan <span class="text-danger">*</span></label>
                                            <asp:TextBox ID="TB_MasaPenjaja2" runat="server" TextMode="Time"
                                                Text='<%# Bind("MasaPenjaja2") %>' CssClass="form-control" />
                                            <asp:RequiredFieldValidator ID="RequiredFieldValidator6" runat="server" CssClass="cssRequiredField"
                                                ControlToValidate="TB_MasaPenjaja2" ErrorMessage="Sila Isi Masa Tamat" ForeColor="Red" ValidationGroup="insertForm" Display="Dynamic"></asp:RequiredFieldValidator>
                                        </div>
                                    </div>

                                    <div class="col-md-3">
                                        <div class="form-group">
                                            <label class="form-label-custom">Jenis Kenderaan (Penjaja Berkenderaan)</label>
                                            <asp:DropDownList ID="DDL_JenisKenderaanPenjaja" Text='<%# Bind("JenisKenderaanPenjaja") %>' CssClass="form-control select2" runat="server"
                                                DataSourceID="SqlDataSourceJenisKenderaanPenjaja" DataTextField="name" DataValueField="id">
                                            </asp:DropDownList>
                                            <asp:SqlDataSource runat="server" ID="SqlDataSourceJenisKenderaanPenjaja" ConnectionString='<%$ ConnectionStrings:webcon_ConnectionStr %>'
                                                SelectCommand="SELECT NULL AS id, '-- Sila Pilih --' AS name UNION ALL SELECT id, name 
                                                        FROM TBL_LOOKUPS WHERE lookupgrp_id = 10008 AND status = 1"></asp:SqlDataSource>
                                        </div>
                                    </div>

                                    <div class="col-md-3">
                                        <div class="form-group">
                                            <label class="form-label-custom">No. Pendaftaran Kenderaan</label>
                                            <asp:TextBox ID="TB_NoKenderaanPenjaja" runat="server" 
                                                Text='<%# Bind("NoKenderaanPenjaja") %>' CssClass="form-control" />
                                        </div>
                                    </div>
                                </div>
                            </asp:Panel>

                            <%--# Expo #--%>
                            <asp:Panel ID="pnlesen5" runat="server" Visible="False">
                                <div class="form-section-header">
                                    <i class="bi bi-calendar-event"></i>
                                    <span>Maklumat Acara / Program</span>
                                </div>

                                <div class="row">
                                    <div class="col-md-6">
                                        <div class="form-group">
                                            <label class="form-label-custom">Kategori Acara</label>
                                            <asp:DropDownList ID="DDL_KategoriEkspo" CssClass="form-control select2" style="width: 100%;" runat="server"
                                                DataSourceID="SqlDataSourceKategoriEkspo" DataTextField="name" DataValueField="id">
                                            </asp:DropDownList>
                                            <asp:SqlDataSource runat="server" ID="SqlDataSourceKategoriEkspo" ConnectionString='<%$ ConnectionStrings:webcon_ConnectionStr %>'
                                                SelectCommand="SELECT NULL AS id, '-- Sila Pilih --' AS name UNION ALL SELECT id, name FROM TBL_LOOKUPS WHERE lookupgrp_id = 10009 AND status = 1"></asp:SqlDataSource>
                                            <div id="pnlKategoriEkspoLain" runat="server" class="mt-2 pnl-kategori-ekspo-lain" style="display:none;">
                                                <asp:TextBox ID="TB_KategoriEkspoLain" runat="server" CssClass="form-control" placeholder="Nyatakan Kategori Acara" MaxLength="100"></asp:TextBox>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                                
                                <div class="row">
                                    <div class="col-md-6">
                                        <div class="form-group">
                                            <label class="form-label-custom">Nama Penganjur <span class="text-danger">*</span></label>
                                            <asp:TextBox ID="TB_PenganjurEkspo" runat="server"
                                                Text='<%# Bind("PenganjurEkspo") %>' CssClass="form-control" />
                                            <asp:RequiredFieldValidator ID="RequiredFieldValidator23" runat="server" CssClass="cssRequiredField"
                                                ControlToValidate="TB_PenganjurEkspo" ErrorMessage="Sila Isi Nama Penganjur" ForeColor="Red" ValidationGroup="insertForm" Display="Dynamic"></asp:RequiredFieldValidator>
                                        </div>
                                    </div>

                                    <div class="col-md-6">
                                        <div class="form-group">
                                            <label class="form-label-custom">Alamat Penganjur</label>
                                            <asp:TextBox ID="TB_AlamatPenganjurEkspo" runat="server"
                                                Text='<%# Bind("AlamatPenganjurEkspo") %>' TextMode="MultiLine" Rows="2" CssClass="form-control" />
                                        </div>
                                    </div>
                                </div>

                                <div class="row">
                                    <div class="col-md-6">
                                        <div class="form-group">
                                            <label class="form-label-custom">PIC Penganjur</label>
                                            <asp:TextBox ID="TB_PicEkspo" runat="server"
                                                Text='<%# Bind("PicEkspo") %>' CssClass="form-control" />
                                        </div>
                                    </div>

                                    <div class="col-md-6">
                                        <div class="form-group">
                                            <label class="form-label-custom">No. Telefon</label>
                                            <asp:TextBox ID="TB_NoTel" runat="server"
                                                Text='<%# Bind("NoTelEkspo") %>' CssClass="form-control" />
                                        </div>
                                    </div>
                                </div>

                                <div class="row">
                                    <div class="col-md-6">
                                        <div class="form-group">
                                            <label class="form-label-custom">Nama Aktiviti / Program <span class="text-danger">*</span></label>
                                            <asp:TextBox ID="TB_NamaEkspo" runat="server"
                                                Text='<%# Bind("NamaEkspo") %>' CssClass="form-control" />
                                            <asp:RequiredFieldValidator ID="RequiredFieldValidator24" runat="server" CssClass="cssRequiredField"
                                                ControlToValidate="TB_NamaEkspo" ErrorMessage="Sila Isi Nama Program" ForeColor="Red" ValidationGroup="insertForm" Display="Dynamic"></asp:RequiredFieldValidator>
                                        </div>
                                    </div>

                                    <div class="col-md-6">
                                        <div class="form-group">
                                            <label class="form-label-custom">Lokasi Program <span class="text-danger">*</span></label>
                                            <asp:TextBox ID="TB_LokasiEkspo" runat="server"
                                                Text='<%# Bind("LokasiEkspo") %>' TextMode="MultiLine" Rows="2" CssClass="form-control" />
                                            <asp:RequiredFieldValidator ID="RequiredFieldValidator25" runat="server" CssClass="cssRequiredField"
                                                ControlToValidate="TB_LokasiEkspo" ErrorMessage="Sila Isi Lokasi Program" ForeColor="Red" ValidationGroup="insertForm" Display="Dynamic"></asp:RequiredFieldValidator>
                                        </div>
                                    </div>
                                </div>

                                <div class="row">
                                    <div class="col-md-3">
                                        <div class="form-group">
                                            <label class="form-label-custom">Tarikh Mula <span class="text-danger">*</span></label>
                                            <asp:TextBox ID="TB_TarikhEkspo1" runat="server"
                                                Text='<%# Bind("TarikhEkspo1", "{0:yyyy-MM-dd}") %>' TextMode="Date" CssClass="form-control" />
                                            <asp:RequiredFieldValidator ID="RequiredFieldValidator27" runat="server" CssClass="cssRequiredField"
                                                ControlToValidate="TB_TarikhEkspo1" ErrorMessage="Sila Pilih Tarikh Mula" ForeColor="Red" ValidationGroup="insertForm" Display="Dynamic"></asp:RequiredFieldValidator>
                                        </div>
                                    </div>

                                    <div class="col-md-3">
                                        <div class="form-group">
                                            <label class="form-label-custom">Tarikh Tamat <span class="text-danger">*</span></label>
                                            <asp:TextBox ID="TB_TarikhEkspo2" runat="server"
                                                Text='<%# Bind("TarikhEkspo2", "{0:yyyy-MM-dd}") %>' TextMode="Date" CssClass="form-control" />
                                            <asp:RequiredFieldValidator ID="RequiredFieldValidator28" runat="server" CssClass="cssRequiredField"
                                                ControlToValidate="TB_TarikhEkspo2" ErrorMessage="Sila Pilih Tarikh Tamat" ForeColor="Red" ValidationGroup="insertForm" Display="Dynamic"></asp:RequiredFieldValidator>
                                        </div>
                                    </div>

                                    <div class="col-md-3">
                                        <div class="form-group">
                                            <label class="form-label-custom">Masa Mula</label>
                                            <asp:TextBox ID="TB_MasaEkspo1" runat="server"
                                                Text='<%# Bind("MasaEkspo1") %>' TextMode="Time" CssClass="form-control" />
                                        </div>
                                    </div>

                                    <div class="col-md-3">
                                        <div class="form-group">
                                            <label class="form-label-custom">Masa Tamat</label>
                                            <asp:TextBox ID="TB_MasaEkspo2" runat="server"
                                                Text='<%# Bind("MasaEkspo2") %>' TextMode="Time" CssClass="form-control" />
                                        </div>
                                    </div>
                                </div>

                                <div class="row">
                                    <div class="col-md-6">
                                        <div class="form-group">
                                            <label class="form-label-custom">Tentatif Program</label>
                                            <asp:TextBox ID="TB_TentatifEkspo" runat="server"
                                                Text='<%# Bind("TentatifEkspo") %>' TextMode="MultiLine" Rows="2" CssClass="form-control" />
                                        </div>
                                    </div>

                                    <div class="col-md-6">
                                        <div class="form-group">
                                            <label class="form-label-custom">Selebriti / Artis Terlibat</label>
                                            <asp:TextBox ID="TB_JemputanEkspo" runat="server"
                                                Text='<%# Bind("JemputanEkspo") %>' TextMode="MultiLine" Rows="2" CssClass="form-control" />
                                        </div>
                                    </div>
                                </div>

                                <div class="row">
                                    <div class="col-md-6">
                                        <div class="form-group">
                                            <label class="form-label-custom">Kontraktor Pembersihan</label>
                                            <asp:TextBox ID="TB_PembersihanEkspo" runat="server"
                                                Text='<%# Bind("PembersihanEkspo") %>' CssClass="form-control" />
                                        </div>
                                    </div>

                                    <div class="col-md-3">
                                        <div class="form-group">
                                            <label class="form-label-custom">Tarikh Pasang Khemah</label>
                                            <asp:TextBox ID="TB_TarikhKhemahEkspo1" runat="server" TextMode="Date"
                                                Text='<%# Bind("TarikhKhemahEkspo1", "{0:yyyy-MM-dd}") %>' CssClass="form-control" />
                                        </div>
                                    </div>

                                    <div class="col-md-3">
                                        <div class="form-group">
                                            <label class="form-label-custom">Tarikh Buka Khemah</label>
                                            <asp:TextBox ID="TB_TarikhKhemahEkspo2" runat="server" TextMode="Date"
                                                Text='<%# Bind("TarikhKhemahEkspo2", "{0:yyyy-MM-dd}") %>' CssClass="form-control" />
                                        </div>
                                    </div>
                                </div>
                            </asp:Panel>

                            <%--# Pentadbiran & Rujukan #--%>
                            <asp:Panel ID="pnlrujukan" runat="server" Visible="False">
                                <div class="form-section-header">
                                    <i class="bi bi-file-earmark-text"></i>
                                    <span>Maklumat Pentadbiran & Rujukan</span>
                                </div>

                                <div class="row">
                                    <div class="col-md-4">
                                        <div class="form-group">
                                            <label class="form-label-custom">No. Rujukan <span class="text-danger">*</span></label>
                                            <asp:TextBox ID="TB_Rujukan" runat="server"
                                                Text='<%# Bind("Rujukan") %>' CssClass="form-control" />
                                            <%--<asp:RequiredFieldValidator ID="RequiredFieldValidator29" runat="server" CssClass="cssRequiredField"
                                                ControlToValidate="TB_Rujukan" ErrorMessage="Sila Isi No. Rujukan" ForeColor="Red" ValidationGroup="insertForm" Display="Dynamic"></asp:RequiredFieldValidator>--%>
                                        </div>
                                    </div>

                                    <div class="col-md-4">
                                        <div class="form-group">
                                            <label class="form-label-custom">No. Akaun Cukai <span class="text-danger">*</span></label>
                                            <asp:TextBox ID="TB_NoAkaunCukai" runat="server"
                                                Text='<%# Bind("NoAkaunCukai") %>' CssClass="form-control" />
                                            <asp:RequiredFieldValidator ID="RequiredFieldValidator33" runat="server" CssClass="cssRequiredField"
                                                ControlToValidate="TB_NoAkaunCukai" ErrorMessage="Sila Isi No. Akaun Cukai" ForeColor="Red" ValidationGroup="insertForm" Display="Dynamic"></asp:RequiredFieldValidator>
                                        </div>
                                    </div>

                                    <div class="col-md-4">
                                        <div class="form-group">
                                            <label class="form-label-custom">Lokasi Fail</label>
                                            <asp:TextBox ID="TB_Remarks1" runat="server" TextMode="MultiLine" Rows="2"
                                                Text='<%# Bind("RemarksFail") %>' CssClass="form-control" />
                                        </div>
                                    </div>
                                </div>

                                <div class="row my-2 g-3">
                                    <div class="col-md-6 col-lg-3">
                                        <div class="checkbox-box">
                                            <asp:CheckBox ID="CB_24h" Checked='<%# Bind("Is24jam") %>' runat="server" OnCheckedChanged="CB_24h_CheckedChanged" AutoPostBack="true" CausesValidation="false" />
                                            <span class="text-danger fw-bold">Kelulusan 24 Jam?</span>
                                        </div>
                                    </div>

                                    <div class="col-md-6 col-lg-3">
                                        <div class="checkbox-box">
                                            <asp:CheckBox ID="CB_Berisiko" runat="server" OnCheckedChanged="CB_Berisiko_CheckedChanged" AutoPostBack="true" CausesValidation="false" />
                                            <span class="text-danger fw-bold">Lesen Berisiko?</span>
                                        </div>
                                    </div>

                                    <div class="col-md-6 col-lg-3" id="divKelulusanSementaraChk" runat="server" visible="false">
                                        <div class="checkbox-box">
                                            <asp:CheckBox ID="CB_KelulusanSementara" Checked='<%# Bind("IsKelulusanSementara") %>' runat="server" OnCheckedChanged="CB_KelulusanSementara_CheckedChanged" AutoPostBack="true" CausesValidation="false" />
                                            <span class="fw-bold text-primary">Kelulusan Sementara?</span>
                                        </div>
                                    </div>

                                    <div class="col-md-6 col-lg-3">
                                        <div class="checkbox-box">
                                            <asp:CheckBox ID="CB_Deposit" runat="server" OnCheckedChanged="CB_Deposit_CheckedChanged" AutoPostBack="true" CausesValidation="false" />
                                            <span class="fw-bold text-dark">Ada Deposit?</span>
                                        </div>
                                    </div>
                                </div>
                            </asp:Panel>

                            <%--# Deposit #--%>
                            <asp:Panel ID="pnldeposit" runat="server" Visible="False">
                                <div class="form-section-header">
                                    <i class="bi bi-cash-stack"></i>
                                    <span>Maklumat Deposit</span>
                                </div>

                                <div class="row">
                                    <div class="col-md-4">
                                        <div class="form-group">
                                            <label class="form-label-custom">Amaun Deposit (RM) <span class="text-danger">*</span></label>
                                            <asp:TextBox ID="TB_Depo" runat="server"
                                                Text='<%# Bind("DepositAmount") %>' TextMode="Number" placeholder="00.00" CssClass="form-control" />
                                            <asp:RequiredFieldValidator ID="RequiredFieldValidator34" runat="server" CssClass="cssRequiredField"
                                                ControlToValidate="TB_Depo" ErrorMessage="Sila Isi Amaun Deposit" ForeColor="Red" ValidationGroup="insertForm" Display="Dynamic"></asp:RequiredFieldValidator>
                                        </div>
                                    </div>

                                    <div class="col-md-4">
                                        <div class="form-group">
                                            <label class="form-label-custom">Tarikh Bayar Deposit</label>
                                            <asp:TextBox ID="TB_TarikhDepo" runat="server"
                                                Text='<%# Bind("DepositDate", "{0:yyyy-MM-dd}") %>' TextMode="Date" CssClass="form-control" />
                                        </div>
                                    </div>

                                    <div class="col-md-4">
                                        <div class="form-group">
                                            <label class="form-label-custom">No. Resit</label>
                                            <asp:TextBox ID="TB_NoResit" runat="server"
                                                Text='<%# Bind("DepositResitNo") %>' CssClass="form-control" />
                                        </div>
                                    </div>
                                </div>
                            </asp:Panel>

                            <asp:Panel ID="pnldeposit1" runat="server" Visible="False">
                                <div class="row">
                                    <div class="col-md-4">
                                        <div class="form-group">
                                            <label class="form-label-custom">Amaun Pemulangan Wang Amanah (RM)</label>
                                            <asp:TextBox ID="TB_DepoPulang" runat="server"
                                                Text='<%# Bind("DepositPulangAmount") %>' TextMode="Number" placeholder="00.00" CssClass="form-control" />
                                        </div>
                                    </div>
                                </div>
                            </asp:Panel>

                            <%--# Pembatalan #--%>
                            <asp:Panel ID="pnlbatal1" runat="server" Visible="false">
                                <div class="row my-2">
                                    <div class="col-md-6 col-lg-4">
                                        <div class="checkbox-box border-danger-subtle bg-danger-subtle">
                                            <asp:CheckBox ID="CB_IsBatal" Checked='<%# Bind("IsBatal") %>' runat="server" OnCheckedChanged="CB_IsBatal_CheckedChanged" AutoPostBack="true" CausesValidation="false" />
                                            <span class="fw-bold text-danger">Pembatalan Permit / Lesen?</span>
                                        </div>
                                    </div>
                                </div>
                            </asp:Panel>

                            <asp:Panel ID="pnlbatal2" runat="server" Visible="false">
                                <div class="form-section-header danger-section">
                                    <i class="bi bi-x-circle"></i>
                                    <span>Maklumat Pembatalan</span>
                                </div>

                                <div class="row">
                                    <div class="col-md-4">
                                        <div class="form-group">
                                            <label class="form-label-custom">Jenis Pembatalan <span class="text-danger">*</span></label>
                                            <asp:DropDownList ID="DDL_JenisBatal" runat="server" Text='<%# Bind("JenisBatal") %>' OnSelectedIndexChanged="DDL_JenisBatal_SelectedIndexChanged" AutoPostBack="true" CausesValidation="false"
                                                CssClass="form-control select2">
                                                <asp:ListItem Value="">-- Sila Pilih --</asp:ListItem>
                                                <asp:ListItem Value="1">Dengan Permohonan</asp:ListItem>
                                                <asp:ListItem Value="2">Tanpa Permohonan</asp:ListItem>
                                            </asp:DropDownList>
                                            <asp:RequiredFieldValidator ID="RequiredFieldValidator36" runat="server" CssClass="cssRequiredField"
                                                ControlToValidate="DDL_JenisBatal" ErrorMessage="Sila Pilih Jenis Pembatalan" ForeColor="Red" ValidationGroup="insertForm" Display="Dynamic"></asp:RequiredFieldValidator>
                                        </div>
                                    </div>

                                    <div class="col-md-4">
                                        <div class="form-group">
                                            <asp:Panel ID="pnlbatal3" runat="server" Visible="false">
                                                <label class="form-label-custom">Sebab Pembatalan <span class="text-danger">*</span></label>
                                                <asp:DropDownList ID="DDL_SebabBatal1" Text='<%# Bind("SebabBatalPerm") %>' CssClass="form-control select2" runat="server"
                                                    DataSourceID="SqlDataSourceSebab1" DataTextField="name" DataValueField="id">
                                                </asp:DropDownList>
                                                <asp:SqlDataSource runat="server" ID="SqlDataSourceSebab1" ConnectionString='<%$ ConnectionStrings:webcon_ConnectionStr %>'
                                                    SelectCommand="SELECT NULL AS id, '-- Sila Pilih --' AS name UNION ALL SELECT id, name 
                                                        FROM TBL_LOOKUPS WHERE lookupgrp_id = 10002 AND status = 1"></asp:SqlDataSource>
                                                <asp:RequiredFieldValidator ID="RequiredFieldValidator38" runat="server" CssClass="cssRequiredField"
                                                    ControlToValidate="DDL_SebabBatal1" ErrorMessage="Sila Pilih Sebab Pembatalan" ForeColor="Red" ValidationGroup="insertForm" Display="Dynamic"></asp:RequiredFieldValidator>
                                            </asp:Panel>

                                            <asp:Panel ID="pnlbatal4" runat="server" Visible="false">
                                                <label class="form-label-custom">Sebab Pembatalan <span class="text-danger">*</span></label>
                                                <asp:DropDownList ID="DDL_SebabBatal2" Text='<%# Bind("SebabBatalTanpaPerm") %>' CssClass="form-control select2" runat="server"
                                                    DataSourceID="SqlDataSourceSebab2" DataTextField="name" DataValueField="id">
                                                </asp:DropDownList>
                                                <asp:SqlDataSource runat="server" ID="SqlDataSourceSebab2" ConnectionString='<%$ ConnectionStrings:webcon_ConnectionStr %>'
                                                    SelectCommand="SELECT NULL AS id, '-- Sila Pilih --' AS name UNION ALL SELECT id, name 
                                                        FROM TBL_LOOKUPS WHERE lookupgrp_id = 10003 AND status = 1"></asp:SqlDataSource>
                                                <asp:RequiredFieldValidator ID="RequiredFieldValidator37" runat="server" CssClass="cssRequiredField"
                                                    ControlToValidate="DDL_SebabBatal2" ErrorMessage="Sila Pilih Sebab Pembatalan" ForeColor="Red" ValidationGroup="insertForm" Display="Dynamic"></asp:RequiredFieldValidator>
                                            </asp:Panel>
                                        </div>
                                    </div>

                                    <div class="col-md-4">
                                        <div class="form-group">
                                            <label class="form-label-custom">Tindakan Pembatalan <span class="text-danger">*</span></label>
                                            <asp:DropDownList ID="DDL_TindakanBatal" Text='<%# Bind("TindakanBatal") %>' CssClass="form-control select2" runat="server"
                                                DataSourceID="SqlDataSourceTindakan" DataTextField="name" DataValueField="id">
                                            </asp:DropDownList>
                                            <asp:SqlDataSource runat="server" ID="SqlDataSourceTindakan" ConnectionString='<%$ ConnectionStrings:webcon_ConnectionStr %>'
                                                SelectCommand="SELECT NULL AS id, '-- Sila Pilih --' AS name UNION ALL SELECT id, name 
                                                    FROM TBL_LOOKUPS WHERE lookupgrp_id = 10005 AND status = 1"></asp:SqlDataSource>
                                            <asp:RequiredFieldValidator ID="RequiredFieldValidator35" runat="server" CssClass="cssRequiredField"
                                                ControlToValidate="DDL_TindakanBatal" ErrorMessage="Sila Pilih Tindakan Pembatalan" ForeColor="Red" ValidationGroup="insertForm" Display="Dynamic"></asp:RequiredFieldValidator>
                                        </div>
                                    </div>
                                </div>

                                <asp:Panel ID="pnlbatalTarikh" runat="server" CssClass="pnl-tarikh-batal" style="display:none;">
                                    <div class="row">
                                        <div class="col-md-4">
                                            <div class="form-group">
                                                <label class="form-label-custom">Tarikh</label>
                                                <asp:TextBox ID="TB_TarikhSebabBatal" runat="server"
                                                    Text='<%# Bind("TarikhSebabBatal", "{0:yyyy-MM-dd}") %>' TextMode="Date" CssClass="form-control" />
                                            </div>
                                        </div>
                                    </div>
                                </asp:Panel>

                                <asp:Panel ID="pnlbatal5" runat="server" Visible="false">
                                    <div class="row">
                                        <div class="col-md-12">
                                            <div class="form-group">
                                                <label class="form-label-custom">Catatan Pembatalan</label>
                                                <asp:TextBox ID="TB_Remarks2" runat="server" TextMode="MultiLine" Rows="2"
                                                    Text='<%# Bind("RemarksBatal") %>' CssClass="form-control" />
                                            </div>
                                        </div>
                                    </div>
                                </asp:Panel>
                            </asp:Panel>

                        </div>
                        <div class="card-footer d-flex flex-wrap gap-2 align-items-center">
                            <asp:LinkButton runat="server" CssClass="btn btn-primary" ValidationGroup="insertForm" Text="Simpan" CommandName="Insert" ID="LinkButton1" CausesValidation="True">
                                <i class="bi bi-save me-1"></i> Simpan
                            </asp:LinkButton>
                            <asp:LinkButton runat="server" Text="Kembali" ID="BackButton" CausesValidation="False" CssClass="btn btn-outline-secondary" OnClick="BackButton_Click">
                                <i class="bi bi-arrow-left me-1"></i> Kembali
                            </asp:LinkButton>
                        </div>
                    </div>
                </InsertItemTemplate>
                <ItemTemplate></ItemTemplate>
            </asp:FormView>

            <%-- =========================================================================
                 SECTION 2: Modal QR Code
                 ========================================================================= --%>
            <!-- Modal QR Code -->
            <%-- Modal Lihat Ulasan Agensi --%>
            <div class="modal fade" id="modalUlasanAgensi" tabindex="-1" role="dialog" aria-labelledby="modalUlasanAgensiLabel" aria-hidden="true">
                <div class="modal-dialog modal-dialog-centered" role="document">
                    <div class="modal-content">
                        <div class="modal-header d-flex justify-content-between align-items-center">
                            <h5 class="modal-title mb-0" id="modalUlasanAgensiLabel">
                                <i class="bi bi-chat-square-text"></i>
                                <span>Ulasan Semakan</span>
                            </h5>
                            <button type="button" class="btn-modal-close" data-bs-dismiss="modal" data-dismiss="modal" title="Tutup" aria-label="Tutup">
                                <i class="bi bi-x-lg"></i>
                            </button>
                        </div>
                        <div class="modal-body">
                            <div class="ulasan-wrap">
                                <div class="ulasan-meta">
                                    <div>
                                        <div class="ulasan-cap">Jabatan Agensi</div>
                                        <div class="ulasan-agensi" id="ulasanAgensiNama"></div>
                                    </div>
                                    <span id="ulasanStatusBadge" class="ulasan-badge"></span>
                                </div>
                                <div class="ulasan-block">
                                    <div class="ulasan-label"><i class="bi bi-person-check"></i>Ulasan Pengesah</div>
                                    <div class="ulasan-teks" id="ulasanTeksKb"></div>
                                </div>
                                <div class="ulasan-block peraku" id="ulasanBlokKj">
                                    <div class="ulasan-label"><i class="bi bi-person-badge"></i>Ulasan Peraku</div>
                                    <div class="ulasan-teks" id="ulasanTeksKj"></div>
                                </div>
                            </div>
                        </div>
                        <div class="modal-footer">
                            <button type="button" class="btn btn-ulasan-tutup" data-bs-dismiss="modal" data-dismiss="modal">Tutup</button>
                        </div>
                    </div>
                </div>
            </div>

            <div class="modal fade" id="modalQrCode" tabindex="-1" role="dialog" aria-hidden="true">
                <div class="modal-dialog modal-dialog-centered" role="document">
                    <div class="modal-content">
                        <div class="modal-header">
                            <h5 class="modal-title">QR Code</h5>
                                                                
                            
                        </div>
                        <div class="modal-body text-center" id="qrPrintArea">
                            <asp:Image runat="server" ID="imgQrCode" Visible="false" CssClass="img-fluid" Style="max-width: 250px;" />
                        </div>
                        <div class="modal-footer justify-content-center">
                            <button type="button" class="btn btn-primary" onclick="printQrOnly()">
                                <i class="fas fa-print"></i> Cetak
                            </button>
                            <button type="button" class="btn btn-secondary" onclick="closeQrModal()">Tutup</button>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Modal Surat Balasan Agensi -->
            <div class="modal fade" id="modalSuratBalasan" tabindex="-1" role="dialog" aria-labelledby="modalSuratBalasanLabel" aria-hidden="true">
                <div class="modal-dialog modal-dialog-centered modal-lg" role="document">
                    <div class="modal-content">
                        <div class="modal-header d-flex justify-content-between align-items-center">
                            <h5 class="modal-title mb-0" id="modalSuratBalasanLabel">
                                <i class="bi bi-file-earmark-check"></i>
                                <span>Surat Balasan Agensi</span>
                            </h5>
                            <button type="button" class="btn-modal-close" onclick="closeSuratBalasanModal()" title="Tutup" aria-label="Tutup">
                                <i class="bi bi-x-lg"></i>
                            </button>
                        </div>
                        <div class="modal-body">
                            <asp:HiddenField ID="hfSuratBalasanPid" runat="server" Value="" />
                            <asp:HiddenField ID="hfSuratBalasanAgensiId" runat="server" Value="" />
                            <asp:HiddenField ID="hfSuratBalasanAgensiName" runat="server" Value="" />

                            <!-- Info Agensi & Permohonan -->
                            <div class="surat-balasan-info-card">
                                <div class="d-flex align-items-center gap-2 flex-wrap">
                                    <span class="text-secondary small fw-semibold">Agensi:</span>
                                    <span class="badge badge-success" style="background-color: #10b981 !important; color: #fff !important; font-size: 0.82rem; padding: 5px 10px; border-radius: 6px;">
                                        <i class="bi bi-check-circle-fill me-1"></i>
                                        <asp:Label ID="lblModalSuratAgensiName" runat="server" Text="-"></asp:Label>
                                    </span>
                                </div>
                                <div class="text-muted small">
                                    <i class="bi bi-upc-scan text-primary me-1"></i>
                                    <asp:Label ID="lblModalSuratRujukan" runat="server" CssClass="fw-semibold text-dark" Text="-"></asp:Label>
                                </div>
                            </div>

                            <!-- Butang Tindakan: Lihat / Lihat & Cetak -->
                            <div class="surat-balasan-actions">
                                <asp:LinkButton ID="btnModalLihatSurat" runat="server" CssClass="btn btn-outline-primary fw-semibold d-inline-flex align-items-center justify-content-center gap-2 shadow-sm" OnClick="btnModalLihatSurat_Click" CausesValidation="false">
                                    <i class="bi bi-eye"></i>
                                    <span>Lihat</span>
                                </asp:LinkButton>
                                <asp:LinkButton ID="btnModalLihatCetakSurat" runat="server" CssClass="btn btn-primary fw-semibold d-inline-flex align-items-center justify-content-center gap-2 shadow-sm" OnClick="btnModalLihatCetakSurat_Click" CausesValidation="false">
                                    <i class="bi bi-printer"></i>
                                    <span>Lihat &amp; Cetak</span>
                                </asp:LinkButton>
                            </div>

                            <!-- Senarai Rekod Cetakan -->
                            <div class="form-section-header mt-0 mb-2 d-flex justify-content-between align-items-center flex-wrap gap-2">
                                <div class="d-flex align-items-center gap-2">
                                    <i class="bi bi-clock-history"></i>
                                    <span>Senarai Rekod Cetakan (Lihat &amp; Cetak)</span>
                                </div>
                                <span class="badge-clicks-pill">
                                    <%--<i class="bi bi-hand-index-thumb"></i>--%>
                                    <span>Jumlah Keseluruhan Klik:</span>
                                    <asp:Label ID="lblModalTotalClicksSummary" runat="server" Text="0"></asp:Label>
                                </span>
                            </div>

                            <div class="table-responsive surat-balasan-log-scroll">
                                <asp:GridView ID="gvSuratBalasanLog" runat="server"
                                    CssClass="table table-hover table-bordered custom-gridview align-middle mb-0"
                                    AutoGenerateColumns="False"
                                    ShowHeaderWhenEmpty="True"
                                    EmptyDataText="Tiada rekod cetakan lagi.">
                                    <Columns>
                                        <asp:TemplateField HeaderText="No." ItemStyle-Width="8%" ItemStyle-HorizontalAlign="Center">
                                            <ItemTemplate>
                                                <%# Container.DataItemIndex + 1 %>
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:TemplateField HeaderText="Nama Pengguna" ItemStyle-HorizontalAlign="Left">
                                            <ItemTemplate>
                                                <div class="d-flex align-items-center gap-2">
                                                    <i class="bi bi-person-circle text-primary"></i>
                                                    <span class="fw-semibold text-dark"><%# Eval("DisplayUserName") %></span>
                                                </div>
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:TemplateField HeaderText="Tarikh Dicetak" ItemStyle-Width="32%" ItemStyle-HorizontalAlign="Center">
                                            <ItemTemplate>
                                                <span class="text-secondary"><i class="bi bi-calendar3 me-1"></i><%# Eval("PrintedDt", "{0:dd/MM/yyyy hh:mm tt}") %></span>
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:TemplateField HeaderText="Jumlah Klik" ItemStyle-Width="20%" ItemStyle-HorizontalAlign="Center">
                                            <ItemTemplate>
                                                <span class="badge-clicks-pill"><%# Eval("TotalClicks") %></span>
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                    </Columns>
                                </asp:GridView>
                            </div>
                        </div>
                        <div class="modal-footer justify-content-end">
                            <%--<button type="button" class="btn btn-outline-secondary btn-sm px-3 fw-semibold" onclick="closeSuratBalasanModal()">
                                <i class="bi bi-x-lg me-1"></i>Tutup
                            </button>--%>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Modal QR Code Banting -->
            <div class="modal fade" id="modalBantingQrCode" tabindex="-1" role="dialog" aria-hidden="true">
                <div class="modal-dialog modal-dialog-centered" role="document">
                    <div class="modal-content">
                        <div class="modal-header">
                            <h5 class="modal-title font-weight-bold">
                                Kod QR Banting / Sepanduk
                            </h5>
                        </div>
                        <div class="modal-body text-center" id="bantingQrPrintArea">
                            <asp:Image runat="server" ID="imgBantingModalQr" Visible="false" CssClass="img-fluid" Style="max-width: 250px;" AlternateText="Kod QR Banting" />
                        </div>
                        <div class="modal-footer justify-content-center">
                            <button type="button" class="btn btn-primary" onclick="printBantingQrOnly()">
                                <i class="fas fa-print"></i>Cetak</button>
                            <button type="button" class="btn btn-secondary" onclick="closeBantingQrModal()">Tutup</button>
                        </div>
                    </div>
                </div>
            </div>

            <%-- =========================================================================
                 SECTION 3: SqlDataSourceForm (Insert / Update / Select)
                 ========================================================================= --%>
            <asp:SqlDataSource runat="server" ID="SqlDataSourceForm" ConnectionString='<%$ ConnectionStrings:webcon_ConnectionStr %>'
                InsertCommand="INSERT INTO LESEN_Permohonan(JenisLesenDescList, JenisLesenIdList, SaizIklanList, CahayaIklanList, UnitIklanList, LokasiList, 
                        BakaAnjingList, AnjingJantanList, AnjingBetinaList, AnjingJantanMandulList, AnjingBetinaMandulList,
                        Permohonan_PemohonID, TarikhMohon, JenisLesen_ID, StatusID, NamaSyarikat, NoPendaftaran, NoAkaun, AlamatPremis, JenisPerniagaan,
                        PemilikBaru, AlamatBaru, JenisPerniagaanBaru, NamaBaruSyarikat, BillboardLokasi, LokasiPasar1, LokasiPasar2, LokasiPasar3, JenisPasar,
                        JenisPerniagaanPasar, JumlahPetak, AnjingAlamat, AnjingJenisPremis, JenisPenjaja, StatusTanahPenjaja, AlamatPenjajaan, JenisPerniagaanPenjaja, MasaPenjaja1, MasaPenjaja2,
                        JenisKenderaanPenjaja, NoKenderaanPenjaja, TarikhBatal, PenganjurEkspo, AlamatPenganjurEkspo, PicEkspo, NoTelEkspo, NamaEkspo, LokasiEkspo, TarikhEkspo1, TarikhEkspo2, MasaEkspo1, MasaEkspo2, 
                        TentatifEkspo, JemputanEkspo, PembersihanEkspo, TarikhKhemahEkspo1, TarikhKhemahEkspo2, KategoriEkspo, 
                        KontraktorIklan, NoTelKontraktor, UkuranBanting, BilBanting, TarikhBanting1, TarikhBanting2, StatusBanting, NoPengesahanBanting, TarikhPengesahanBanting1, TarikhPengesahanBanting2, NoResitBanting, NoSiriStiker, 
                        TarikhBanting3, RenewBanting, JenisBanting, 
                        Rujukan, NoAkaunCukai, DepositAmount, DepositDate, DepositResitNo, DepositPulangAmount, 
                        Is24jam, IsKelulusanSementara, Berisiko, IsBatal, JenisBatal, SebabBatalPerm, SebabBatalTanpaPerm, TarikhSebabBatal, RemarksBatal, TindakanBatal, IsPulang, IsSuratKelulusanFail, IsSuratPembatalanFail, IsSuratPemeriksaanFail, RemarksFail, CreatorID, CreatedDt, LastModID, LastModDt) 
                        VALUES (@JenisLesenDescList, @JenisLesenIdList, @SaizIklanList, @CahayaIklanList, @UnitIklanList, @LokasiList, 
                        @BakaAnjingList, @AnjingJantanList, @AnjingBetinaList, @AnjingJantanMandulList, @AnjingBetinaMandulList,
                        @Permohonan_PemohonID, @TarikhMohon, 0, 0, @NamaSyarikat, @NoPendaftaran, @NoAkaun, @AlamatPremis, @JenisPerniagaan, @PemilikBaru, @AlamatBaru,
                        @JenisPerniagaanBaru, @NamaBaruSyarikat, @BillboardLokasi, @LokasiPasar1, @LokasiPasar2, @LokasiPasar3, @JenisPasar, @JenisPerniagaanPasar,
                        @JumlahPetak, @AnjingAlamat, @AnjingJenisPremis, @JenisPenjaja, @StatusTanahPenjaja, @AlamatPenjajaan, @JenisPerniagaanPenjaja, @MasaPenjaja1, @MasaPenjaja2, @JenisKenderaanPenjaja, @NoKenderaanPenjaja,
                        @TarikhBatal, @PenganjurEkspo, @AlamatPenganjurEkspo, @PicEkspo, @NoTelEkspo, @NamaEkspo, @LokasiEkspo, @TarikhEkspo1, @TarikhEkspo2, @MasaEkspo1, @MasaEkspo2, 
                        @TentatifEkspo, @JemputanEkspo, @PembersihanEkspo, @TarikhKhemahEkspo1, @TarikhKhemahEkspo2, @KategoriEkspo, 
                        @KontraktorIklan, @NoTelKontraktor, @UkuranBanting, @BilBanting, @TarikhBanting1, @TarikhBanting2, @StatusBanting, @NoPengesahanBanting, @TarikhPengesahanBanting1, @TarikhPengesahanBanting2, @NoResitBanting, @NoSiriStiker, 
                        @TarikhBanting3, @RenewBanting, @JenisBanting,
                        @Rujukan, @NoAkaunCukai, @DepositAmount, @DepositDate, @DepositResitNo, @DepositPulangAmount, 
                        @Is24jam, ISNULL(@IsKelulusanSementara, 0), @Berisiko, @IsBatal, @JenisBatal, @SebabBatalPerm, @SebabBatalTanpaPerm, @TarikhSebabBatal, @RemarksBatal, @TindakanBatal, 0, 0, 0, 0, @RemarksFail, @CreatorId, GETDATE(), @CreatorId, GETDATE()); SELECT @Permohonan_ID = SCOPE_IDENTITY();"
                SelectCommand="SELECT * FROM LESEN_Permohonan WHERE Permohonan_ID = @Permohonan_ID"
                UpdateCommand="UPDATE LESEN_Permohonan SET JenisLesenDescList = @JenisLesenDescList, JenisLesenIdList = @JenisLesenIdList, SaizIklanList = @SaizIklanList, CahayaIklanList = @CahayaIklanList, UnitIklanList = @UnitIklanList, LokasiList = @LokasiList, 
                        BakaAnjingList = @BakaAnjingList, AnjingJantanList = @AnjingJantanList, AnjingBetinaList = @AnjingBetinaList, AnjingJantanMandulList = @AnjingJantanMandulList, AnjingBetinaMandulList = @AnjingBetinaMandulList, 
                        Permohonan_PemohonID = @Permohonan_PemohonID, TarikhMohon = @TarikhMohon, NamaSyarikat = @NamaSyarikat, NoPendaftaran = @NoPendaftaran, NoAkaun = @NoAkaun, AlamatPremis = @AlamatPremis, 
                        JenisPerniagaan = @JenisPerniagaan, PemilikBaru = @PemilikBaru, AlamatBaru = @AlamatBaru, JenisPerniagaanBaru = @JenisPerniagaanBaru, NamaBaruSyarikat = @NamaBaruSyarikat,  
                        BillboardLokasi = @BillboardLokasi, LokasiPasar1 = @LokasiPasar1, LokasiPasar2 = @LokasiPasar2, LokasiPasar3 = @LokasiPasar3,
                        JenisPasar = @JenisPasar, JenisPerniagaanPasar = @JenisPerniagaanPasar, JumlahPetak = @JumlahPetak, AnjingAlamat = @AnjingAlamat, AnjingJenisPremis = @AnjingJenisPremis, JenisPenjaja = @JenisPenjaja, StatusTanahPenjaja = @StatusTanahPenjaja,
                        AlamatPenjajaan = @AlamatPenjajaan, JenisPerniagaanPenjaja = @JenisPerniagaanPenjaja, MasaPenjaja1 = @MasaPenjaja1, MasaPenjaja2 = @MasaPenjaja2, JenisKenderaanPenjaja = @JenisKenderaanPenjaja, NoKenderaanPenjaja = @NoKenderaanPenjaja,
                        TarikhBatal = @TarikhBatal, PenganjurEkspo = @PenganjurEkspo, AlamatPenganjurEkspo = @AlamatPenganjurEkspo, PicEkspo = @PicEkspo, NoTelEkspo = @NoTelEkspo, NamaEkspo = @NamaEkspo, LokasiEkspo = @LokasiEkspo, 
                        TarikhEkspo1 = @TarikhEkspo1, TarikhEkspo2 = @TarikhEkspo2, MasaEkspo1 = @MasaEkspo1, MasaEkspo2 = @MasaEkspo2, TentatifEkspo = @TentatifEkspo, JemputanEkspo = @JemputanEkspo, PembersihanEkspo = @PembersihanEkspo, 
                        TarikhKhemahEkspo1 = @TarikhKhemahEkspo1, TarikhKhemahEkspo2 = @TarikhKhemahEkspo2, KategoriEkspo = @KategoriEkspo, 
                        KontraktorIklan = @KontraktorIklan, NoTelKontraktor = @NoTelKontraktor, UkuranBanting = @UkuranBanting, BilBanting = @BilBanting, TarikhBanting1 = @TarikhBanting1, TarikhBanting2 = @TarikhBanting2, StatusBanting = @StatusBanting, 
                        NoPengesahanBanting = @NoPengesahanBanting, TarikhPengesahanBanting1 = @TarikhPengesahanBanting1, TarikhPengesahanBanting2 = @TarikhPengesahanBanting2, NoResitBanting = @NoResitBanting, NoSiriStiker = @NoSiriStiker, 
                        TarikhBanting3 = @TarikhBanting3, RenewBanting = @RenewBanting, JenisBanting = @JenisBanting, 
                        Rujukan = @Rujukan, NoAkaunCukai = @NoAkaunCukai, DepositAmount = @DepositAmount, 
                        DepositDate = @DepositDate, DepositResitNo = @DepositResitNo, DepositPulangAmount = @DepositPulangAmount, Is24jam = @Is24jam, IsKelulusanSementara = ISNULL(@IsKelulusanSementara, 0), Berisiko = @Berisiko, IsBatal = @IsBatal, JenisBatal = @JenisBatal, SebabBatalPerm = @SebabBatalPerm, 
                        SebabBatalTanpaPerm = @SebabBatalTanpaPerm, TarikhSebabBatal = @TarikhSebabBatal, RemarksBatal = @RemarksBatal, TindakanBatal = @TindakanBatal, RemarksFail = @RemarksFail, LastModId = @LastModId, LastModDt = GETDATE() 
                        WHERE (Permohonan_ID = @Permohonan_ID)">
                <InsertParameters>
                    <asp:Parameter Name="JenisLesenDescList"></asp:Parameter>
                    <asp:Parameter Name="JenisLesenIdList"></asp:Parameter>
                    <asp:Parameter Name="SaizIklanList"></asp:Parameter>
                    <asp:Parameter Name="CahayaIklanList"></asp:Parameter>
                    <asp:Parameter Name="UnitIklanList"></asp:Parameter>
                    <asp:Parameter Name="LokasiList"></asp:Parameter>
                    <asp:Parameter Name="BakaAnjingList"></asp:Parameter>
                    <asp:Parameter Name="AnjingJantanList"></asp:Parameter>
                    <asp:Parameter Name="AnjingBetinaList"></asp:Parameter>
                    <asp:Parameter Name="AnjingJantanMandulList"></asp:Parameter>
                    <asp:Parameter Name="AnjingBetinaMandulList"></asp:Parameter>
                    <asp:Parameter Name="Permohonan_PemohonID"></asp:Parameter>
                    <asp:Parameter Name="TarikhMohon"></asp:Parameter>
                    <asp:Parameter Name="NamaSyarikat"></asp:Parameter>
                    <asp:Parameter Name="NoPendaftaran"></asp:Parameter>
                    <asp:Parameter Name="NoAkaun"></asp:Parameter>
                    <asp:Parameter Name="AlamatPremis"></asp:Parameter>
                    <asp:Parameter Name="JenisPerniagaan"></asp:Parameter>
                    <asp:Parameter Name="PemilikBaru"></asp:Parameter>
                    <asp:Parameter Name="AlamatBaru"></asp:Parameter>
                    <asp:Parameter Name="JenisPerniagaanBaru"></asp:Parameter>
                    <asp:Parameter Name="NamaBaruSyarikat"></asp:Parameter>
                    <asp:Parameter Name="BillboardLokasi"></asp:Parameter>
                    <asp:Parameter Name="LokasiPasar1"></asp:Parameter>
                    <asp:Parameter Name="LokasiPasar2"></asp:Parameter>
                    <asp:Parameter Name="LokasiPasar3"></asp:Parameter>
                    <asp:Parameter Name="JenisPasar"></asp:Parameter>
                    <asp:Parameter Name="JenisPerniagaanPasar"></asp:Parameter>
                    <asp:Parameter Name="JumlahPetak"></asp:Parameter>
                    <asp:Parameter Name="AnjingAlamat"></asp:Parameter>
                    <asp:Parameter Name="AnjingJenisPremis"></asp:Parameter>
                    <asp:Parameter Name="JenisPenjaja"></asp:Parameter>
                    <asp:Parameter Name="StatusTanahPenjaja"></asp:Parameter>
                    <asp:Parameter Name="AlamatPenjajaan"></asp:Parameter>
                    <asp:Parameter Name="JenisPerniagaanPenjaja"></asp:Parameter>
                    <asp:Parameter Name="MasaPenjaja1"></asp:Parameter>
                    <asp:Parameter Name="MasaPenjaja2"></asp:Parameter>
                    <asp:Parameter Name="JenisKenderaanPenjaja"></asp:Parameter>
                    <asp:Parameter Name="NoKenderaanPenjaja"></asp:Parameter>
                    <asp:Parameter Name="TarikhBatal"></asp:Parameter>
                    <asp:Parameter Name="PenganjurEkspo"></asp:Parameter>
                    <asp:Parameter Name="AlamatPenganjurEkspo"></asp:Parameter>
                    <asp:Parameter Name="PicEkspo"></asp:Parameter>
                    <asp:Parameter Name="NoTelEkspo"></asp:Parameter>
                    <asp:Parameter Name="NamaEkspo"></asp:Parameter>
                    <asp:Parameter Name="LokasiEkspo"></asp:Parameter>
                    <asp:Parameter Name="TarikhEkspo1"></asp:Parameter>
                    <asp:Parameter Name="TarikhEkspo2"></asp:Parameter>
                    <asp:Parameter Name="MasaEkspo1"></asp:Parameter>
                    <asp:Parameter Name="MasaEkspo2"></asp:Parameter>
                    <asp:Parameter Name="TentatifEkspo"></asp:Parameter>
                    <asp:Parameter Name="JemputanEkspo"></asp:Parameter>
                    <asp:Parameter Name="PembersihanEkspo"></asp:Parameter>
                    <asp:Parameter Name="TarikhKhemahEkspo1"></asp:Parameter>
                    <asp:Parameter Name="TarikhKhemahEkspo2"></asp:Parameter>
                    <asp:Parameter Name="KategoriEkspo"></asp:Parameter>
                    <asp:Parameter Name="KontraktorIklan"></asp:Parameter>
                    <asp:Parameter Name="NoTelKontraktor"></asp:Parameter>
                    <asp:Parameter Name="UkuranBanting"></asp:Parameter>
                    <asp:Parameter Name="BilBanting"></asp:Parameter>
                    <asp:Parameter Name="TarikhBanting1"></asp:Parameter>
                    <asp:Parameter Name="TarikhBanting2"></asp:Parameter>
                    <asp:Parameter Name="StatusBanting"></asp:Parameter>
                    <asp:Parameter Name="NoPengesahanBanting"></asp:Parameter>
                    <asp:Parameter Name="TarikhPengesahanBanting1"></asp:Parameter>
                    <asp:Parameter Name="TarikhPengesahanBanting2"></asp:Parameter>
                    <asp:Parameter Name="NoResitBanting"></asp:Parameter>
                    <asp:Parameter Name="NoSiriStiker"></asp:Parameter>
                    <asp:Parameter Name="TarikhBanting3"></asp:Parameter>
                    <asp:Parameter Name="RenewBanting"></asp:Parameter>
                    <asp:Parameter Name="JenisBanting"></asp:Parameter>
                    <asp:Parameter Name="Rujukan"></asp:Parameter>
                    <asp:Parameter Name="NoAkaunCukai"></asp:Parameter>
                    <asp:Parameter Name="DepositAmount"></asp:Parameter>
                    <asp:Parameter Name="DepositDate"></asp:Parameter>
                    <asp:Parameter Name="DepositResitNo"></asp:Parameter>
                    <asp:Parameter Name="DepositPulangAmount"></asp:Parameter>
                    <asp:Parameter Name="Is24jam"></asp:Parameter>
                                        <asp:Parameter Name="IsKelulusanSementara" Type="Boolean" DefaultValue="False"></asp:Parameter>
                    <asp:Parameter Name="Berisiko" Type="String" DefaultValue="T"></asp:Parameter>
                    <asp:Parameter Name="RemarksFail"></asp:Parameter>
                    <asp:Parameter Name="IsBatal"></asp:Parameter>
                    <asp:Parameter Name="JenisBatal"></asp:Parameter>
                    <asp:Parameter Name="SebabBatalPerm"></asp:Parameter>
                    <asp:Parameter Name="SebabBatalTanpaPerm"></asp:Parameter>
                    <asp:Parameter Name="TarikhSebabBatal"></asp:Parameter>
                    <asp:Parameter Name="RemarksBatal"></asp:Parameter>
                    <asp:Parameter Name="TindakanBatal"></asp:Parameter>
                    <asp:SessionParameter SessionField="sessionUserName" Name="CreatorID"></asp:SessionParameter>
                    <asp:Parameter Name="Permohonan_ID" Type="Int32" Direction="Output" />
                </InsertParameters>
                <SelectParameters>
                    <asp:ControlParameter ControlID="GridView1" PropertyName="SelectedValue" Name="Permohonan_ID"></asp:ControlParameter>
                </SelectParameters>
                <UpdateParameters>
                    <asp:Parameter Name="JenisLesenDescList"></asp:Parameter>
                    <asp:Parameter Name="JenisLesenIdList"></asp:Parameter>
                    <asp:Parameter Name="SaizIklanList"></asp:Parameter>
                    <asp:Parameter Name="CahayaIklanList"></asp:Parameter>
                    <asp:Parameter Name="UnitIklanList"></asp:Parameter>
                    <asp:Parameter Name="BakaAnjingList"></asp:Parameter>
                    <asp:Parameter Name="AnjingJantanList"></asp:Parameter>
                    <asp:Parameter Name="AnjingBetinaList"></asp:Parameter>
                    <asp:Parameter Name="AnjingJantanMandulList"></asp:Parameter>
                    <asp:Parameter Name="AnjingBetinaMandulList"></asp:Parameter>
                    <asp:Parameter Name="Permohonan_PemohonID"></asp:Parameter>
                    <asp:Parameter Name="TarikhMohon"></asp:Parameter>
                    <asp:Parameter Name="StatusID"></asp:Parameter>
                    <asp:Parameter Name="NamaSyarikat"></asp:Parameter>
                    <asp:Parameter Name="NoPendaftaran"></asp:Parameter>
                    <asp:Parameter Name="NoAkaun"></asp:Parameter>
                    <asp:Parameter Name="AlamatPremis"></asp:Parameter>
                    <asp:Parameter Name="JenisPerniagaan"></asp:Parameter>
                    <asp:Parameter Name="PemilikBaru"></asp:Parameter>
                    <asp:Parameter Name="AlamatBaru"></asp:Parameter>
                    <asp:Parameter Name="JenisPerniagaanBaru"></asp:Parameter>
                    <asp:Parameter Name="NamaBaruSyarikat"></asp:Parameter>
                    <asp:Parameter Name="BillboardLokasi"></asp:Parameter>
                    <asp:Parameter Name="LokasiPasar1"></asp:Parameter>
                    <asp:Parameter Name="LokasiPasar2"></asp:Parameter>
                    <asp:Parameter Name="LokasiPasar3"></asp:Parameter>
                    <asp:Parameter Name="JenisPasar"></asp:Parameter>
                    <asp:Parameter Name="JenisPerniagaanPasar"></asp:Parameter>
                    <asp:Parameter Name="JumlahPetak"></asp:Parameter>
                    <asp:Parameter Name="AnjingAlamat"></asp:Parameter>
                    <asp:Parameter Name="AnjingJenisPremis"></asp:Parameter>
                    <asp:Parameter Name="JenisPenjaja"></asp:Parameter>
                    <asp:Parameter Name="StatusTanahPenjaja"></asp:Parameter>
                    <asp:Parameter Name="AlamatPenjajaan"></asp:Parameter>
                    <asp:Parameter Name="JenisPerniagaanPenjaja"></asp:Parameter>
                    <asp:Parameter Name="MasaPenjaja1"></asp:Parameter>
                    <asp:Parameter Name="MasaPenjaja2"></asp:Parameter>
                    <asp:Parameter Name="JenisKenderaanPenjaja"></asp:Parameter>
                    <asp:Parameter Name="NoKenderaanPenjaja"></asp:Parameter>
                    <asp:Parameter Name="TarikhBatal"></asp:Parameter>
                    <asp:Parameter Name="PenganjurEkspo"></asp:Parameter>
                    <asp:Parameter Name="AlamatPenganjurEkspo"></asp:Parameter>
                    <asp:Parameter Name="PicEkspo"></asp:Parameter>
                    <asp:Parameter Name="NoTelEkspo"></asp:Parameter>
                    <asp:Parameter Name="NamaEkspo"></asp:Parameter>
                    <asp:Parameter Name="LokasiEkspo"></asp:Parameter>
                    <asp:Parameter Name="TarikhEkspo1"></asp:Parameter>
                    <asp:Parameter Name="TarikhEkspo2"></asp:Parameter>
                    <asp:Parameter Name="MasaEkspo1"></asp:Parameter>
                    <asp:Parameter Name="MasaEkspo2"></asp:Parameter>
                    <asp:Parameter Name="TentatifEkspo"></asp:Parameter>
                    <asp:Parameter Name="JemputanEkspo"></asp:Parameter>
                    <asp:Parameter Name="PembersihanEkspo"></asp:Parameter>
                    <asp:Parameter Name="TarikhKhemahEkspo1"></asp:Parameter>
                    <asp:Parameter Name="TarikhKhemahEkspo2"></asp:Parameter>
                    <asp:Parameter Name="KategoriEkspo"></asp:Parameter>
                    <asp:Parameter Name="KontraktorIklan"></asp:Parameter>
                    <asp:Parameter Name="NoTelKontraktor"></asp:Parameter>
                    <asp:Parameter Name="UkuranBanting"></asp:Parameter>
                    <asp:Parameter Name="BilBanting"></asp:Parameter>
                    <asp:Parameter Name="TarikhBanting1"></asp:Parameter>
                    <asp:Parameter Name="TarikhBanting2"></asp:Parameter>
                    <asp:Parameter Name="StatusBanting"></asp:Parameter>
                    <asp:Parameter Name="NoPengesahanBanting"></asp:Parameter>
                    <asp:Parameter Name="TarikhPengesahanBanting1"></asp:Parameter>
                    <asp:Parameter Name="TarikhPengesahanBanting2"></asp:Parameter>
                    <asp:Parameter Name="NoResitBanting"></asp:Parameter>
                    <asp:Parameter Name="NoSiriStiker"></asp:Parameter>
                    <asp:Parameter Name="TarikhBanting3"></asp:Parameter>
                    <asp:Parameter Name="RenewBanting"></asp:Parameter>
                    <asp:Parameter Name="JenisBanting"></asp:Parameter>
                    <asp:Parameter Name="Rujukan"></asp:Parameter>
                    <asp:Parameter Name="NoAkaunCukai"></asp:Parameter>
                    <asp:Parameter Name="DepositAmount"></asp:Parameter>
                    <asp:Parameter Name="DepositDate"></asp:Parameter>
                    <asp:Parameter Name="DepositResitNo"></asp:Parameter>
                    <asp:Parameter Name="DepositPulangAmount"></asp:Parameter>
                    <asp:Parameter Name="Is24jam"></asp:Parameter>
                                        <asp:Parameter Name="IsKelulusanSementara" Type="Boolean" DefaultValue="False"></asp:Parameter>
                    <asp:Parameter Name="Berisiko" Type="String" DefaultValue="T"></asp:Parameter>
                    <asp:Parameter Name="RemarksFail"></asp:Parameter>
                    <asp:Parameter Name="IsBatal"></asp:Parameter>
                    <asp:Parameter Name="JenisBatal"></asp:Parameter>
                    <asp:Parameter Name="SebabBatalPerm"></asp:Parameter>
                    <asp:Parameter Name="SebabBatalTanpaPerm"></asp:Parameter>
                    <asp:Parameter Name="TarikhSebabBatal"></asp:Parameter>
                    <asp:Parameter Name="RemarksBatal"></asp:Parameter>
                    <asp:Parameter Name="TindakanBatal"></asp:Parameter>
                    <asp:SessionParameter SessionField="sessionUserName" Name="LastModId"></asp:SessionParameter>
                    <asp:Parameter Name="Permohonan_ID"></asp:Parameter>
                </UpdateParameters>
            </asp:SqlDataSource>
            <br />

            <%-- =========================================================================
                 SECTION 4: Search Filter & Main GridView (whiteCard)
                 ========================================================================= --%>
            <div class="row" id="whiteCard" runat="server">
                <div class="col-12">
                    <div class="card card-primary">
                        <div class="card-header d-flex justify-content-between align-items-center">
                            <h3 class="card-title mb-0 font-weight-bold"><i class="bi bi-card-checklist me-2"></i>Senarai Permohonan</h3>
                            <div>
                                <asp:Button ID="ButtonAddAssignment" runat="server" Text="Permohonan Baru" CssClass="btn btn-light btn-sm fw-semibold shadow-sm" CausesValidation="false" />
                            </div>
                        </div>
                        <div class="card-body">

                            <%--# START FILTER - set SortExpression at GridView as PRName & add WHERE 1=1 at SqlDataSource - SelectCommand #--%>
                            <div class="row" id="panelFilter" runat="server">
                                <asp:HiddenField ID="hfFilterExpanded" runat="server" Value="0" />
                                <div class="col-12">
                                    <div class="form-section-header mt-0 mb-3 d-flex flex-wrap justify-content-between align-items-center gap-2">
                                        <div class="d-flex align-items-center gap-2">
                                            <i class="bi bi-funnel"></i>
                                            <span>Carian Maklumat</span>
                                        </div>
                                        <%--<div>
                                            <button type="button" class="btn btn-outline-primary btn-sm d-inline-flex align-items-center gap-2 shadow-sm" 
                                                data-bs-toggle="collapse" data-bs-target="#collapseFilterExtra" aria-expanded="false" aria-controls="collapseFilterExtra" id="btnToggleFilterExtra">
                                                <i class="bi bi-sliders2"></i>
                                                <span id="btnToggleFilterExtraText">Carian Tambahan</span>
                                                <span class="badge bg-primary text-white rounded-pill d-none" id="badgeActiveExtraCount">0</span>
                                                <i class="bi bi-chevron-down" id="iconFilterCollapse" style="transition: transform 0.25s ease;"></i>
                                            </button>
                                        </div>--%>
                                    </div>
                                </div>
                                <div class="col-md-12">
                                    <!-- ================= MAIN FILTERS (Not affected by collapse) ================= -->
                                    <div class="row">
                                        <!-- 1. Tarikh Mohon -->
                                        <div class="col-lg-3 col-md-6 col-12">
                                            <div class="form-group">
                                                <label class="form-label-custom">Tarikh Mohon</label>
                                                <asp:TextBox ID="TB_TarikhMohon" runat="server"
                                                    TextMode="Date" CssClass="form-control" />
                                            </div>
                                        </div>

                                        <!-- 2. No Rujukan -->
                                        <div class="col-lg-3 col-md-6 col-12">
                                            <div class="form-group">
                                                <label class="form-label-custom">No Rujukan</label>
                                                <asp:TextBox ID="txtNoRujukan" placeholder="No Rujukan" runat="server" CssClass="form-control"></asp:TextBox>
                                            </div>
                                        </div>

                                        <%-- Arkib: papar permohonan yang telah lulus sahaja (status ditapis keluar secara default) --%>
                                        <div class="form-check form-switch arkib-switch" runat="server" id="divArkibSwitch" title="Papar permohonan yang telah lulus sahaja">
                                            <asp:CheckBox ID="chkArkib" runat="server" AutoPostBack="true" Text="Arkib" CausesValidation="false"
                                                OnCheckedChanged="chkArkib_CheckedChanged" />
                                        </div>

                                        <!-- 3. Status Permohonan -->
                                        <div class="col-lg-3 col-md-6 col-12" runat="server" id="filterStatus">
                                            <div class="form-group">
                                                <label class="form-label-custom">Status Permohonan</label>
                                                <asp:DropDownList ID="DDL_Status" CssClass="form-control select2" runat="server" AutoPostBack="false"
                                                    DataSourceID="sdsStatus" DataTextField="Description" DataValueField="ApprStatusID">
                                                </asp:DropDownList>
                                                <asp:SqlDataSource runat="server" ID="sdsStatus" ConnectionString='<%$ ConnectionStrings:webcon_ConnectionStr %>'
                                                    SelectCommand="select * from
                                                    (select -1 as ApprStatusID, '-- Status --' as Description
                                                    union all
                                                    select ApprStatusID,  Description from ApprovalStatus where ApprStatusID NOT IN (9, 10)
                                                    ) as tbl1 order by ApprStatusID "></asp:SqlDataSource>
                                            </div>
                                        </div>

                                        <!-- 4. Dicipta Oleh -->
                                        <div class="col-lg-3 col-md-6 col-12" runat="server" id="filterCreatedBy">
                                            <div class="form-group">
                                                <label class="form-label-custom">Dicipta Oleh</label>
                                                <asp:DropDownList ID="DDL_CreatedBy" CssClass="form-control select2" runat="server" AutoPostBack="false"
                                                    DataSourceID="sdsCreatedBy" DataTextField="Users_Fullname" DataValueField="Users_Name">
                                                </asp:DropDownList>
                                                <asp:SqlDataSource runat="server" ID="sdsCreatedBy" ConnectionString='<%$ ConnectionStrings:webcon_ConnectionStr %>'
                                                    SelectCommand="select Users_Name, Users_Fullname from 
                                                (select '0' as Users_Name, '-- Semua Pengguna --' as Users_Fullname
                                                union all
                                                select Users_Name,  Users_Fullname from TBL_USERS where Users_Enabled=1 AND Users_Name NOT LIKE '%[^0-9]%'
								                                                        union all
								                                                        select @username AS Users_Name, @fullname AS Users_Fullname 
                                                ) as tbl1 group by Users_Name, Users_Fullname order by Users_Fullname ">
                                                    <SelectParameters>
                                                        <asp:SessionParameter Name="username" SessionField="sessionUserName" />
                                                        <asp:SessionParameter Name="fullname" SessionField="sessionFullname" />
                                                    </SelectParameters>
                                                </asp:SqlDataSource>
                                            </div>
                                        </div>
                                    </div>
                                    <!-- ================= END MAIN FILTERS ================= -->

                                    <!-- ================= COLLAPSIBLE FILTERS ================= -->
                                    <div class="collapse" id="collapseFilterExtra">
                                        <div class="p-3 mb-3 rounded-3 border shadow-sm" style="background-color: #f8fafc; border-color: #e2e8f0 !important;">
                                            <div class="d-flex align-items-center justify-content-between mb-3 pb-2 border-bottom">
                                                <span class="text-secondary small fw-bold text-uppercase d-inline-flex align-items-center gap-1">
                                                    <i class="bi bi-sliders text-primary"></i>Carian Tambahan
                                                </span>
                                                <button type="button" class="btn btn-link btn-sm text-decoration-none p-0 text-muted small" id="btnResetExtraOnly" title="Kosongkan carian tambahan sahaja">
                                                    <i class="bi bi-arrow-counterclockwise me-1"></i>Kosongkan Pilihan Ini
                                                </button>
                                            </div>

                                            <!-- 1. MAKLUMAT PEMOHON SECTION -->
                                            <div class="filter-section-pemohon mb-3">
                                                <div class="d-flex align-items-center justify-content-between mb-2">
                                                    <span class="fw-semibold text-dark small d-inline-flex align-items-center gap-2">
                                                        <i class="bi bi-person-vcard text-primary fs-6"></i>
                                                        <span>Maklumat Pemohon</span>
                                                    </span>
                                                    <span class="badge bg-primary-subtle text-primary border border-primary-subtle rounded-pill small d-none" id="badgePemohonActive">0 aktif</span>
                                                </div>

                                                <div class="row g-2">
                                                    <!-- 1. Pemohon (Nama) -->
                                                    <div class="col-lg-4 col-md-6 col-12" id="wrapPemohonNama">
                                                        <div class="form-group mb-0">
                                                            <label class="form-label-custom">Nama Pemohon</label>
                                                            <asp:DropDownList ID="DDL_Pemohon" CssClass="form-control select2" runat="server" AutoPostBack="false"
                                                                DataSourceID="sdsPemohon" DataTextField="Pemohon_Name" DataValueField="Pemohon_ID">
                                                            </asp:DropDownList>
                                                            <asp:SqlDataSource runat="server" ID="sdsPemohon" ConnectionString='<%$ ConnectionStrings:webcon_ConnectionStr %>'
                                                                SelectCommand="select * from 
                                                            (select 0 as Pemohon_ID, '-- Pemohon --' as Pemohon_Name
                                                            union all
                                                            select Pemohon_ID, Pemohon_Name from LESEN_Pemohon where Pemohon_IsActive=1
                                                            ) as tbl1 order by Pemohon_Name"></asp:SqlDataSource>
                                                        </div>
                                                    </div>

                                                    <!-- 2. No Kad Pengenalan / Pasport -->
                                                    <div class="col-lg-4 col-md-6 col-12" id="wrapPemohonIC">
                                                        <div class="form-group mb-0">
                                                            <label class="form-label-custom">No. Kad Pengenalan / Pasport</label>
                                                            <asp:TextBox ID="txtFilterPemohonIC" placeholder="No. KP / Pasport Pemohon" runat="server" CssClass="form-control"></asp:TextBox>
                                                        </div>
                                                    </div>

                                                    <!-- 3. No Telefon -->
                                                    <div class="col-lg-4 col-md-6 col-12" id="wrapPemohonTel">
                                                        <div class="form-group mb-0">
                                                            <label class="form-label-custom">No. Telefon / Bimbit</label>
                                                            <asp:TextBox ID="txtFilterPemohonTel" placeholder="No. Telefon / Bimbit" runat="server" CssClass="form-control"></asp:TextBox>
                                                        </div>
                                                    </div>

                                                    <!-- 4. Emel Pemohon -->
                                                    <div class="col-lg-4 col-md-6 col-12" id="wrapPemohonEmail">
                                                        <div class="form-group mb-0">
                                                            <label class="form-label-custom">Emel Pemohon</label>
                                                            <asp:TextBox ID="txtFilterPemohonEmail" placeholder="Emel Pemohon" runat="server" CssClass="form-control"></asp:TextBox>
                                                        </div>
                                                    </div>

                                                    <!-- 5. Syarikat -->
                                                    <div class="col-lg-4 col-md-6 col-12" id="wrapPemohonSyarikat">
                                                        <div class="form-group mb-0">
                                                            <label class="form-label-custom">Nama Syarikat</label>
                                                            <asp:TextBox ID="txtFilterSyarikat" placeholder="Nama Syarikat" runat="server" CssClass="form-control"></asp:TextBox>
                                                        </div>
                                                    </div>

                                                    <!-- 6. No Pendaftaran Syarikat (SSM) -->
                                                    <div class="col-lg-4 col-md-6 col-12" id="wrapPemohonSSM">
                                                        <div class="form-group mb-0">
                                                            <label class="form-label-custom">No. Pendaftaran Syarikat (SSM)</label>
                                                            <asp:TextBox ID="txtFilterNoPendaftaran" placeholder="No. Pendaftaran Syarikat" runat="server" CssClass="form-control"></asp:TextBox>
                                                        </div>
                                                    </div>
                                                </div>
                                            </div>

                                            <!-- ================= HR DIVIDER ================= -->
                                            <hr class="my-3 border-secondary-subtle" />

                                            <!-- 2. MAKLUMAT PERMOHONAN SECTION -->
                                            <div class="filter-section-permohonan">
                                                <div class="d-flex align-items-center justify-content-between mb-2">
                                                    <span class="fw-semibold text-dark small d-inline-flex align-items-center gap-2">
                                                        <i class="bi bi-file-earmark-text text-primary fs-6"></i>
                                                        <span>Maklumat Permohonan</span>
                                                    </span>
                                                    <span class="badge bg-primary-subtle text-primary border border-primary-subtle rounded-pill small d-none" id="badgePermohonanActive">0 aktif</span>
                                                </div>

                                                <div class="row g-2">
                                                    <!-- 1. Jenis Lesen / Permit -->
                                                    <div class="col-lg-3 col-md-6 col-12" id="wrapPermohonanJenisLesen">
                                                        <div class="form-group mb-0">
                                                            <label class="form-label-custom">Jenis Lesen / Permit</label>
                                                            <asp:ListBox ID="lstJenisLesen" runat="server" SelectionMode="Multiple"
                                                                CssClass="form-control select2"
                                                                DataSourceID="SqlDataSourceLesen" DataTextField="JenisLesen_Description" DataValueField="JenisLesen_Description"
                                                                data-placeholder="-- Pilih Jenis Lesen / Permit --">
                                                            </asp:ListBox>
                                                            <asp:HiddenField ID="hfSelectedJenisLesen" runat="server" Value="" />
                                                            <asp:HiddenField ID="hfFilterExpiredPermit" runat="server" Value="0" />
                                                            <asp:HiddenField ID="hfFilterExpiredLesenSementara" runat="server" Value="0" />
                                                            <asp:SqlDataSource runat="server" ID="SqlDataSourceLesen" ConnectionString='<%$ ConnectionStrings:webcon_ConnectionStr %>'
                                                                SelectCommand="SELECT JenisLesen_Description FROM LESEN_JenisLesen WHERE JenisLesen_IsActive=1 ORDER BY JenisLesen_Description">
                                                            </asp:SqlDataSource>
                                                        </div>
                                                    </div>

                                                    <!-- 2. Alamat Premis -->
                                                    <div class="col-lg-3 col-md-6 col-12" id="wrapPermohonanAlamat">
                                                        <div class="form-group mb-0">
                                                            <label class="form-label-custom">Alamat Premis / Lokasi</label>
                                                            <asp:TextBox ID="TB_Alamat" placeholder="Alamat Premis / Lokasi" runat="server" CssClass="form-control"></asp:TextBox>
                                                        </div>
                                                    </div>

                                                    <!-- 3. Jenis Perniagaan -->
                                                    <div class="col-lg-3 col-md-6 col-12" id="wrapPermohonanPerniagaan">
                                                        <div class="form-group mb-0">
                                                            <label class="form-label-custom">Jenis Perniagaan</label>
                                                            <asp:TextBox ID="txtFilterJenisPerniagaan" placeholder="Jenis Perniagaan" runat="server" CssClass="form-control"></asp:TextBox>
                                                        </div>
                                                    </div>

                                                    <!-- 4. No Akaun / Cukai -->
                                                    <div class="col-lg-3 col-md-6 col-12" id="wrapPermohonanAkaun">
                                                        <div class="form-group mb-0">
                                                            <label class="form-label-custom">No. Akaun / Cukai</label>
                                                            <asp:TextBox ID="txtFilterNoAkaun" placeholder="No. Akaun / No. Cukai" runat="server" CssClass="form-control"></asp:TextBox>
                                                        </div>
                                                    </div>

                                                    <!-- 5. Status Risiko -->
                                                    <div class="col-lg-3 col-md-6 col-12" runat="server" id="wrapPermohonanRisiko">
                                                        <div class="form-group mb-0">
                                                            <label class="form-label-custom">Status Risiko (24 Jam)</label>
                                                            <asp:DropDownList ID="DDL_Risiko" runat="server" AutoPostBack="false" CssClass="form-control select2">
                                                                <asp:ListItem Value="2">-- Risiko --</asp:ListItem>
                                                                <asp:ListItem Value="0">Berisiko</asp:ListItem>
                                                                <asp:ListItem Value="1">Tidak Berisiko</asp:ListItem>
                                                            </asp:DropDownList>
                                                        </div>
                                                    </div>

                                                    <!-- 6. Status Pembatalan -->
                                                    <div class="col-lg-3 col-md-6 col-12" runat="server" id="wrapPermohonanPembatalan">
                                                        <div class="form-group mb-0">
                                                            <label class="form-label-custom">Status Pembatalan</label>
                                                            <asp:DropDownList ID="DDL_Pembatalan" runat="server" AutoPostBack="false" CssClass="form-control select2">
                                                                <asp:ListItem Value="2">-- Pembatalan --</asp:ListItem>
                                                                <asp:ListItem Value="1">Ya</asp:ListItem>
                                                                <asp:ListItem Value="0">Tidak</asp:ListItem>
                                                            </asp:DropDownList>
                                                        </div>
                                                    </div>

                                                    <!-- 7. Tahun (tahun tarikh mohon) -->
                                                    <div class="col-lg-3 col-md-6 col-12" id="wrapPermohonanTahun">
                                                        <div class="form-group mb-0">
                                                            <label class="form-label-custom">Tahun</label>
                                                            <asp:DropDownList ID="DDL_Tahun" runat="server" AutoPostBack="false" CssClass="form-control select2"
                                                                DataSourceID="sdsTahun" DataTextField="TahunName" DataValueField="TahunValue">
                                                            </asp:DropDownList>
                                                            <asp:SqlDataSource runat="server" ID="sdsTahun" ConnectionString='<%$ ConnectionStrings:webcon_ConnectionStr %>'
                                                                SelectCommand="select 0 as TahunValue, '-- Tahun --' as TahunName, 9999 as SortKey
                                                                union all
                                                                select YEAR(TarikhMohon), CAST(YEAR(TarikhMohon) AS varchar(4)), YEAR(TarikhMohon)
                                                                from LESEN_Permohonan where TarikhMohon is not null group by YEAR(TarikhMohon)
                                                                order by SortKey desc"></asp:SqlDataSource>
                                                        </div>
                                                    </div>

                                                    <!-- 8. Tajuk Visual (Banting) -->
                                                    <div class="col-lg-3 col-md-6 col-12" id="wrapPermohonanTajukVisual">
                                                        <div class="form-group mb-0">
                                                            <label class="form-label-custom">Tajuk Visual (Banting)</label>
                                                            <asp:TextBox ID="txtFilterTajukVisual" placeholder="Tajuk Visual Banting" runat="server" CssClass="form-control"></asp:TextBox>
                                                        </div>
                                                    </div>

                                                    <!-- 9. Catatan Permohonan -->
                                                    <div class="col-lg-6 col-md-12 col-12" id="wrapPermohonanRemarks">
                                                        <div class="form-group mb-0">
                                                            <label class="form-label-custom">Catatan Permohonan</label>
                                                            <asp:TextBox ID="txtFilterRemarksFail" placeholder="Catatan Fail / Permohonan" runat="server" CssClass="form-control"></asp:TextBox>
                                                        </div>
                                                    </div>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                    <!-- ================= END COLLAPSIBLE FILTERS ================= -->

                                    <!-- ================= ACTION BUTTONS ROW ================= -->
                                    <div class="d-flex flex-wrap justify-content-between align-items-center gap-2 pt-1 pb-1">
                                        <div class="d-flex align-items-center gap-2">
                                            <button type="button" class="btn btn-outline-secondary btn-sm d-inline-flex align-items-center gap-1 shadow-sm" 
                                                data-bs-toggle="collapse" data-bs-target="#collapseFilterExtra" aria-expanded="false" aria-controls="collapseFilterExtra" id="btnToggleFilterBottom">
                                                <i class="bi bi-sliders2"></i>
                                                <span id="btnToggleFilterBottomText">Carian Tambahan</span>
                                                <span class="badge bg-primary text-white rounded-pill d-none ms-1" id="badgeActiveExtraCountBottom">0</span>
                                                <i class="bi bi-chevron-down ms-1" id="iconFilterCollapseBottom" style="transition: transform 0.25s ease;"></i>
                                            </button>
                                        </div>
                                        <div class="d-flex gap-2">
                                            <asp:Button ID="btnSearch" runat="server" CssClass="btn btn-primary px-4 fw-semibold shadow-sm" Text="Cari" CausesValidation="false" />
                                            <asp:Button ID="btnReset" CssClass="btn btn-outline-secondary px-3 fw-semibold shadow-sm" runat="server" Text="Reset" CausesValidation="false" />
                                        </div>
                                    </div>
                                    <!-- ================= END ACTION BUTTONS ROW ================= -->
                                </div>
                            </div>
                            <%--# END FILTER #--%>

                            <asp:Panel ID="pnlExpiredAlert" runat="server" Visible="false" CssClass="alert alert-warning border-start border-4 border-warning shadow-sm mt-3 mb-0 d-flex flex-wrap align-items-center justify-content-between gap-2">
                                <div class="d-flex align-items-center">
                                    <i class="bi bi-clock-history fs-4 text-warning me-3"></i>
                                    <div>
                                        <strong class="d-block text-dark">Permit Sementara Perniagaan - Tamat Tempoh</strong>
                                        <div class="small text-muted">Menunjukkan permit yang tamat tempoh dalam tempoh 2 minggu dari tarikh tamat (3 bulan selepas tarikh surat kelulusan).</div>
                                    </div>
                                </div>
                                <asp:LinkButton ID="btnResetExpiredFilter" runat="server" CssClass="btn btn-outline-secondary btn-sm text-nowrap" OnClick="btnResetExpiredFilter_Click" CausesValidation="false">
                                    <i class="bi bi-arrow-counterclockwise me-1"></i>Kembali ke Senarai Asal
                                </asp:LinkButton>
                            </asp:Panel>

                            <asp:Panel ID="pnlExpiredSementaraAlert" runat="server" Visible="false" CssClass="alert alert-warning border-start border-4 border-warning shadow-sm mt-3 mb-0 d-flex flex-wrap align-items-center justify-content-between gap-2">
                                <div class="d-flex align-items-center">
                                    <i class="bi bi-calendar-x fs-4 text-warning me-3"></i>
                                    <div>
                                        <strong class="d-block text-dark">Lesen Perniagaan Sementara - Tamat Tempoh</strong>
                                        <div class="small text-muted">Menunjukkan lesen sementara yang telah tamat tempoh dan memerlukan pembaharuan atau kemaskini tarikh dalam tab Kelulusan Sementara.</div>
                                    </div>
                                </div>
                                <asp:LinkButton ID="btnResetExpiredSementaraFilter" runat="server" CssClass="btn btn-outline-secondary btn-sm text-nowrap" OnClick="btnResetExpiredSementaraFilter_Click" CausesValidation="false">
                                    <i class="bi bi-arrow-counterclockwise me-1"></i>Kembali ke Senarai Asal
                                </asp:LinkButton>
                            </asp:Panel>

                            <div class="table-responsive mt-3">
                                <asp:GridView ID="GridView1" CssClass="table table-hover table-bordered custom-gridview align-middle" AllowPaging="True" PageSize="20"
                                    ShowHeaderWhenEmpty="True" EmptyDataText="Tiada Rekod Dijumpai" AllowSorting="True" runat="server" AutoGenerateColumns="False"
                                    DataKeyNames="Permohonan_ID, StatusID, IsBatal, JenisLesen_ID, IsPublish, Is24Jam, JenisLesenIdList, IsKelulusanSementara" DataSourceID="SqlDataSourceGrid">
                                    <PagerStyle CssClass="pagination-custom" HorizontalAlign="Right" />
                                    <Columns>
                                        <asp:BoundField DataField="Permohonan_ID" HeaderText="ID" SortExpression="Permohonan_ID" Visible="false"></asp:BoundField>
                                        <asp:BoundField DataField="RowNo" HeaderText="No" SortExpression="RowNo"></asp:BoundField>
                                        <asp:TemplateField HeaderText="Tarikh" SortExpression="TarikhMohon">
                                            <ItemTemplate>
                                                <div class="small text-muted">Mohon</div>
                                                <div class="text-nowrap"><%# Eval("TarikhMohon", "{0:dd/MM/yyyy}") %></div>
                                                <div class="small text-muted mt-1">Dikemaskini</div>
                                                <div class="text-nowrap"><%# If(IsDBNull(Eval("LastModDt")), "-", Eval("LastModDt", "{0:dd/MM/yyyy}")) %></div>
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:BoundField DataField="JenisLesenDescList" HeaderText="Jenis Lesen/Permit" SortExpression="JenisLesenDescList"></asp:BoundField>
                                        <asp:TemplateField>
                                            <HeaderTemplate>
                                                <span class="fw-bold">Pemohon</span>
                                            </HeaderTemplate>
                                            <ItemTemplate>
                                                <div class="fw-semibold text-dark"><asp:Label ID="lblNamaPemohon" runat="server" Text='<%# Eval("Pemohon_Name") %>'></asp:Label></div>
                                                <div class="text-primary small"><i class="bi bi-upc-scan me-1"></i><asp:Label ID="lblRujukan" runat="server" Text='<%# Eval("Rujukan") %>'></asp:Label></div>
                                                <div class="text-muted small"><i class="bi bi-building me-1"></i><asp:Label ID="lblNamaSyarikatOrAlamat" runat="server" Text='<%# If(Not String.IsNullOrEmpty(Eval("NamaBaruSyarikat")?.ToString()), Eval("NamaBaruSyarikat"), If(Not String.IsNullOrEmpty(Eval("NamaSyarikat")?.ToString()), Eval("NamaSyarikat"), Eval("DisplayAlamat"))) %>'></asp:Label></div>
                                                <div class="text-secondary small"><asp:Label ID="lblNamaAlamat" runat="server" Visible='<%# If(String.IsNullOrEmpty(Eval("NamaSyarikat")?.ToString()) And String.IsNullOrEmpty(Eval("NamaBaruSyarikat")?.ToString()), False, True) %>' 
                                                    Text='<%# Eval("DisplayAlamat") %>'></asp:Label></div>
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:TemplateField ShowHeader="True" HeaderText="Berisiko" SortExpression="Berisiko">
                                            <ItemTemplate>
                                                <span runat="server" class="badge badge-success" visible='<%# If(Eval("Berisiko") IsNot DBNull.Value AndAlso Eval("Berisiko").ToString() = "R", True, False) %>'>Ya</span>
                                                <span runat="server" class="badge badge-secondary" visible='<%# If(Eval("Berisiko") Is DBNull.Value OrElse Eval("Berisiko").ToString() <> "R", True, False) %>'>Tidak</span>
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:TemplateField ShowHeader="True" HeaderText="Pembatalan" SortExpression="IsBatal">
                                            <ItemTemplate>
                                                <span runat="server" class="badge badge-success" visible='<%# If(Eval("IsBatal"), True, False) %>'>Ya</span>
                                                <span runat="server" class="badge badge-secondary" visible='<%# If(Eval("IsBatal") = False, True, False) %>'>Tidak</span>
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:TemplateField ShowHeader="True" HeaderText="Surat Balasan" SortExpression="InvolvedAgensiInfo">
                                            <ItemTemplate>
                                                <asp:Repeater ID="rptAgensi" runat="server" DataSource='<%# GetAgensiList(Eval("InvolvedAgensiInfo"), Eval("Permohonan_ID")) %>' OnItemCommand="rptAgensi_ItemCommand">
                                                    <ItemTemplate>
                                                        <div class="mb-1">
                                                            <asp:LinkButton runat="server" 
                                                                ID="btnSuratAgensi"
                                                                Visible='<%# If(Eval("Status").ToString() = "completed", True, False) %>'
                                                                CssClass="badge badge-success text-decoration-none"
                                                                CommandName="SuratAgensi" 
                                                                CommandArgument='<%# Eval("CommandArg") %>'
                                                                Text='<%# Eval("Name") %>'
                                                                ToolTip='<%# Eval("TooltipText") %>'
                                                                style="display: inline-block;" />
                                                            <span runat="server" 
                                                                visible='<%# If(Eval("Status").ToString() = "in-progress", True, False) %>'
                                                                class="badge badge-warning"
                                                                title='<%# Eval("TooltipText") %>'
                                                                style="display: inline-block;"><%# Eval("Name") %></span>
                                                            <span runat="server" 
                                                                visible='<%# If(Eval("Status").ToString() = "pending", True, False) %>'
                                                                class="badge badge-secondary"
                                                                title='<%# Eval("TooltipText") %>'
                                                                style="display: inline-block;"><%# Eval("Name") %></span>
                                                        </div>
                                                    </ItemTemplate>
                                                </asp:Repeater>
                                                <span runat="server" class="badge badge-secondary" visible='<%# If(String.IsNullOrEmpty(Eval("InvolvedAgensiInfo")?.ToString()), True, False) %>'>Tiada</span>
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:BoundField DataField="Description" HeaderText="Status" SortExpression="Description"></asp:BoundField>
                                        <asp:TemplateField HeaderText="Catatan" SortExpression="RemarksFail">
                                            <ItemTemplate><span class="small" style="white-space: pre-line;"><%#: Eval("RemarksFail") %></span></ItemTemplate>
                                        </asp:TemplateField>

                                        <asp:TemplateField HeaderText="Maklumat Permohonan" HeaderStyle-Font-Size="10pt" HeaderStyle-Width="90%" ItemStyle-Width="90%">
                                            <ItemTemplate>
                                                <asp:Label ID="lblMobHdrTarikh" runat="server" Text="Tarikh Mohon :" Font-Bold="True" Font-Size="10pt"></asp:Label><br />
                                                <asp:Label ID="lblMobTarikh" runat="server" Text='<%# Eval("TarikhMohon", "{0:dd/MM/yyyy}") %>' Font-Size="10pt"></asp:Label><br />

                                                <asp:Label ID="lblMobHdrJenis" runat="server" Text="Jenis Lesen/Permit :" Font-Bold="True" Font-Size="10pt"></asp:Label><br />
                                                <asp:Label ID="lblMobJenis" runat="server" Text='<%# Eval("JenisLesenDescList") %>' Font-Size="10pt"></asp:Label><br />

                                                <asp:Label ID="lblMobHdrRujukan" runat="server" Text="No Rujukan :" Font-Bold="True" Font-Size="10pt"></asp:Label><br />
                                                <asp:Label ID="lblMobRujukan" runat="server" Text='<%# Eval("Rujukan") %>' Font-Size="10pt"></asp:Label><br />

                                                <asp:Label ID="lblMobHdrPemohon" runat="server" Text="Nama Pemohon :" Font-Bold="True" Font-Size="10pt"></asp:Label><br />
                                                <asp:Label ID="lblMobNamaPemohon" runat="server" Text='<%# Eval("Pemohon_Name") %>' Font-Size="10pt"></asp:Label><br />
                                                <asp:Label ID="lblMobNamaSyarikatOrAlamat" runat="server" Text='<%# If(Not String.IsNullOrEmpty(Eval("NamaBaruSyarikat")?.ToString()), Eval("NamaBaruSyarikat"), If(Not String.IsNullOrEmpty(Eval("NamaSyarikat")?.ToString()), Eval("NamaSyarikat"), Eval("DisplayAlamat"))) %>' Font-Size="10pt"></asp:Label><br />
                                                <asp:Label ID="lblMobNamaAlamat" runat="server" Visible='<%# If(String.IsNullOrEmpty(Eval("NamaSyarikat")?.ToString()) And String.IsNullOrEmpty(Eval("NamaBaruSyarikat")?.ToString()), False, True) %>' Text='<%# Eval("DisplayAlamat") + "<br />" %>' Font-Size="10pt"></asp:Label>

                                                <asp:Label ID="lblMobHdrRisiko" runat="server" Text="Berisiko :" Font-Bold="True" Font-Size="10pt"></asp:Label><br />
                                                <span runat="server" class="badge badge-success" visible='<%# If(Eval("Berisiko") IsNot DBNull.Value AndAlso Eval("Berisiko").ToString() = "R", True, False) %>'>Ya</span>
                                                <span runat="server" class="badge badge-secondary" visible='<%# If(Eval("Berisiko") Is DBNull.Value OrElse Eval("Berisiko").ToString() <> "R", True, False) %>'>Tidak</span><br />

                                                <asp:Label ID="lblMobHdrBatal" runat="server" Text="Pembatalan :" Font-Bold="True" Font-Size="10pt"></asp:Label><br />
                                                <span runat="server" class="badge badge-success" visible='<%# If(Eval("IsBatal"), True, False) %>'>Ya</span>
                                                <span runat="server" class="badge badge-secondary" visible='<%# If(Eval("IsBatal") = False, True, False) %>'>Tidak</span><br />

                                                <asp:Label ID="lblMobHdrSurat" runat="server" Text="Surat Balasan :" Font-Bold="True" Font-Size="10pt"></asp:Label><br />
                                                <asp:Repeater ID="rptAgensiMob" runat="server" DataSource='<%# GetAgensiList(Eval("InvolvedAgensiInfo"), Eval("Permohonan_ID")) %>' OnItemCommand="rptAgensi_ItemCommand">
                                                    <ItemTemplate>
                                                        <asp:LinkButton runat="server" 
                                                            ID="btnSuratAgensiMob"
                                                            Visible='<%# If(Eval("Status").ToString() = "completed", True, False) %>'
                                                            CssClass="badge badge-success"
                                                            CommandName="SuratAgensi" 
                                                            CommandArgument='<%# Eval("CommandArg") %>'
                                                            Text='<%# Eval("Name") %>'
                                                            ToolTip='<%# Eval("TooltipText") %>'
                                                            style="margin-right: 3px; margin-bottom: 2px; display: inline-block; text-decoration: none;" />
                                                        <span runat="server" 
                                                            visible='<%# If(Eval("Status").ToString() = "in-progress", True, False) %>'
                                                            class="badge badge-warning"
                                                            title='<%# Eval("TooltipText") %>'
                                                            style="margin-right: 3px; margin-bottom: 2px; display: inline-block;"><%# Eval("Name") %></span>
                                                        <span runat="server" 
                                                            visible='<%# If(Eval("Status").ToString() = "pending", True, False) %>'
                                                            class="badge badge-secondary"
                                                            title='<%# Eval("TooltipText") %>'
                                                            style="margin-right: 3px; margin-bottom: 2px; display: inline-block;"><%# Eval("Name") %></span>
                                                    </ItemTemplate>
                                                </asp:Repeater>
                                                <span runat="server" class="badge badge-secondary" visible='<%# If(String.IsNullOrEmpty(Eval("InvolvedAgensiInfo")?.ToString()), True, False) %>'>Tiada</span><br />

                                                <asp:Label ID="lblMobHdrStatus" runat="server" Text="Status :" Font-Bold="True" Font-Size="10pt"></asp:Label><br />
                                                <asp:Label ID="lblMobStatus" runat="server" Text='<%# Eval("Description") %>' Font-Size="10pt"></asp:Label><br />

                                                <asp:Label ID="lblMobHdrLastMod" runat="server" Text="Tarikh Dikemaskini :" Font-Bold="True" Font-Size="10pt"></asp:Label><br />
                                                <asp:Label ID="lblMobLastMod" runat="server" Text='<%# If(IsDBNull(Eval("LastModDt")), "-", Eval("LastModDt", "{0:dd/MM/yyyy}")) %>' Font-Size="10pt"></asp:Label><br />

                                                <asp:Label ID="lblMobHdrCatatan" runat="server" Text="Catatan :" Font-Bold="True" Font-Size="10pt"></asp:Label><br />
                                                <asp:Label ID="lblMobCatatan" runat="server" Text='<%# If(IsDBNull(Eval("RemarksFail")) OrElse String.IsNullOrEmpty(Eval("RemarksFail").ToString()), "-", Eval("RemarksFail")) %>' Font-Size="9pt" style="white-space: pre-line;"></asp:Label>
                                            </ItemTemplate>
                                            <ItemStyle HorizontalAlign="Left" />
                                        </asp:TemplateField>

                                        <asp:TemplateField ShowHeader="False">
                                            <ItemTemplate>
                                                <div class="d-flex flex-wrap gap-1 align-items-center justify-content-center">
                                                    <asp:LinkButton runat="server" CssClass="btn btn-primary btn-sm text-nowrap" CommandName="Select" CausesValidation="False" ID="LinkButton1" data-toggle="tooltip" data-placement="top" title="Lihat">
                                                        <i class="bi bi-eye me-1"></i>Lihat
                                                    </asp:LinkButton>
                                                    <asp:LinkButton runat="server" CssClass="btn btn-success btn-sm text-nowrap" CommandName="Hantar" CausesValidation="False" ID="LinkButton6" data-toggle="tooltip" data-placement="top" title="Hantar" Visible='<%# If(Eval("Description") = "Draf (Telah Disemak)", True, False) %>' OnClientClick="return confirm('Hantar ke jabatan agensi sekarang?');" CommandArgument='<%# Container.DataItemIndex %>'>
                                                        <i class="bi bi-send me-1"></i>Hantar
                                                    </asp:LinkButton> 
                                                    <asp:LinkButton runat="server" CssClass="btn btn-warning btn-sm text-nowrap" CommandName="SuratKelulusan" CausesValidation="False" ID="lbSuratKelulusan" data-toggle="tooltip" data-placement="top" title='<%# If(Eval("IsBatal") = False, "Surat Kelulusan", "Surat Pembatalan") %>' Visible='<%# If(Eval("StatusID") = 10 And Eval("JenisLesenIdList") <> "27", True, False) %>' CommandArgument='<%# Container.DataItemIndex %>'>
                                                        <i class="bi bi-file-earmark-text me-1"></i><%# If(Eval("IsBatal") = False, "Surat Kelulusan", "Surat Pembatalan") %>
                                                    </asp:LinkButton>
                                                    <asp:LinkButton runat="server" CssClass="btn btn-outline-danger btn-sm text-nowrap" CommandName="Delete" CausesValidation="False" ID="LinkButton2" OnClientClick="return confirm('Anda pasti untuk memadam rekod ini?');" data-toggle="tooltip" data-placement="top" title="Padam" Visible='<%# If(Eval("StatusID") < 1 And IsDBNull(Eval("SuratKelulusan1")) And Eval("IsSuratKelulusanFail") = False, True, False) %>'>
                                                        <i class="bi bi-trash me-1"></i>Padam
                                                    </asp:LinkButton>
                                                    <asp:LinkButton runat="server" CssClass="btn btn-danger btn-sm text-nowrap" CommandName="BatalProses" CausesValidation="False" ID="LinkButton5" OnClientClick="return confirm('Anda pasti untuk membatalkan proses ini?');" data-toggle="tooltip" data-placement="top" title="Batal" Visible='<%# If(Eval("StatusID") < 9 And (Eval("StatusID") > 0 Or (Eval("StatusID") >= 0 And Eval("IsBatal") = True And (IsDBNull(Eval("SuratKelulusan1")) = False Or Eval("IsSuratKelulusanFail") = True))), True, False) %>' CommandArgument='<%# Container.DataItemIndex %>'>
                                                        <i class="bi bi-x-circle me-1"></i>Batal
                                                    </asp:LinkButton>
                                                </div>
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                    </Columns>
                                </asp:GridView>
                            </div>

                            <asp:SqlDataSource runat="server" ID="SqlDataSourceGrid" ConnectionString='<%$ ConnectionStrings:webcon_ConnectionStr %>'
                                DeleteCommand="DELETE FROM LESEN_Permohonan WHERE Permohonan_ID = @Permohonan_ID"
                                SelectCommand="SELECT ROW_NUMBER() OVER(ORDER BY a.TarikhMohon desc) as RowNo, a.*, c.Pemohon_Name, 
                                        COALESCE(NULLIF(LTRIM(RTRIM(a.AlamatBaru)),''),NULLIF(LTRIM(RTRIM(a.AlamatPremis)),''),NULLIF(LTRIM(RTRIM(a.AlamatPenjajaan)),''),NULLIF(LTRIM(RTRIM(a.AnjingAlamat)),''),NULLIF(LTRIM(RTRIM(a.LokasiPasar1)),''),NULLIF(LTRIM(RTRIM(a.LokasiPasar2)),''),NULLIF(LTRIM(RTRIM(a.LokasiPasar3)),''),NULLIF(LTRIM(RTRIM(a.LokasiEkspo)),''),NULLIF(LTRIM(RTRIM(a.BillboardLokasi)),''),'') as DisplayAlamat, 
                                        CASE WHEN a.StatusID = 0 and a.IsBatal = 0 then ISNULL(d.Description + 
                                        (SELECT CASE WHEN MIN(ISNULL(reviewStatusID,0)) = 0 THEN ' (Belum Disemak)' 
                                        WHEN MIN(ISNULL(reviewStatusID,0)) = 1 THEN ' (Dalam Proses Semakan)'
                                        WHEN MIN(ISNULL(reviewStatusID,0)) = 2 THEN ' (Telah Disemak)'
                                        WHEN MIN(ISNULL(reviewStatusID,0)) = 3 THEN ' (Semakan Semula)' END
                                        AS stts 
                                        FROM LESEN_PermohonanAgensi WHERE Permohonan_ID = a.Permohonan_ID),'Draf') 
                                        WHEN a.StatusID = 0 and a.IsBatal = 1 then ISNULL(d.Description + 
                                        (SELECT CASE WHEN MIN(ISNULL(reviewStatusID,0)) = 0 THEN ' (Belum Disemak)' 
                                        WHEN MIN(ISNULL(reviewStatusID,0)) = 1 THEN ' (Dalam Proses Semakan)'
                                        WHEN MIN(ISNULL(reviewStatusID,0)) = 2 THEN ' (Telah Disemak)'
                                        WHEN MIN(ISNULL(reviewStatusID,0)) = 3 THEN ' (Semakan Semula)' END
                                        AS stts 
                                        FROM LESEN_PermohonanAgensiBatal WHERE Permohonan_ID = a.Permohonan_ID),'Draf')
                                        WHEN a.StatusID = 10 AND ISNULL(a.IsKelulusanSementara, 0) = 1 THEN 'Lulus Sementara' else d.Description END
                                        AS Description, 
                                        CASE WHEN a.Berisiko = 'R' THEN 0 ELSE 1 END AS IsNotRisk,
                                        (SELECT STRING_AGG(
                                            CONCAT(
                                                pa.JabatanAgensi_ID, ':', 
                                                CASE pa.JabatanAgensi_ID
                                                    WHEN 1 THEN 'Perlesenan'
                                                    WHEN 2 THEN 'Bank Negara'
                                                    WHEN 3 THEN 'Inspektorat'
                                                    WHEN 4 THEN 'Kesihatan'
                                                    WHEN 5 THEN 'Bomba'
                                                    WHEN 6 THEN 'Farmasi'
                                                    WHEN 7 THEN 'IT'
                                                    WHEN 8 THEN 'Kejuruteraan'
                                                    WHEN 9 THEN 'Kawalan Bangunan'
                                                    WHEN 10 THEN 'Perancang Bandar & Landskap'
                                                    WHEN 11 THEN 'Penguatkuasaan'
                                                    WHEN 12 THEN 'Pengurusan Harta'
                                                    WHEN 13 THEN 'PD Kluang'
                                                    WHEN 14 THEN 'Polis'
                                                    WHEN 15 THEN 'Kesihatan'
                                                    WHEN 16 THEN 'Bomba'
                                                    WHEN 17 THEN 'SWCorp'
                                                    WHEN 18 THEN 'Kebajikan Masyarakat'
                                                    WHEN 19 THEN 'Pendidikan'
                                                    WHEN 20 THEN 'Pelancongan'
                                                    ELSE ISNULL(ja.JabatanAgensi_Description, 'Agensi')
                                                END, ':',
                                                CASE 
                                                    WHEN pa.PengesahID IS NOT NULL THEN 'completed'
                                                    WHEN pa.ikAssign IS NOT NULL OR ISNULL(pa.IsLawatanTapakUlasan,0) = 1 OR ISNULL(pa.totalViews,0) > 0 THEN 'in-progress'
                                                    ELSE 'pending'
                                                END
                                            ), ';'
                                        ) WITHIN GROUP (ORDER BY pa.JabatanAgensi_ID)
                                        FROM (
                                            SELECT JabatanAgensi_ID, PengesahID, ikAssign, IsLawatanTapakUlasan, totalViews
                                            FROM LESEN_PermohonanAgensi WHERE Permohonan_ID = a.Permohonan_ID AND a.IsBatal = 0
                                            UNION ALL
                                            SELECT JabatanAgensi_ID, PengesahID, ikAssign, IsLawatanTapakUlasan, totalViews
                                            FROM LESEN_PermohonanAgensiBatal WHERE Permohonan_ID = a.Permohonan_ID AND a.IsBatal = 1
                                        ) pa
                                        LEFT JOIN LESEN_JabatanAgensi ja ON ja.JabatanAgensi_ID = pa.JabatanAgensi_ID
                                        ) AS InvolvedAgensiInfo
                                        FROM LESEN_Permohonan a 
                                        INNER JOIN LESEN_Pemohon c ON a.Permohonan_PemohonID = c.Pemohon_ID 
                                        INNER JOIN ApprovalStatus d ON a.StatusID = d.ApprStatusID 
                                        WHERE 1=1 AND a.JenisLesenIdList is not null AND a.IsRekodLama = 0 
                                        AND (@selectedLesen IS NULL OR @selectedLesen = '' OR @selectedLesen = '0' OR @selectedLesen = '%%'
                                            OR EXISTS (
                                                SELECT 1 FROM LESEN_JenisLesen jl 
                                                WHERE jl.JenisLesen_IsActive = 1 
                                                  AND CHARINDEX('|' + jl.JenisLesen_Description + '|', '|' + @selectedLesen + '|') > 0 
                                                  AND ISNULL(a.JenisLesenDescList,'') LIKE '%' + jl.JenisLesen_Description + '%'
                                            ))
                                        AND a.Permohonan_PemohonID = CASE WHEN @pemohonID = 0 THEN a.Permohonan_PemohonID ELSE @pemohonID END 
                                        AND (@namaSyarikat IS NULL OR @namaSyarikat = '' OR @namaSyarikat = '%%' OR ISNULL(a.NamaSyarikat,'') LIKE '%'+@namaSyarikat+'%' OR ISNULL(a.NamaBaruSyarikat,'') LIKE '%'+@namaSyarikat+'%')
                                        AND a.IsBatal = CASE WHEN @batalID = 2 THEN a.IsBatal ELSE @batalID END 
                                        AND (
                                            @risikoID = 2 
                                            OR (@risikoID = 0 AND (a.Berisiko = 'R' OR (a.Berisiko IS NULL AND a.Is24Jam = 0)))
                                            OR (@risikoID = 1 AND (a.Berisiko = 'T' OR (a.Berisiko IS NULL AND a.Is24Jam = 1)))
                                        )
                                        AND (@tahun = 0 OR YEAR(a.TarikhMohon) = @tahun)
                                        AND (@pid = 0 OR a.Permohonan_ID = @pid)   /* dibuka melalui ?pid= (cth. Lihat Maklumat Permohonan): hanya permohonan itu */
                                        AND (
                                            (@isExpiredPermit = 1 
                                                AND a.TarikhSuratKelulusan IS NOT NULL 
                                                AND a.IsBatal = 0
                                                AND (a.JenisLesen_ID = 30 OR (',' + ISNULL(a.JenisLesenIdList,'') + ',') LIKE '%,30,%' OR ISNULL(a.JenisLesenDescList,'') LIKE '%PERMIT SEMENTARA%')
                                                AND CAST(GETDATE() AS DATE) >= CAST(DATEADD(month, 3, a.TarikhSuratKelulusan) AS DATE)
                                                AND CAST(GETDATE() AS DATE) <= DATEADD(day, 14, CAST(DATEADD(month, 3, a.TarikhSuratKelulusan) AS DATE))
                                            )
                                            OR
                                            (@isExpiredLesenSementara = 1
                                                AND a.IsRekodLama = 0
                                                AND a.IsBatal = 0
                                                AND ISNULL(a.IsKelulusanSementara, 0) = 1
                                                AND EXISTS (
                                                    SELECT 1 FROM dbo.LESEN_KelulusanSementara ks 
                                                    WHERE ks.Permohonan_ID = a.Permohonan_ID
                                                )
                                                AND (
                                                    SELECT MAX(ks.TarikhTamat) 
                                                    FROM dbo.LESEN_KelulusanSementara ks 
                                                    WHERE ks.Permohonan_ID = a.Permohonan_ID
                                                ) <= CAST(GETDATE() AS DATE)
                                            )
                                            OR
                                            (@isExpiredPermit = 0 AND @isExpiredLesenSementara = 0
                                                AND (
                                                    @pid > 0   /* ?pid= : papar permohonan itu walau apa status / pencipta (penapis status, arkib & pencipta diabaikan) */
                                                    OR (
                                                        ((@arkib = 1 AND a.StatusID IN (9, 10) AND a.StatusID = CASE WHEN @statusID = -1 THEN a.StatusID ELSE @statusID END)
                                                         OR (@arkib = 0 AND a.StatusID NOT IN (9, 10) AND a.StatusID = CASE WHEN @statusID = -1 THEN a.StatusID ELSE @statusID END))
                                                        AND a.CreatorID = CASE WHEN @creatorID = '0' THEN a.CreatorID ELSE @creatorID END
                                                    )
                                                )
                                            )
                                        ) 
                                        AND (ISNULL(a.AlamatPremis,'') LIKE CASE WHEN @Alamat='' THEN ISNULL(a.AlamatPremis,'') ELSE '%'+@Alamat+'%' END
                                        OR ISNULL(a.AlamatBaru,'') LIKE CASE WHEN @Alamat='' THEN ISNULL(a.AlamatBaru,'') ELSE '%'+@Alamat+'%' END
                                        OR ISNULL(a.AnjingAlamat,'') LIKE CASE WHEN @Alamat='' THEN ISNULL(a.AnjingAlamat,'') ELSE '%'+@Alamat+'%' END
                                        OR ISNULL(a.AlamatPenjajaan,'') LIKE CASE WHEN @Alamat='' THEN ISNULL(a.AlamatPenjajaan,'') ELSE '%'+@Alamat+'%' END
                                        OR ISNULL(a.LokasiPasar1,'') LIKE CASE WHEN @Alamat='' THEN ISNULL(a.LokasiPasar1,'') ELSE '%'+@Alamat+'%' END
                                        OR ISNULL(a.LokasiPasar2,'') LIKE CASE WHEN @Alamat='' THEN ISNULL(a.LokasiPasar2,'') ELSE '%'+@Alamat+'%' END
                                        OR ISNULL(a.LokasiPasar3,'') LIKE CASE WHEN @Alamat='' THEN ISNULL(a.LokasiPasar3,'') ELSE '%'+@Alamat+'%' END) 
                                        /*AND a.AlamatBaru LIKE CASE WHEN @Alamat='' THEN a.AlamatBaru ELSE '%'+@Alamat+'%' END */
                                        /*AND a.AnjingAlamat LIKE CASE WHEN @Alamat='%%' THEN a.AnjingAlamat ELSE '%'+@Alamat+'%' END*/ 
                                        AND a.TarikhMohon LIKE '%'+@TarikhMohon+'%' 
                                        AND (@Rujukan = '' OR @Rujukan = '%%' OR ISNULL(a.Rujukan,'') LIKE '%'+@Rujukan+'%') 
                                        AND (@PemohonIC = '' OR @PemohonIC = '%%' OR ISNULL(c.Pemohon_ICNo,'') LIKE '%'+@PemohonIC+'%' OR ISNULL(c.Pemohon_PassportNo,'') LIKE '%'+@PemohonIC+'%') 
                                        AND (@PemohonTel = '' OR @PemohonTel = '%%' OR ISNULL(c.Pemohon_MobileNo,'') LIKE '%'+@PemohonTel+'%' OR ISNULL(c.Pemohon_TelNo,'') LIKE '%'+@PemohonTel+'%') 
                                        AND (@PemohonEmail = '' OR @PemohonEmail = '%%' OR ISNULL(c.Pemohon_Email,'') LIKE '%'+@PemohonEmail+'%') 
                                        AND (@NoPendaftaran = '' OR @NoPendaftaran = '%%' OR ISNULL(a.NoPendaftaran,'') LIKE '%'+@NoPendaftaran+'%') 
                                        AND (@JenisPerniagaan = '' OR @JenisPerniagaan = '%%' OR ISNULL(a.JenisPerniagaan,'') LIKE '%'+@JenisPerniagaan+'%' OR ISNULL(a.JenisPerniagaanBaru,'') LIKE '%'+@JenisPerniagaan+'%') 
                                        AND (@NoAkaun = '' OR @NoAkaun = '%%' OR ISNULL(a.NoAkaun,'') LIKE '%'+@NoAkaun+'%' OR ISNULL(a.NoAkaunCukai,'') LIKE '%'+@NoAkaun+'%') 
                                        AND (@RemarksFail = '' OR @RemarksFail = '%%' OR ISNULL(a.RemarksFail,'') LIKE '%'+@RemarksFail+'%') 
                                        AND (@TajukVisual IS NULL OR @TajukVisual = '' OR @TajukVisual = '%%' OR EXISTS (
                                            SELECT 1 FROM LESEN_BantingImej bi 
                                            WHERE bi.Permohonan_ID = a.Permohonan_ID 
                                              AND bi.Remarks LIKE '%'+@TajukVisual+'%'
                                        )) 
                                        order by a.TarikhMohon desc">
                                <DeleteParameters>
                                    <asp:Parameter Name="Permohonan_ID"></asp:Parameter>
                                </DeleteParameters>
                                <SelectParameters>
                                    <asp:ControlParameter ControlID="hfFilterExpiredPermit" PropertyName="Value" Name="isExpiredPermit" DefaultValue="0" Type="Int32"></asp:ControlParameter>
                                    <asp:ControlParameter ControlID="hfFilterExpiredLesenSementara" PropertyName="Value" Name="isExpiredLesenSementara" DefaultValue="0" Type="Int32"></asp:ControlParameter>
                                    <asp:ControlParameter ControlID="txtNoRujukan" PropertyName="Text" DefaultValue="%%" Name="Rujukan"></asp:ControlParameter>
                                    <asp:ControlParameter ControlID="hfSelectedJenisLesen" PropertyName="Value" Name="selectedLesen" DefaultValue="" ConvertEmptyStringToNull="false"></asp:ControlParameter>
                                    <asp:ControlParameter ControlID="DDL_Pemohon" PropertyName="SelectedValue" Name="pemohonID"></asp:ControlParameter>
                                    <asp:ControlParameter ControlID="txtFilterSyarikat" PropertyName="Text" DefaultValue="%%" Name="namaSyarikat"></asp:ControlParameter>
                                    <asp:ControlParameter ControlID="DDL_Pembatalan" PropertyName="SelectedValue" Name="batalID"></asp:ControlParameter>
                                    <asp:ControlParameter ControlID="DDL_Risiko" PropertyName="SelectedValue" Name="risikoID"></asp:ControlParameter>
                                    <asp:ControlParameter ControlID="DDL_Tahun" PropertyName="SelectedValue" Name="tahun" Type="Int32" DefaultValue="0"></asp:ControlParameter>
                                    <asp:ControlParameter ControlID="DDL_Status" PropertyName="SelectedValue" Name="statusID"></asp:ControlParameter>
                                    <asp:ControlParameter ControlID="chkArkib" PropertyName="Checked" Name="arkib" Type="Boolean"></asp:ControlParameter>
                                    <asp:ControlParameter ControlID="DDL_CreatedBy" PropertyName="SelectedValue" Name="creatorID"></asp:ControlParameter>
                                    <asp:QueryStringParameter Name="pid" QueryStringField="pid" Type="Int32" DefaultValue="0" />
                                    <asp:ControlParameter ControlID="TB_TarikhMohon" PropertyName="Text" DefaultValue="%%" Name="TarikhMohon"></asp:ControlParameter>
                                    <asp:ControlParameter ControlID="TB_Alamat" PropertyName="Text" DefaultValue="%%" Name="Alamat"></asp:ControlParameter>
                                    <asp:ControlParameter ControlID="txtFilterPemohonIC" PropertyName="Text" DefaultValue="%%" Name="PemohonIC"></asp:ControlParameter>
                                    <asp:ControlParameter ControlID="txtFilterPemohonTel" PropertyName="Text" DefaultValue="%%" Name="PemohonTel"></asp:ControlParameter>
                                    <asp:ControlParameter ControlID="txtFilterPemohonEmail" PropertyName="Text" DefaultValue="%%" Name="PemohonEmail"></asp:ControlParameter>
                                    <asp:ControlParameter ControlID="txtFilterNoPendaftaran" PropertyName="Text" DefaultValue="%%" Name="NoPendaftaran"></asp:ControlParameter>
                                    <asp:ControlParameter ControlID="txtFilterJenisPerniagaan" PropertyName="Text" DefaultValue="%%" Name="JenisPerniagaan"></asp:ControlParameter>
                                    <asp:ControlParameter ControlID="txtFilterNoAkaun" PropertyName="Text" DefaultValue="%%" Name="NoAkaun"></asp:ControlParameter>
                                    <asp:ControlParameter ControlID="txtFilterRemarksFail" PropertyName="Text" DefaultValue="%%" Name="RemarksFail"></asp:ControlParameter>
                                    <asp:ControlParameter ControlID="txtFilterTajukVisual" PropertyName="Text" DefaultValue="%%" Name="TajukVisual"></asp:ControlParameter>
                                </SelectParameters>
                            </asp:SqlDataSource>
                        </div>
                    </div>
                </div>
            </div>
            <!-- row whiteCard -->

            <%-- =========================================================================
                 SECTION 5: TabContainer1 - Tabs (Lampiran, Maklumat, Mesyuarat, Agensi)
                 ========================================================================= --%>
            <asp:TabContainer ID="TabContainer1" runat="server" ActiveTabIndex="0" Visible="false" CssClass="MyTabStyle">

                <%-- --- Tab 1: Lampiran Awam --- --%>
                <asp:TabPanel runat="server" ID="tabPublicAttach" HeaderText="Lampiran (Untuk Semua Agensi)">
                    <HeaderTemplate>Lampiran (Untuk Semua Agensi)</HeaderTemplate>
                    <ContentTemplate>

                        <asp:GridView ID="gvTabPublicAttach" runat="server" ShowHeaderWhenEmpty="True"
                            AllowSorting="True" AutoGenerateColumns="False" DataKeyNames="PermohonanFail_ID"
                            DataSourceID="SqlDataSourceTabPublicAttach"
                            CssClass="table table-bordered" Width="100%">
                            <AlternatingRowStyle CssClass="alt" />
                            <Columns>

                                <asp:TemplateField HeaderText="ID" SortExpression="PermohonanFail_ID">
                                    <EditItemTemplate>
                                        <asp:Label ID="Label1" runat="server" Text='<%# Eval("PermohonanFail_ID") %>'></asp:Label>
                                    </EditItemTemplate>
                                    <ItemTemplate>
                                        <asp:Label ID="Label1" runat="server" Text='<%# Bind("PermohonanFail_ID") %>'></asp:Label>
                                    </ItemTemplate>
                                    <HeaderStyle CssClass="styleDisplayNone" />
                                    <ItemStyle CssClass="styleDisplayNone" />
                                </asp:TemplateField>

                                <asp:TemplateField HeaderText="No.">
                                    <ItemTemplate>
                                        <%# Container.DataItemIndex + 1 %>
                                    </ItemTemplate>
                                    <EditItemTemplate>
                                        <%# Container.DataItemIndex + 1 %>
                                    </EditItemTemplate>
                                    <HeaderStyle Width="5%" />
                                </asp:TemplateField>

                                <asp:TemplateField HeaderText="Lampiran">
                                    <ItemTemplate>
                                        <asp:TextBox ID="txtPermohonanFail_Remarks" runat="server" Text='<%# Bind("PermohonanFail_Remarks") %>' CssClass="form-control" TextMode="MultiLine" Rows="4" ReadOnly="True" BorderStyle="None"></asp:TextBox>
                                    </ItemTemplate>
                                    <EditItemTemplate>
                                        <asp:TextBox ID="txtPermohonanFail_Remarks" runat="server" Text='<%# Bind("PermohonanFail_Remarks") %>' CssClass="form-control" TextMode="MultiLine" Rows="4"></asp:TextBox>
                                        <asp:RequiredFieldValidator ID="rvUlasanFail_Remarks" runat="server" CssClass="cssRequiredField"
                                            ControlToValidate="txtPermohonanFail_Remarks" ErrorMessage="Sila Isi" ValidationGroup="frmEdit" Display="Dynamic"></asp:RequiredFieldValidator>
                                    </EditItemTemplate>
                                    <HeaderStyle Width="55%" HorizontalAlign="Left" />
                                    <ItemStyle HorizontalAlign="Left" />
                                </asp:TemplateField>

                                <asp:TemplateField>
                                    <ItemTemplate>
                                        Fail :
                                        <asp:HyperLink ID="hpFile" runat="server" NavigateUrl='<%# Eval("PermohonanFail_FilePath") %>' Target="_blank"><%# Eval("PermohonanFail_FileName")  %></asp:HyperLink>

                                        <asp:HiddenField ID="hdnFldPermohonanFail_FileName" Value='<%# Bind("PermohonanFail_FileName") %>' runat="server" />
                                        <asp:HiddenField ID="hdnFldPermohonanFail_ContentType" Value='<%# Bind("PermohonanFail_ContentType") %>' runat="server" />
                                        <asp:HiddenField ID="hdnFldPermohonanFail_FilePath" Value='<%# Bind("PermohonanFail_FilePath") %>' runat="server" />
                                    </ItemTemplate>
                                    <EditItemTemplate>
                                        <asp:FileUpload ID="FU_PermohonanFail" runat="server" CssClass="form-control"></asp:FileUpload>
                                        <asp:Button ID="btnUpload" runat="server" Text="Muat Naik" OnClick="btnUpload_Click" Visible="false"
                                            OnClientClick="return confirm('Fail sedia ada akan ditukar ke fail yang baru.');" />

                                        <asp:HiddenField ID="hdnFldPermohonanFail_FileName" Value='<%# Bind("PermohonanFail_FileName") %>' runat="server" />
                                        <asp:HiddenField ID="hdnFldPermohonanFail_ContentType" Value='<%# Bind("PermohonanFail_ContentType") %>' runat="server" />
                                        <asp:HiddenField ID="hdnFldPermohonanFail_FilePath" Value='<%# Bind("PermohonanFail_FilePath") %>' runat="server" />
                                    </EditItemTemplate>
                                    <HeaderStyle Width="25%" />
                                </asp:TemplateField>

                                <asp:TemplateField ShowHeader="False">
                                    <EditItemTemplate>
                                        <div class="d-flex align-items-center justify-content-center gap-1">
                                            <asp:LinkButton ID="LinkButton1" runat="server" CausesValidation="True" CommandName="Update" ToolTip="Simpan" CssClass="btn btn-warning btn-sm btn-action-icon">
                                                <i class="bi bi-check-lg"></i>
                                            </asp:LinkButton>
                                            <asp:LinkButton ID="LinkButton2" runat="server" CausesValidation="False" CommandName="Cancel" ToolTip="Batal" CssClass="btn btn-default btn-sm btn-action-icon">
                                                <i class="bi bi-x-lg"></i>
                                            </asp:LinkButton>
                                        </div>
                                    </EditItemTemplate>
                                    <ItemTemplate>
								                <asp:LinkButton ID="lbEdit" runat="server" CausesValidation="False" CommandName="Edit" Text="Kemaskini" Visible='<%# If(CInt(Session.Item("sessionEstateID")) = 1, True, False) %>' CssClass="btn btn-warning btn-sm" ToolTip="Kemaskini"></asp:LinkButton><%--If(Eval("StatusID") < 2, True, False)--%>
                                    </ItemTemplate>
                                    <HeaderStyle Width="10%" />
                                    <ItemStyle HorizontalAlign="Center" />
                                </asp:TemplateField>

                                <asp:TemplateField>
                                    <HeaderTemplate>
                                        <asp:LinkButton ID="btnAddNew" runat="server" Text="+" CssClass="btn btn-warning btn-sm" ToolTip="Tambah" Visible='<%# If(CInt(Session.Item("sessionEstateID")) = 1, True, False) %>' OnClick="btnAddNewUpload1_Click" />
                                    </HeaderTemplate>
                                    <ItemTemplate>
                                        <asp:LinkButton ID="lbDelete" runat="server" CausesValidation="False" CssClass="btn btn-danger btn-sm" CommandName="Delete" Text="Padam" OnClientClick="return confirm('Anda pasti untuk padam rekod ini?');" Visible='<%# If(CInt(Session.Item("sessionEstateID")) = 1, True, False) %>' ToolTip="Padam"></asp:LinkButton>
                                    </ItemTemplate>
                                    <FooterStyle HorizontalAlign="Center" />
                                    <HeaderStyle Width="5%" HorizontalAlign="Center" />
                                    <ItemStyle HorizontalAlign="Center" />
                                </asp:TemplateField>

                            </Columns>

                            <PagerStyle CssClass="pgr" />
                        </asp:GridView>

                        <asp:SqlDataSource ID="SqlDataSourceTabPublicAttach" runat="server"
                            ConnectionString="<%$ ConnectionStrings:webcon_ConnectionStr %>"
                            SelectCommand=" SELECT a.*, b.StatusID FROM LESEN_PermohonanFail a INNER JOIN LESEN_Permohonan b ON a.PermohonanFail_PermohonanID = b.Permohonan_ID 
                                WHERE a.PermohonanFail_JenisLampiran = 'LA' AND a.PermohonanFail_PermohonanID = @Permohonan_ID"
                            DeleteCommand="DELETE FROM LESEN_PermohonanFail WHERE PermohonanFail_ID = @PermohonanFail_ID "
                            UpdateCommand="UPDATE LESEN_PermohonanFail SET PermohonanFail_Remarks = @PermohonanFail_Remarks, 
                                PermohonanFail_FileName = @PermohonanFail_FileName,
                                PermohonanFail_ContentType = @PermohonanFail_ContentType,
                                PermohonanFail_FilePath = @PermohonanFail_FilePath,
                                LastModID = @LastModID, LastModDt = GETDATE()
                                WHERE (PermohonanFail_ID = @PermohonanFail_ID)">
                            <DeleteParameters>
                                <asp:ControlParameter ControlID="gvTabPublicAttach" DefaultValue="" Name="PermohonanFail_ID" PropertyName="SelectedValue" />
                            </DeleteParameters>
                            <SelectParameters>
                                <asp:ControlParameter ControlID="GridView1" Name="Permohonan_ID" PropertyName="SelectedValue"></asp:ControlParameter>
                            </SelectParameters>
                            <UpdateParameters>
                                <asp:Parameter Name="PermohonanFail_Remarks" />
                                <asp:Parameter Name="PermohonanFail_FileName" />
                                <asp:Parameter Name="PermohonanFail_ContentType" />
                                <asp:Parameter Name="PermohonanFail_FilePath" />
                                <asp:SessionParameter Name="LastModID" SessionField="sessionUserName" />
                                <asp:Parameter Name="PermohonanFail_ID" />
                            </UpdateParameters>
                        </asp:SqlDataSource>

                    </ContentTemplate>
                </asp:TabPanel>

                <%-- --- Tab 2: Ulasan (Lampiran MPK) --- --%>
                <asp:TabPanel runat="server" ID="tabUlasan" HeaderText="Ulasan">
                    <HeaderTemplate>Lampiran (Untuk Agensi Dalaman)</HeaderTemplate>
                    <ContentTemplate>

                        <asp:GridView ID="gvTabUlasan" runat="server" ShowHeaderWhenEmpty="True"
                            AllowSorting="True" AutoGenerateColumns="False" DataKeyNames="PermohonanFail_ID"
                            DataSourceID="SqlDataSourceTabUlasan"
                            CssClass="table table-bordered" Width="100%">
                            <AlternatingRowStyle CssClass="alt" />
                            <Columns>

                                <asp:TemplateField HeaderText="ID" SortExpression="PermohonanFail_ID">
                                    <EditItemTemplate>
                                        <asp:Label ID="Label1" runat="server" Text='<%# Eval("PermohonanFail_ID") %>'></asp:Label>
                                    </EditItemTemplate>
                                    <ItemTemplate>
                                        <asp:Label ID="Label1" runat="server" Text='<%# Bind("PermohonanFail_ID") %>'></asp:Label>
                                    </ItemTemplate>
                                    <HeaderStyle CssClass="styleDisplayNone" />
                                    <ItemStyle CssClass="styleDisplayNone" />
                                </asp:TemplateField>

                                <asp:TemplateField HeaderText="No.">
                                    <ItemTemplate>
                                        <%# Container.DataItemIndex + 1 %>
                                    </ItemTemplate>
                                    <EditItemTemplate>
                                        <%# Container.DataItemIndex + 1 %>
                                    </EditItemTemplate>
                                    <HeaderStyle Width="5%" />
                                </asp:TemplateField>

                                <asp:TemplateField HeaderText="Lampiran">
                                    <ItemTemplate>
                                        <asp:TextBox ID="txtPermohonanFail_Remarks" runat="server" Text='<%# Bind("PermohonanFail_Remarks") %>' CssClass="form-control" TextMode="MultiLine" Rows="4" ReadOnly="True" BorderStyle="None"></asp:TextBox>
                                    </ItemTemplate>
                                    <EditItemTemplate>
                                        <asp:TextBox ID="txtPermohonanFail_Remarks" runat="server" Text='<%# Bind("PermohonanFail_Remarks") %>' CssClass="form-control" TextMode="MultiLine" Rows="4"></asp:TextBox>
                                        <asp:RequiredFieldValidator ID="rvUlasanFail_Remarks" runat="server" CssClass="cssRequiredField"
                                            ControlToValidate="txtPermohonanFail_Remarks" ErrorMessage="Sila Isi" ValidationGroup="frmEdit" Display="Dynamic"></asp:RequiredFieldValidator>
                                    </EditItemTemplate>
                                    <HeaderStyle Width="55%" HorizontalAlign="Left" />
                                    <ItemStyle HorizontalAlign="Left" />
                                </asp:TemplateField>

                                <asp:TemplateField>
                                    <ItemTemplate>
                                        Fail :
                                        <asp:HyperLink ID="hpFile" runat="server" NavigateUrl='<%# Eval("PermohonanFail_FilePath") %>' Target="_blank"><%# Eval("PermohonanFail_FileName")  %></asp:HyperLink>

                                        <asp:HiddenField ID="hdnFldPermohonanFail_FileName" Value='<%# Bind("PermohonanFail_FileName") %>' runat="server" />
                                        <asp:HiddenField ID="hdnFldPermohonanFail_ContentType" Value='<%# Bind("PermohonanFail_ContentType") %>' runat="server" />
                                        <asp:HiddenField ID="hdnFldPermohonanFail_FilePath" Value='<%# Bind("PermohonanFail_FilePath") %>' runat="server" />
                                    </ItemTemplate>
                                    <EditItemTemplate>
                                        <asp:FileUpload ID="FU_PermohonanFail" runat="server" CssClass="form-control"></asp:FileUpload>
                                        <asp:Button ID="btnUpload" runat="server" Text="Muat Naik" OnClick="btnUpload_Click" Visible="false"
                                            OnClientClick="return confirm('Fail sedia ada akan ditukar ke fail yang baru.');" />

                                        <asp:HiddenField ID="hdnFldPermohonanFail_FileName" Value='<%# Bind("PermohonanFail_FileName") %>' runat="server" />
                                        <asp:HiddenField ID="hdnFldPermohonanFail_ContentType" Value='<%# Bind("PermohonanFail_ContentType") %>' runat="server" />
                                        <asp:HiddenField ID="hdnFldPermohonanFail_FilePath" Value='<%# Bind("PermohonanFail_FilePath") %>' runat="server" />
                                    </EditItemTemplate>
                                    <HeaderStyle Width="25%" />
                                </asp:TemplateField>

                                <asp:TemplateField ShowHeader="False">
                                    <EditItemTemplate>
                                        <div class="d-flex align-items-center justify-content-center gap-1">
                                            <asp:LinkButton ID="LinkButton1" runat="server" CausesValidation="True" CommandName="Update" ToolTip="Simpan" CssClass="btn btn-warning btn-sm btn-action-icon">
                                                <i class="bi bi-check-lg"></i>
                                            </asp:LinkButton>
                                            <asp:LinkButton ID="LinkButton2" runat="server" CausesValidation="False" CommandName="Cancel" ToolTip="Batal" CssClass="btn btn-default btn-sm btn-action-icon">
                                                <i class="bi bi-x-lg"></i>
                                            </asp:LinkButton>
                                        </div>
                                    </EditItemTemplate>
                                    <ItemTemplate>
									<asp:LinkButton ID="lbEdit" runat="server" CausesValidation="False" CommandName="Edit" Text="Kemaskini" Visible='<%# If(CInt(Session.Item("sessionEstateID")) = 1, True, False) %>' CssClass="btn btn-warning btn-sm" ToolTip="Kemaskini"></asp:LinkButton><%--If(Eval("StatusID") < 2, True, False)--%>
                                    </ItemTemplate>
                                    <HeaderStyle Width="10%" />
                                    <ItemStyle HorizontalAlign="Center" />
                                </asp:TemplateField>

                                <asp:TemplateField>
                                    <HeaderTemplate>
                                        <asp:LinkButton ID="btnAddNew" runat="server" Text="+" CssClass="btn btn-warning btn-sm" ToolTip="Tambah" Visible='<%# If(CInt(Session.Item("sessionEstateID")) = 1, True, False) %>' OnClick="btnAddNewUpload_Click" />
                                    </HeaderTemplate>
                                    <ItemTemplate>
                                        <asp:LinkButton ID="lbDelete" runat="server" CausesValidation="False" CssClass="btn btn-danger btn-sm" CommandName="Delete" Text="Padam" OnClientClick="return confirm('Anda pasti untuk padam rekod ini?');" Visible='<%# If(CInt(Session.Item("sessionEstateID")) = 1, True, False) %>' ToolTip="Padam"></asp:LinkButton>
                                    </ItemTemplate>
                                    <FooterStyle HorizontalAlign="Center" />
                                    <HeaderStyle Width="5%" HorizontalAlign="Center" />
                                    <ItemStyle HorizontalAlign="Center" />
                                </asp:TemplateField>

                            </Columns>

                            <PagerStyle CssClass="pgr" />
                        </asp:GridView>

                        <asp:SqlDataSource ID="SqlDataSourceTabUlasan" runat="server"
                            ConnectionString="<%$ ConnectionStrings:webcon_ConnectionStr %>"
                            SelectCommand=" SELECT a.*, b.StatusID FROM LESEN_PermohonanFail a INNER JOIN LESEN_Permohonan b ON a.PermohonanFail_PermohonanID = b.Permohonan_ID 
                                WHERE a.PermohonanFail_JenisLampiran = 'U' AND a.PermohonanFail_PermohonanID = @Permohonan_ID"
                            DeleteCommand="DELETE FROM LESEN_PermohonanFail WHERE PermohonanFail_ID = @PermohonanFail_ID "
                            UpdateCommand="UPDATE LESEN_PermohonanFail SET PermohonanFail_Remarks = @PermohonanFail_Remarks, 
                                PermohonanFail_FileName = @PermohonanFail_FileName,
                                PermohonanFail_ContentType = @PermohonanFail_ContentType,
                                PermohonanFail_FilePath = @PermohonanFail_FilePath,
                                LastModID = @LastModID, LastModDt = GETDATE()
                                WHERE (PermohonanFail_ID = @PermohonanFail_ID)">
                            <DeleteParameters>
                                <asp:ControlParameter ControlID="gvTabUlasan" DefaultValue="" Name="PermohonanFail_ID" PropertyName="SelectedValue" />
                            </DeleteParameters>
                            <SelectParameters>
                                <asp:ControlParameter ControlID="GridView1" Name="Permohonan_ID" PropertyName="SelectedValue"></asp:ControlParameter>
                            </SelectParameters>
                            <UpdateParameters>
                                <asp:Parameter Name="PermohonanFail_Remarks" />
                                <asp:Parameter Name="PermohonanFail_FileName" />
                                <asp:Parameter Name="PermohonanFail_ContentType" />
                                <asp:Parameter Name="PermohonanFail_FilePath" />
                                <asp:SessionParameter Name="LastModID" SessionField="sessionUserName" />
                                <asp:Parameter Name="PermohonanFail_ID" />
                            </UpdateParameters>
                        </asp:SqlDataSource>

                    </ContentTemplate>
                </asp:TabPanel>

                <%-- --- Tab 2b: Kelulusan Sementara --- --%>
                <asp:TabPanel runat="server" ID="tabKelulusanSementara" HeaderText="Kelulusan Sementara" Visible="false">
                    <HeaderTemplate>Kelulusan Sementara</HeaderTemplate>
                    <ContentTemplate>
                        <div class="card mt-2 mb-3">
                            <div class="card-header d-flex flex-wrap justify-content-between align-items-center gap-2">
                                <div class="d-flex align-items-center gap-2">
                                    <h3 class="card-title mb-0 font-weight-bold">
                                        <i class="bi bi-calendar-check me-2"></i>Maklumat Kelulusan Sementara
                                    </h3>
                                </div>
                                <div>
                                    <asp:Label ID="lblKelulusanSementaraCount" runat="server" CssClass="badge bg-primary text-white px-3 py-2" Text="0 Pembaharuan"></asp:Label>
                                </div>
                            </div>

                            <div class="card-body">

                                <asp:Panel ID="pnlAddKelulusanSementara" runat="server" CssClass="mb-4 p-3 bg-light rounded border">
                                    <%-- Seksyen 1: Tempoh Kelulusan --%>
                                    <h6 class="fw-bold text-secondary mb-2"><i class="bi bi-calendar-range me-1"></i>Tempoh Kelulusan</h6>
                                    <div class="row g-3">
                                        <div class="col-md-6 col-lg-4">
                                            <div class="form-group mb-0">
                                                <label class="form-label-custom">Tarikh Mula <span class="text-danger">*</span></label>
                                                <asp:TextBox ID="TB_TarikhMulaSementara" runat="server" TextMode="Date" CssClass="form-control" />
                                            </div>
                                        </div>

                                        <div class="col-md-6 col-lg-4">
                                            <div class="form-group mb-0">
                                                <label class="form-label-custom">Tarikh Tamat <span class="text-danger">*</span></label>
                                                <asp:TextBox ID="TB_TarikhTamatSementara" runat="server" TextMode="Date" CssClass="form-control" />
                                            </div>
                                        </div>
                                    </div>

                                    <hr class="my-3" style="border: 0; border-top: 1px solid #adb5bd; opacity: 1;" />

                                    <%-- Seksyen 2: Maklumat Pembayaran --%>
                                    <h6 class="fw-bold text-secondary mb-2"><i class="bi bi-cash-coin me-1"></i>Maklumat Pembayaran</h6>
                                    <div class="row g-3">
                                        <div class="col-md-6 col-lg-4">
                                            <div class="form-group mb-0">
                                                <label class="form-label-custom">Bayaran Lesen Sementara (RM) <span class="text-danger">*</span></label>
                                                <asp:TextBox ID="TB_BayaranLesenSementara" runat="server" TextMode="Number" step="0.01" min="0" placeholder="0.00" CssClass="form-control" />
                                            </div>
                                        </div>

                                        <div class="col-md-6 col-lg-4">
                                            <div class="form-group mb-0">
                                                <label class="form-label-custom">Bayaran Lesen Iklan Sementara (RM) <span class="text-danger">*</span></label>
                                                <asp:TextBox ID="TB_BayaranIklanSementara" runat="server" TextMode="Number" step="0.01" min="0" placeholder="0.00" CssClass="form-control" />
                                            </div>
                                        </div>

                                        <div class="col-md-6 col-lg-4">
                                            <div class="form-group mb-0">
                                                <label class="form-label-custom">Status Bayaran <span class="text-danger">*</span></label>
                                                <asp:DropDownList ID="DDL_StatusBayaranSementara" runat="server" CssClass="form-select form-control">
                                                    <asp:ListItem Text="-- Pilih --" Value="" />
                                                    <asp:ListItem Text="Jelas" Value="1" />
                                                    <asp:ListItem Text="Tidak Jelas" Value="0" />
                                                </asp:DropDownList>
                                            </div>
                                        </div>
                                    </div>

                                    <div class="d-flex justify-content-end mt-3">
                                        <asp:LinkButton ID="btnAddKelulusanSementara" runat="server" CssClass="btn btn-primary px-4" OnClick="btnAddKelulusanSementara_Click" CausesValidation="false">
                                            <i class="bi bi-plus-circle me-1"></i> Tambah
                                        </asp:LinkButton>
                                    </div>
                                </asp:Panel>

                                <div class="table-responsive">
                                    <asp:GridView ID="gvKelulusanSementara" runat="server" ShowHeaderWhenEmpty="True"
                                        AutoGenerateColumns="False" DataKeyNames="KelulusanSementara_ID"
                                        CssClass="table table-bordered no-action-dropdown" Width="100%"
                                        EmptyDataText="Tiada rekod kelulusan sementara."
                                        OnRowEditing="gvKelulusanSementara_RowEditing"
                                        OnRowCancelingEdit="gvKelulusanSementara_RowCancelingEdit"
                                        OnRowUpdating="gvKelulusanSementara_RowUpdating"
                                        OnRowDeleting="gvKelulusanSementara_RowDeleting">
                                        <AlternatingRowStyle CssClass="alt" />
                                        <Columns>
                                            <asp:TemplateField HeaderText="No.">
                                                <ItemTemplate>
                                                    <%# Container.DataItemIndex + 1 %>
                                                </ItemTemplate>
                                                <EditItemTemplate>
                                                    <%# Container.DataItemIndex + 1 %>
                                                </EditItemTemplate>
                                                <HeaderStyle Width="5%" HorizontalAlign="Center" />
                                                <ItemStyle HorizontalAlign="Center" VerticalAlign="Middle" />
                                            </asp:TemplateField>

                                            <asp:TemplateField HeaderText="Pembaharuan">
                                                <ItemTemplate>
                                                    <span class="fw-bold"><%# GetNamaPembaharuan(Container.DataItemIndex + 1) %></span>
                                                </ItemTemplate>
                                                <EditItemTemplate>
                                                    <span class="fw-bold"><%# GetNamaPembaharuan(Container.DataItemIndex + 1) %></span>
                                                </EditItemTemplate>
                                                <HeaderStyle Width="11%" />
                                                <ItemStyle VerticalAlign="Middle" />
                                            </asp:TemplateField>

                                            <asp:TemplateField HeaderText="Tempoh Kelulusan">
                                                <ItemTemplate>
                                                    <div class="d-flex align-items-center gap-2">
                                                        <span><%# Eval("TarikhMula", "{0:dd/MM/yyyy}") %></span>
                                                        <i class="bi bi-arrow-right text-muted"></i>
                                                        <span><%# Eval("TarikhTamat", "{0:dd/MM/yyyy}") %></span>
                                                    </div>
                                                </ItemTemplate>
                                                <EditItemTemplate>
                                                    <div class="mb-2">
                                                        <small class="text-muted d-block">Tarikh Mula <span class="text-danger">*</span></small>
                                                        <asp:TextBox ID="txtEditTarikhMulaSementara" runat="server" Text='<%# Eval("TarikhMula", "{0:yyyy-MM-dd}") %>' TextMode="Date" CssClass="form-control form-control-sm" />
                                                    </div>
                                                    <div>
                                                        <small class="text-muted d-block">Tarikh Tamat <span class="text-danger">*</span></small>
                                                        <asp:TextBox ID="txtEditTarikhTamatSementara" runat="server" Text='<%# Eval("TarikhTamat", "{0:yyyy-MM-dd}") %>' TextMode="Date" CssClass="form-control form-control-sm" />
                                                    </div>
                                                </EditItemTemplate>
                                                <HeaderStyle Width="20%" />
                                                <ItemStyle VerticalAlign="Middle" />
                                            </asp:TemplateField>

                                            <asp:TemplateField HeaderText="Pembayaran">
                                                <ItemTemplate>
                                                    <div class="d-flex justify-content-between gap-3">
                                                        <small class="text-muted">Lesen Sementara</small>
                                                        <span><%# FormatBayaranSementara(Eval("BayaranLesen")) %></span>
                                                    </div>
                                                    <div class="d-flex justify-content-between gap-3">
                                                        <small class="text-muted">Lesen Iklan Sementara</small>
                                                        <span><%# FormatBayaranSementara(Eval("BayaranIklan")) %></span>
                                                    </div>
                                                </ItemTemplate>
                                                <EditItemTemplate>
                                                    <div class="mb-2">
                                                        <small class="text-muted d-block">Bayaran Lesen Sementara (RM) <span class="text-danger">*</span></small>
                                                        <asp:TextBox ID="txtEditBayaranLesenSementara" runat="server" Text='<%# FormatBayaranInput(Eval("BayaranLesen")) %>' TextMode="Number" step="0.01" min="0" placeholder="0.00" CssClass="form-control form-control-sm" />
                                                    </div>
                                                    <div>
                                                        <small class="text-muted d-block">Bayaran Lesen Iklan Sementara (RM) <span class="text-danger">*</span></small>
                                                        <asp:TextBox ID="txtEditBayaranIklanSementara" runat="server" Text='<%# FormatBayaranInput(Eval("BayaranIklan")) %>' TextMode="Number" step="0.01" min="0" placeholder="0.00" CssClass="form-control form-control-sm" />
                                                    </div>
                                                </EditItemTemplate>
                                                <HeaderStyle Width="23%" />
                                                <ItemStyle VerticalAlign="Middle" />
                                            </asp:TemplateField>

                                            <asp:TemplateField HeaderText="Status Bayaran">
                                                <ItemTemplate>
                                                    <%# FormatStatusBayaranSementara(Eval("StatusBayaran")) %>
                                                </ItemTemplate>
                                                <EditItemTemplate>
                                                    <asp:DropDownList ID="ddlEditStatusBayaranSementara" runat="server" CssClass="form-select form-select-sm form-control form-control-sm"
                                                        SelectedValue='<%# GetStatusBayaranValue(Eval("StatusBayaran")) %>'>
                                                        <asp:ListItem Text="-- Pilih --" Value="" />
                                                        <asp:ListItem Text="Jelas" Value="1" />
                                                        <asp:ListItem Text="Tidak Jelas" Value="0" />
                                                    </asp:DropDownList>
                                                </EditItemTemplate>
                                                <HeaderStyle Width="10%" HorizontalAlign="Center" />
                                                <ItemStyle HorizontalAlign="Center" VerticalAlign="Middle" />
                                            </asp:TemplateField>

                                            <asp:TemplateField HeaderText="Tarikh Kemaskini">
                                                <ItemTemplate>
                                                    <div><%# If(IsDBNull(Eval("LastModDt")), Eval("CreatedDt", "{0:dd/MM/yyyy HH:mm}"), Eval("LastModDt", "{0:dd/MM/yyyy HH:mm}")) %></div>
                                                    <small class="text-muted"><%# If(IsDBNull(Eval("LastModID")) OrElse String.IsNullOrEmpty(Eval("LastModID").ToString()), Eval("CreatorID"), Eval("LastModID")) %></small>
                                                </ItemTemplate>
                                                <EditItemTemplate>
                                                    <div><%# If(IsDBNull(Eval("LastModDt")), Eval("CreatedDt", "{0:dd/MM/yyyy HH:mm}"), Eval("LastModDt", "{0:dd/MM/yyyy HH:mm}")) %></div>
                                                    <small class="text-muted"><%# If(IsDBNull(Eval("LastModID")) OrElse String.IsNullOrEmpty(Eval("LastModID").ToString()), Eval("CreatorID"), Eval("LastModID")) %></small>
                                                </EditItemTemplate>
                                                <HeaderStyle Width="14%" />
                                                <ItemStyle VerticalAlign="Middle" />
                                            </asp:TemplateField>

                                            <asp:TemplateField HeaderText="Tindakan">
                                                <ItemTemplate>
                                                    <asp:LinkButton ID="lbEditSementara" runat="server" CausesValidation="False" CommandName="Edit" CssClass="btn btn-primary btn-sm me-1" ToolTip="Kemaskini">
                                                        <i class="bi bi-pencil-square me-1"></i>Kemaskini
                                                    </asp:LinkButton>
                                                    <asp:LinkButton ID="lbDeleteSementara" runat="server" CausesValidation="False" CommandName="Delete" CssClass="btn btn-danger btn-sm" OnClientClick="return confirm('Anda pasti untuk padam rekod kelulusan sementara ini?');" ToolTip="Padam">
                                                        <i class="bi bi-trash me-1"></i>Padam
                                                    </asp:LinkButton>
                                                </ItemTemplate>
                                                <EditItemTemplate>
                                                    <asp:LinkButton ID="lbUpdateSementara" runat="server" CausesValidation="False" CommandName="Update" CssClass="btn btn-success btn-sm me-1" ToolTip="Simpan">
                                                        <i class="bi bi-check-lg me-1"></i>Simpan
                                                    </asp:LinkButton>
                                                    <asp:LinkButton ID="lbCancelSementara" runat="server" CausesValidation="False" CommandName="Cancel" CssClass="btn btn-secondary btn-sm" ToolTip="Batal">
                                                        <i class="bi bi-x-lg me-1"></i>Batal
                                                    </asp:LinkButton>
                                                </EditItemTemplate>
                                                <HeaderStyle Width="17%" HorizontalAlign="Center" />
                                                <ItemStyle HorizontalAlign="Center" VerticalAlign="Middle" />
                                            </asp:TemplateField>
                                        </Columns>
                                    </asp:GridView>
                                </div>
                            </div>
                        </div>
                    </ContentTemplate>
                </asp:TabPanel>

                <%-- --- Tab 3: Maklumat (Inspektorat / Pembetulan Maklumat) --- --%>
                <asp:TabPanel runat="server" ID="tabMaklumat" HeaderText="Maklumat" Visible="false">
                    <HeaderTemplate>Inspektorat</HeaderTemplate>
                    <ContentTemplate>
                        <div class="card mt-2 mb-3 card-pembetulan filter-diff-active" id="cardPembetulanMaklumat">
                            <div class="card-header d-flex flex-wrap justify-content-between align-items-center gap-2">
                                <div class="d-flex align-items-center flex-wrap gap-2">
                                    <h3 class="card-title mb-0 font-weight-bold">
                                        <i class="bi bi-pencil-square me-2"></i>Pembetulan Maklumat Permohonan
                                    </h3>
                                    <span id="badgeDiffCount" class="badge badge-warning text-dark font-weight-bold shadow-xs">Memeriksa data...</span>
                                </div>
                                <div class="d-flex align-items-center flex-wrap gap-2">
                                    <div class="btn-group btn-group-sm shadow-sm" role="group" id="btnGroupDiffFilter">
                                        <button type="button" class="btn btn-light active" id="btnShowDiffOnly" title="Hanya papar maklumat yang berbeza berbanding permohonan asal">
                                            <i class="bi bi-funnel-fill me-1 text-primary"></i>Perbezaan Sahaja (<span id="countDiffSpan">0</span>)
                                        </button>
                                        <button type="button" class="btn btn-outline-light" id="btnShowAllFields" title="Papar semua medan maklumat permohonan">
                                            <i class="bi bi-view-list me-1"></i>Papar Semua Maklumat
                                        </button>
                                    </div>
                                    <asp:LinkButton runat="server" CssClass="btn btn-light btn-sm font-weight-bold shadow-sm" Text="Lihat Laporan" ID="BT_ViewLaporan" OnCommand="BT_ViewLaporan_Command" CausesValidation="False" Visible="false">
                                        <i class="bi bi-file-earmark-pdf me-1 text-danger"></i>Lihat Laporan
                                    </asp:LinkButton>
                                </div>
                            </div>
                            <div class="card-body">
                                <div id="alertNoDiff" class="alert alert-light border border-info p-3 mb-3 shadow-sm rounded" style="display: none;"><div class="d-flex align-items-center">
                                    <i class="bi bi-info-circle-fill text-info fs-3 me-3 flex-shrink-0"></i>
                                    <div>
                                        <h6 class="mb-1 font-weight-bold">Tiada Perbezaan Maklumat Dikesan</h6>
                                        <span class="text-muted small">Semua maklumat permohonan di bahagian ini adalah tepat dan sama seperti maklumat asal di atas. Klik butang <a href="javascript:void(0);" onclick="$('#btnShowAllFields').click();" class="font-weight-bold text-primary text-decoration-underline">"Papar Semua Maklumat"</a> jika anda ingin melihat atau mengemas kini keseluruhan maklumat permohonan.</span></div>
                                    </div>
                                </div>
                                <asp:HiddenField ID="HF_SaizIklanList_ins" runat="server" />
                                <asp:HiddenField ID="HF_CahayaIklanList_ins" runat="server" />
                                <asp:HiddenField ID="HF_UnitIklanList_ins" runat="server" />
                                <asp:HiddenField ID="HF_BakaAnjingList_ins" runat="server" />
                                <asp:HiddenField ID="HF_AnjingJantanList_ins" runat="server" />
                                <asp:HiddenField ID="HF_AnjingBetinaList_ins" runat="server" />
                                <asp:HiddenField ID="HF_AnjingJantanMandulList_ins" runat="server" />
                                <asp:HiddenField ID="HF_AnjingBetinaMandulList_ins" runat="server" />

                                <%--# Perniagaan Berisiko dan tidak berisiko #--%>
                                <asp:Panel ID="pnlesen1_ins" runat="server" Visible="False" Enabled="True">
                                    <div class="form-section-header">
                                        <i class="bi bi-shop"></i>
                                        <span>Maklumat Perniagaan / Premis</span>
                                    </div>

                                    <div class="row">
                                        <div class="col-md-6">
                                            <div class="form-group">
                                                <label class="form-label-custom">Nama Syarikat / Sediada</label>
                                                <asp:TextBox ID="TB_NamaSyarikat_ins" runat="server" CssClass="form-control" />
                                            </div>
                                        </div>

                                        <div class="col-md-3">
                                            <div class="form-group">
                                                <label class="form-label-custom">No Pendaftaran</label>
                                                <asp:TextBox ID="TB_NoPendaftaran_ins" runat="server" CssClass="form-control" />
                                            </div>
                                        </div>

                                        <div class="col-md-3">
                                            <div class="form-group">
                                                <label class="form-label-custom">No Akaun Lesen</label>
                                                <asp:TextBox ID="TB_NoAkaun_ins" runat="server" CssClass="form-control" />
                                            </div>
                                        </div>
                                    </div>

                                    <div class="row">
                                        <div class="col-md-6">
                                            <div class="form-group">
                                                <label class="form-label-custom">Alamat Premis / Sediada</label>
                                                <asp:TextBox ID="TB_AlamatPremis_ins" runat="server" TextMode="MultiLine" Rows="3" CssClass="form-control" />
                                            </div>
                                        </div>

                                        <div class="col-md-6">
                                            <div class="form-group">
                                                <label class="form-label-custom">Jenis Perniagaan / Sediada</label>
                                                <asp:TextBox ID="TB_JenisPerniagaan_ins" runat="server" TextMode="MultiLine" Rows="3" CssClass="form-control" />
                                            </div>
                                        </div>
                                    </div>

                                    <%--# Tukar Pemilik #--%>
                                    <asp:Panel ID="pnlesen1b_ins" runat="server" Visible="False" Enabled="True">
                                        <div class="row">
                                            <div class="col-md-6">
                                                <div class="form-group">
                                                    <label class="form-label-custom">Nama Pemilik Baru</label>
                                                    <asp:TextBox ID="TB_PemilikBaru_ins" runat="server" CssClass="form-control" />
                                                </div>
                                            </div>
                                        </div>
                                    </asp:Panel>

                                    <%--# Tukar Alamat #--%>
                                    <asp:Panel ID="pnlesen1c_ins" runat="server" Visible="False" Enabled="True">
                                        <div class="row">
                                            <div class="col-md-6">
                                                <div class="form-group">
                                                    <asp:Label ID="Lbl_AlamatBaru_ins" runat="server" Text="Alamat Baru" CssClass="form-label-custom" />
                                                    <asp:TextBox ID="TB_AlamatBaru_ins" runat="server" TextMode="MultiLine" Rows="3" CssClass="form-control" />
                                                </div>
                                            </div>
                                        </div>
                                    </asp:Panel>

                                    <%--# Tambah Jenis Perniagaan #--%>
                                    <asp:Panel ID="pnlesen1d_ins" runat="server" Visible="False" Enabled="True">
                                        <div class="row">
                                            <div class="col-md-6">
                                                <div class="form-group">
                                                    <asp:Label ID="Lbl_JenisPerniagaanBaru_ins" runat="server" Text="Jenis Perniagaan Tambahan" CssClass="form-label-custom" />
                                                    <asp:TextBox ID="TB_JenisPerniagaanBaru_ins" runat="server" CssClass="form-control" />
                                                </div>
                                            </div>
                                        </div>
                                    </asp:Panel>

                                    <%--# Tukar Nama Syarikat #--%>
                                    <asp:Panel ID="pnlesen1e_ins" runat="server" Visible="False" Enabled="True">
                                        <div class="row">
                                            <div class="col-md-6">
                                                <div class="form-group">
                                                    <label class="form-label-custom">Nama Baru Syarikat</label>
                                                    <asp:TextBox ID="TB_NamaBaruSyarikat_ins" runat="server" CssClass="form-control" />
                                                </div>
                                            </div>
                                        </div>
                                    </asp:Panel>
                                </asp:Panel>

                                <%--# Papan iklan, Billboard #--%>
                                <asp:Panel ID="pnlesen1a_ins" runat="server" Visible="False" Enabled="True">
                                    <div class="form-section-header">
                                        <i class="bi bi-badge-ad"></i>
                                        <span>Maklumat Papan Iklan</span>
                                    </div>

                                    <div class="row align-items-end" id="rowAddIklan_ins" runat="server">
                                        <div class="col-md-3">
                                            <div class="form-group mb-md-0">
                                                <label class="form-label-custom">Saiz Iklan (kaki)</label>
                                                <asp:TextBox ID="TB_SaizIklan1_ins" placeholder="Contoh: 10x5" runat="server" CssClass="form-control" />
                                            </div>
                                        </div>

                                        <div class="col-md-3">
                                            <div class="form-group mb-md-0">
                                                <label class="form-label-custom">Iklan Bercahaya</label>
                                                <asp:DropDownList ID="DDL_Iklan1_ins" runat="server"
                                                    CssClass="form-control select2" style="width: 100%;">
                                                    <asp:ListItem Value="">-- Sila Pilih --</asp:ListItem>
                                                    <asp:ListItem Value="Bercahaya">Ya</asp:ListItem>
                                                    <asp:ListItem Value="Tidak Bercahaya">Tidak</asp:ListItem>
                                                </asp:DropDownList>
                                            </div>
                                        </div>

                                        <div class="col-md-3">
                                            <div class="form-group mb-md-0">
                                                <label class="form-label-custom">Bil. Unit</label>
                                                <asp:TextBox ID="TB_UnitIklan1_ins" TextMode="Number" runat="server" CssClass="form-control" />
                                            </div>
                                        </div>

                                        <div class="col-md-3">
                                            <div class="form-group mb-0">
                                                <asp:LinkButton ID="btnAddIklan_ins" runat="server" CssClass="btn btn-primary w-100" Text="Tambah" OnClick="btnAddIklan_ins_Click" CausesValidation="false">
                                                    <i class="bi bi-plus-circle me-1"></i> Tambah Iklan
                                                </asp:LinkButton>
                                            </div>
                                        </div>
                                    </div>

                                    <div class="row mt-3">
                                        <div class="col-md-12 col-lg-8">
                                            <asp:GridView ID="gvIklanList_ins" runat="server" HeaderStyle-ForeColor="Black" CssClass="table table-bordered table-sm align-middle" AutoGenerateColumns="False" 
                                                ShowHeaderWhenEmpty="true" EmptyDataText="Senarai kosong." OnRowDeleting="gvIklanList_ins_RowDeleting">
                                                <Columns>
                                                    <asp:BoundField DataField="SaizIklan" HeaderText="Saiz Iklan (kaki)" />
                                                    <asp:BoundField DataField="Bercahaya" HeaderText="Bercahaya / Tidak Bercahaya" />
                                                    <asp:BoundField DataField="Unit" HeaderText="Bil. Unit" />
                                                    <asp:TemplateField>
                                                        <ItemTemplate>
                                                            <asp:LinkButton ID="btnRemove_ins" runat="server"  
                                                                CommandName="Delete" CssClass="btn btn-danger btn-sm" CausesValidation="false">
                                                                <i class="bi bi-trash"></i>
                                                            </asp:LinkButton>
                                                        </ItemTemplate>
                                                    </asp:TemplateField>
                                                </Columns>
                                            </asp:GridView>
                                        </div>
                                    </div>
                                </asp:Panel>

                                <%--#  Billboard #--%>
                                <asp:Panel ID="pnlbillboard_ins" runat="server" Visible="False" Enabled="True">
                                    <div class="form-section-header">
                                        <i class="bi bi-display"></i>
                                        <span>Maklumat Billboard</span>
                                    </div>

                                    <div class="row">
                                        <div class="col-md-8 col-lg-6">
                                            <div class="form-group">
                                                <label class="form-label-custom">Lokasi Billboard</label>
                                                <asp:TextBox ID="TB_BillboardLokasi_ins" runat="server" TextMode="MultiLine" Rows="3" CssClass="form-control" />
                                            </div>
                                        </div>
                                    </div>
                                </asp:Panel>

                                <%--# Pasar Lambak #--%>
                                <asp:Panel ID="pnlesen2_ins" runat="server" Visible="False" Enabled="True">
                                    <div class="form-section-header">
                                        <i class="bi bi-basket"></i>
                                        <span>Maklumat Pasar</span>
                                    </div>

                                    <div class="row">
                                        <div class="col-md-4">
                                            <div class="form-group">
                                                <label class="form-label-custom">Lokasi Pasar #1</label>
                                                <asp:TextBox ID="TB_LokasiPasar1_ins" runat="server" TextMode="MultiLine" Rows="2" CssClass="form-control" />
                                            </div>
                                        </div>

                                        <div class="col-md-4">
                                            <div class="form-group">
                                                <label class="form-label-custom">Lokasi Pasar #2</label>
                                                <asp:TextBox ID="TB_LokasiPasar2_ins" runat="server" TextMode="MultiLine" Rows="2" CssClass="form-control" />
                                            </div>
                                        </div>

                                        <div class="col-md-4">
                                            <div class="form-group">
                                                <label class="form-label-custom">Lokasi Pasar #3</label>
                                                <asp:TextBox ID="TB_LokasiPasar3_ins" runat="server" TextMode="MultiLine" Rows="2" CssClass="form-control" />
                                            </div>
                                        </div>
                                    </div>

                                    <div class="row">
                                        <div class="col-md-4">
                                            <div class="form-group">
                                                <label class="form-label-custom">Jenis Pasar</label>
                                                <asp:DropDownList ID="DDL_JenisPasar_ins" runat="server"
                                                    CssClass="form-control select2">
                                                    <asp:ListItem Value="">-- Sila Pilih --</asp:ListItem>
                                                    <asp:ListItem>Pasar Pagi</asp:ListItem>
                                                    <asp:ListItem>Pasar Malam</asp:ListItem>
                                                    <asp:ListItem>Pasar Lambak</asp:ListItem>
                                                    <asp:ListItem>Pasar Sehari</asp:ListItem>
                                                </asp:DropDownList>
                                            </div>
                                        </div>

                                        <div class="col-md-4">
                                            <div class="form-group">
                                                <label class="form-label-custom">Jumlah Petak/Tapak/Lot</label>
                                                <asp:TextBox ID="TB_JumlahPetak_ins" runat="server" TextMode="Number" CssClass="form-control" />
                                            </div>
                                        </div>

                                        <div class="col-md-4">
                                            <div class="form-group">
                                                <label class="form-label-custom">Jenis Jualan</label>
                                                <asp:TextBox ID="TB_JenisPerniagaanPasar_ins" runat="server" CssClass="form-control" />
                                            </div>
                                        </div>
                                    </div>
                                </asp:Panel>

                                <%--# Anjing #--%>
                                <asp:Panel ID="pnlesen3_ins" runat="server" Visible="False" Enabled="True">
                                    <div class="form-section-header">
                                        <i class="bi bi-heart-pulse"></i>
                                        <span>Maklumat Lesen Anjing</span>
                                    </div>

                                    <div class="row">
                                        <div class="col-md-8">
                                            <div class="form-group">
                                                <label class="form-label-custom">Alamat Lokasi</label>
                                                <asp:TextBox ID="TB_AnjingAlamat_ins" runat="server" TextMode="MultiLine" Rows="2" CssClass="form-control" />
                                            </div>
                                        </div>

                                        <div class="col-md-4">
                                            <div class="form-group">
                                                <label class="form-label-custom">Jenis Premis</label>
                                                <asp:DropDownList ID="DDL_AnjingJenisPremis_ins" CssClass="form-control select2" runat="server"
                                                    DataSourceID="SqlDataSourceAnjingJenisPremis_ins" DataTextField="name" DataValueField="id">
                                                </asp:DropDownList>
                                                <asp:SqlDataSource runat="server" ID="SqlDataSourceAnjingJenisPremis_ins" ConnectionString='<%$ ConnectionStrings:webcon_ConnectionStr %>'
                                                    SelectCommand="SELECT NULL AS id, '-- Sila Pilih --' AS name UNION ALL SELECT id, name 
                                                        FROM TBL_LOOKUPS WHERE lookupgrp_id = 10001 AND status = 1"></asp:SqlDataSource>
                                            </div>
                                        </div>
                                    </div>

                                    <div class="row align-items-end" id="rowAddAnjing_ins" runat="server">
                                        <div class="col-md-3">
                                            <div class="form-group mb-md-0">
                                                <label class="form-label-custom">Jenis Baka</label>
                                                <asp:DropDownList ID="DDL_BakaAnjing1_ins" CssClass="form-control select2" runat="server"
                                                    DataSourceID="SqlDataSourceAnjingBaka1_ins" DataTextField="name" DataValueField="id">
                                                </asp:DropDownList>
                                                <asp:SqlDataSource runat="server" ID="SqlDataSourceAnjingBaka1_ins" ConnectionString='<%$ ConnectionStrings:webcon_ConnectionStr %>'
                                                    SelectCommand="SELECT NULL AS id, '-- Sila Pilih --' AS name UNION ALL SELECT id, name 
                                                            FROM TBL_LOOKUPS WHERE lookupgrp_id = 10004 AND status = 1"></asp:SqlDataSource>
                                                <div id="pnlBakaLain1_ins" class="mt-2 pnl-baka-lain" style="display:none;">
                                                    <asp:TextBox ID="TB_BakaLain1_ins" runat="server" CssClass="form-control" placeholder="Nyatakan Jenis Baka" MaxLength="100" oninput="this.value = this.value.replace(/[^a-zA-Z\s]/g, '');"></asp:TextBox>
                                                </div>
                                            </div>
                                        </div>

                                        <div class="col-md-2">
                                            <div class="form-group mb-md-0">
                                                <label class="form-label-custom">Bil. Jantan</label>
                                                <asp:TextBox ID="TB_Jantan1_ins" runat="server" TextMode="Number" CssClass="form-control" />
                                            </div>
                                        </div>

                                        <div class="col-md-2">
                                            <div class="form-group mb-md-0">
                                                <label class="form-label-custom">Bil. Betina</label>
                                                <asp:TextBox ID="TB_Betina1_ins" runat="server" TextMode="Number" CssClass="form-control" />
                                            </div>
                                        </div>

                                        <div class="col-md-2">
                                            <div class="form-group mb-md-0">
                                                <label class="form-label-custom">Bil. Jantan Mandul</label>
                                                <asp:TextBox ID="TB_JantanMandul1_ins" runat="server" TextMode="Number" CssClass="form-control" />
                                            </div>
                                        </div>

                                        <div class="col-md-3">
                                            <div class="form-group mb-0">
                                                <label class="form-label-custom">Bil. Betina Mandul</label>
                                                <div class="d-flex gap-2">
                                                    <asp:TextBox ID="TB_BetinaMandul1_ins" runat="server" TextMode="Number" CssClass="form-control" />
                                                    <asp:LinkButton ID="btnAddAnjing_ins" runat="server" CssClass="btn btn-primary text-nowrap" Text="Tambah" OnClick="btnAddAnjing_ins_Click" CausesValidation="false">
                                                        <i class="bi bi-plus-circle me-1"></i> Tambah
                                                    </asp:LinkButton>
                                                </div>
                                            </div>
                                        </div>
                                    </div>

                                    <div class="row mt-3">
                                        <div class="col-md-12">
                                            <asp:GridView ID="gvAnjingList_ins" runat="server" HeaderStyle-ForeColor="Black" CssClass="table table-bordered table-sm align-middle" AutoGenerateColumns="False" 
                                                ShowHeaderWhenEmpty="true" EmptyDataText="Senarai kosong." OnRowDeleting="gvAnjingList_ins_RowDeleting">
                                                <Columns>
                                                    <asp:BoundField DataField="Baka" HeaderText="Baka Anjing" />
                                                    <asp:BoundField DataField="Jantan" HeaderText="Bil. Jantan" />
                                                    <asp:BoundField DataField="Betina" HeaderText="Bil. Betina" />
                                                    <asp:BoundField DataField="JantanMandul" HeaderText="Bil. Jantan Mandul" />
                                                    <asp:BoundField DataField="BetinaMandul" HeaderText="Bil. Betina Mandul" />
                                                    <asp:TemplateField>
                                                        <ItemTemplate>
                                                            <asp:LinkButton ID="btnRemove_ins" runat="server"  
                                                                CommandName="Delete" CssClass="btn btn-danger btn-sm" CausesValidation="false">
                                                                <i class="bi bi-trash"></i>
                                                            </asp:LinkButton>
                                                        </ItemTemplate>
                                                    </asp:TemplateField>
                                                </Columns>
                                            </asp:GridView>
                                        </div>
                                    </div>
                                </asp:Panel>

                                <%--# Penjaja #--%>
                                <asp:Panel ID="pnlesen4_ins" runat="server" Visible="False" Enabled="True">
                                    <div class="form-section-header">
                                        <i class="bi bi-truck"></i>
                                        <span>Maklumat Penjaja</span>
                                    </div>

                                    <div class="row">
                                        <div class="col-md-4">
                                            <div class="form-group">
                                                <label class="form-label-custom">Jenis Penjaja</label>
                                                <asp:DropDownList ID="DDL_JenisPenjaja_ins" CssClass="form-control select2" runat="server"
                                                    DataSourceID="SqlDataSourceJenisPenjaja_ins" DataTextField="name" DataValueField="id">
                                                </asp:DropDownList>
                                                <asp:SqlDataSource runat="server" ID="SqlDataSourceJenisPenjaja_ins" ConnectionString='<%$ ConnectionStrings:webcon_ConnectionStr %>'
                                                    SelectCommand="SELECT NULL AS id, '-- Sila Pilih --' AS name UNION ALL SELECT id, name 
                                                            FROM TBL_LOOKUPS WHERE lookupgrp_id = 10006 AND status = 1"></asp:SqlDataSource>
                                            </div>
                                        </div>

                                        <div class="col-md-4">
                                            <div class="form-group">
                                                <label class="form-label-custom">Status Tanah</label>
                                                <asp:DropDownList ID="DDL_StatusTanahPenjaja_ins" CssClass="form-control select2" runat="server"
                                                    DataSourceID="SqlDataSourceStatusTanahPenjaja_ins" DataTextField="name" DataValueField="id">
                                                </asp:DropDownList>
                                                <asp:SqlDataSource runat="server" ID="SqlDataSourceStatusTanahPenjaja_ins" ConnectionString='<%$ ConnectionStrings:webcon_ConnectionStr %>'
                                                    SelectCommand="SELECT NULL AS id, '-- Sila Pilih --' AS name UNION ALL SELECT id, name 
                                                            FROM TBL_LOOKUPS WHERE lookupgrp_id = 10007 AND status = 1"></asp:SqlDataSource>
                                            </div>
                                        </div>

                                        <div class="col-md-4">
                                            <div class="form-group">
                                                <label class="form-label-custom">Jenis Jualan</label>
                                                <asp:TextBox ID="TB_JenisPerniagaanPenjaja_ins" runat="server" CssClass="form-control" />
                                            </div>
                                        </div>
                                    </div>

                                    <div class="row">
                                        <div class="col-md-12">
                                            <div class="form-group">
                                                <label class="form-label-custom">Alamat Aktiviti Penjajaan</label>
                                                <asp:TextBox ID="TB_AlamatPenjajaan_ins" runat="server" TextMode="MultiLine" Rows="2" CssClass="form-control" />
                                            </div>
                                        </div>
                                    </div>

                                    <div class="row">
                                        <div class="col-md-3">
                                            <div class="form-group">
                                                <label class="form-label-custom">Masa Mula Jualan</label>
                                                <asp:TextBox ID="TB_MasaPenjaja1_ins" runat="server" TextMode="Time" CssClass="form-control" />
                                            </div>
                                        </div>

                                        <div class="col-md-3">
                                            <div class="form-group">
                                                <label class="form-label-custom">Masa Tamat Jualan</label>
                                                <asp:TextBox ID="TB_MasaPenjaja2_ins" runat="server" TextMode="Time" CssClass="form-control" />
                                            </div>
                                        </div>

                                        <div class="col-md-3">
                                            <div class="form-group">
                                                <label class="form-label-custom">Jenis Kenderaan (Penjaja Berkenderaan)</label>
                                                <asp:DropDownList ID="DDL_JenisKenderaanPenjaja_ins" CssClass="form-control select2" runat="server"
                                                    DataSourceID="SqlDataSourceJenisKenderaanPenjaja_ins" DataTextField="name" DataValueField="id">
                                                </asp:DropDownList>
                                                <asp:SqlDataSource runat="server" ID="SqlDataSourceJenisKenderaanPenjaja_ins" ConnectionString='<%$ ConnectionStrings:webcon_ConnectionStr %>'
                                                    SelectCommand="SELECT NULL AS id, '-- Sila Pilih --' AS name UNION ALL SELECT id, name 
                                                            FROM TBL_LOOKUPS WHERE lookupgrp_id = 10008 AND status = 1"></asp:SqlDataSource>
                                            </div>
                                        </div>

                                        <div class="col-md-3">
                                            <div class="form-group">
                                                <label class="form-label-custom">No Pendaftaran Kenderaan</label>
                                                <asp:TextBox ID="TB_NoKenderaanPenjaja_ins" runat="server" CssClass="form-control" />
                                            </div>
                                        </div>
                                    </div>
                                </asp:Panel>

                                <%--# Expo #--%>
                                <asp:Panel ID="pnlesen5_ins" runat="server" Visible="False" Enabled="True">
                                    <div class="form-section-header">
                                        <i class="bi bi-calendar-event"></i>
                                        <span>Maklumat Acara / Program</span>
                                    </div>

                                    <div class="row">
                                        <div class="col-md-6">
                                            <div class="form-group">
                                                <label class="form-label-custom">Kategori Acara</label>
                                                <asp:DropDownList ID="DDL_KategoriEkspo_ins" CssClass="form-control select2" style="width: 100%;" runat="server"
                                                    DataSourceID="SqlDataSourceKategoriEkspo_ins" DataTextField="name" DataValueField="id">
                                                </asp:DropDownList>
                                                <asp:SqlDataSource runat="server" ID="SqlDataSourceKategoriEkspo_ins" ConnectionString='<%$ ConnectionStrings:webcon_ConnectionStr %>'
                                                    SelectCommand="SELECT NULL AS id, '-- Sila Pilih --' AS name UNION ALL SELECT id, name FROM TBL_LOOKUPS WHERE lookupgrp_id = 10009 AND status = 1"></asp:SqlDataSource>
                                                <div id="pnlKategoriEkspoLain_ins" runat="server" class="mt-2 pnl-kategori-ekspo-lain" style="display:none;">
                                                    <asp:TextBox ID="TB_KategoriEkspoLain_ins" runat="server" CssClass="form-control" placeholder="Nyatakan Kategori Acara" MaxLength="100"></asp:TextBox>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                    
                                    <div class="row">
                                        <div class="col-md-5">
                                            <div class="form-group">
                                                <label class="form-label-custom">Nama Penganjur</label>
                                                <asp:TextBox ID="TB_PenganjurEkspo_ins" runat="server" CssClass="form-control" />
                                            </div>
                                        </div>

                                        <div class="col-md-4">
                                            <div class="form-group">
                                                <label class="form-label-custom">PIC Penganjur</label>
                                                <asp:TextBox ID="TB_PicEkspo_ins" runat="server" CssClass="form-control" />
                                            </div>
                                        </div>

                                        <div class="col-md-3">
                                            <div class="form-group">
                                                <label class="form-label-custom">No. Tel. PIC</label>
                                                <asp:TextBox ID="TB_NoTel_ins" runat="server" CssClass="form-control" />
                                            </div>
                                        </div>
                                    </div>

                                    <div class="row">
                                        <div class="col-md-12">
                                            <div class="form-group">
                                                <label class="form-label-custom">Alamat Penganjur</label>
                                                <asp:TextBox ID="TB_AlamatPenganjurEkspo_ins" runat="server" TextMode="MultiLine" Rows="2" CssClass="form-control" />
                                            </div>
                                        </div>
                                    </div>

                                    <div class="row">
                                        <div class="col-md-6">
                                            <div class="form-group">
                                                <label class="form-label-custom">Nama Aktiviti / Program</label>
                                                <asp:TextBox ID="TB_NamaEkspo_ins" runat="server" CssClass="form-control" />
                                            </div>
                                        </div>

                                        <div class="col-md-6">
                                            <div class="form-group">
                                                <label class="form-label-custom">Lokasi Program</label>
                                                <asp:TextBox ID="TB_LokasiEkspo_ins" runat="server" TextMode="MultiLine" Rows="2" CssClass="form-control" />
                                            </div>
                                        </div>
                                    </div>

                                    <div class="row">
                                        <div class="col-md-3">
                                            <div class="form-group">
                                                <label class="form-label-custom">Tarikh Mula</label>
                                                <asp:TextBox ID="TB_TarikhEkspo1_ins" runat="server" TextMode="Date" CssClass="form-control" />
                                            </div>
                                        </div>

                                        <div class="col-md-3">
                                            <div class="form-group">
                                                <label class="form-label-custom">Tarikh Tamat</label>
                                                <asp:TextBox ID="TB_TarikhEkspo2_ins" runat="server" TextMode="Date" CssClass="form-control" />
                                            </div>
                                        </div>

                                        <div class="col-md-3">
                                            <div class="form-group">
                                                <label class="form-label-custom">Masa Mula</label>
                                                <asp:TextBox ID="TB_MasaEkspo1_ins" runat="server" TextMode="Time" CssClass="form-control" />
                                            </div>
                                        </div>

                                        <div class="col-md-3">
                                            <div class="form-group">
                                                <label class="form-label-custom">Masa Tamat</label>
                                                <asp:TextBox ID="TB_MasaEkspo2_ins" runat="server" TextMode="Time" CssClass="form-control" />
                                            </div>
                                        </div>
                                    </div>

                                    <div class="row">
                                        <div class="col-md-6">
                                            <div class="form-group">
                                                <label class="form-label-custom">Tentatif Program</label>
                                                <asp:TextBox ID="TB_TentatifEkspo_ins" runat="server" TextMode="MultiLine" Rows="2" CssClass="form-control" />
                                            </div>
                                        </div>

                                        <div class="col-md-6">
                                            <div class="form-group">
                                                <label class="form-label-custom">Selebriti / Penceramah / Artis Yang Dijangka Terlibat</label>
                                                <asp:TextBox ID="TB_JemputanEkspo_ins" runat="server" TextMode="MultiLine" Rows="2" CssClass="form-control" />
                                            </div>
                                        </div>
                                    </div>

                                    <div class="row">
                                        <div class="col-md-6">
                                            <div class="form-group">
                                                <label class="form-label-custom">Kontraktor Pembersihan</label>
                                                <asp:TextBox ID="TB_PembersihanEkspo_ins" runat="server" CssClass="form-control" />
                                            </div>
                                        </div>

                                        <div class="col-md-3">
                                            <div class="form-group">
                                                <label class="form-label-custom">Cadangan Tarikh Mula Pasang Khemah</label>
                                                <asp:TextBox ID="TB_TarikhKhemahEkspo1_ins" runat="server" TextMode="Date" CssClass="form-control" />
                                            </div>
                                        </div>

                                        <div class="col-md-3">
                                            <div class="form-group">
                                                <label class="form-label-custom">Cadangan Tarikh Buka Khemah</label>
                                                <asp:TextBox ID="TB_TarikhKhemahEkspo2_ins" runat="server" TextMode="Date" CssClass="form-control" />
                                            </div>
                                        </div>
                                    </div>
                                </asp:Panel>
                            </div>

                            <div class="card-footer d-flex flex-wrap gap-2 align-items-center">
                                <asp:LinkButton ID="BT_Maklumat" runat="server" CausesValidation="False" Text="Kemaskini" CssClass="btn btn-primary" OnClick="btnSaveInfo_Click">
                                    <i class="bi bi-check-lg me-1"></i> Kemaskini Maklumat
                                </asp:LinkButton>
                            </div>
                        </div>
                    </ContentTemplate>
                </asp:TabPanel>

                <%-- --- Tab 4: Mesyuarat --- --%>
                <asp:TabPanel runat="server" ID="tabMesyuarat" HeaderText="Mesyuarat">
                    <HeaderTemplate>Mesyuarat</HeaderTemplate>
                    <ContentTemplate>
                        <br />
                        <div class="row">
                            <label>Maklumat Mesyuarat</label>
                        </div>
                        <br />

                        <div class="row">
                            <div class="col-md-3">

                                <div class="form-group">
                                    <label>Tarikh Mesyuarat</label>
                                    <asp:TextBox ID="TB_TarikhMesyuarat" runat="server" TextMode="Date" CssClass="form-control" />
                                </div>
                            </div>
                        </div>

                        <div class="row">
                            <div class="col-md-3">

                                <div class="form-group">
                                    <label>No Mesyuarat</label>
                                    <asp:TextBox ID="TB_NoMesyuarat" runat="server" CssClass="form-control" />
                                </div>
                            </div>
                        </div>

                        <br />
                        <div class="row">
                            <div class="col-md-6">

                                <div class="form-group">
                                    <label runat="server">Hantar ke kewangan?</label>
                                    <asp:CheckBox ID="CB_IsPulang" runat="server" OnCheckedChanged="CB_IsPulang_CheckedChanged" AutoPostBack="true" />
                                </div>
                            </div>
                        </div>

                        <asp:Panel runat="server" ID="pnlpulang" Visible="false">
                            <div class="row">
                                <div class="col-md-3">

                                    <div class="form-group">
                                        <label>Tarikh hantar ke kewangan</label>
                                        <asp:TextBox ID="TB_TarikhPulang" runat="server" TextMode="Date" CssClass="form-control" />
                                    </div>
                                </div>
                            </div>
                        </asp:Panel>
                        <br />
                        <div class="row">
                            <div class="col-md-3 text-center">
                                <asp:LinkButton ID="BtnSaveMesyuarat" runat="server" CausesValidation="False" Text="Kemaskini" CssClass="btn btn-warning" OnClick="BtnSaveMesyuarat_Click" />
                            </div>
                        </div>
                        <br />

                    </ContentTemplate>
                </asp:TabPanel>

                <%-- --- Tab 5: Kadar Bayaran --- --%>
                <asp:TabPanel runat="server" ID="tabKadarBayaran" HeaderText="Kadar Bayaran">
                    <HeaderTemplate>Kadar Bayaran</HeaderTemplate>
                    <ContentTemplate>
                        <asp:GridView ID="gvTabBayaran" runat="server" ShowHeaderWhenEmpty="true"
                            AllowSorting="True" AutoGenerateColumns="False" DataKeyNames="KadarBayaran_ID"
                            DataSourceID="SqlDataSourceTabBayaran"
                            CssClass="table table-bordered" Width="100%">
                            <AlternatingRowStyle CssClass="alt" />
                            <Columns>

                                <asp:TemplateField HeaderText="ID" SortExpression="KadarBayaran_ID">
                                    <EditItemTemplate>
                                        <asp:Label ID="Label1" runat="server" Text='<%# Eval("KadarBayaran_ID") %>'></asp:Label>
                                    </EditItemTemplate>
                                    <ItemTemplate>
                                        <asp:Label ID="Label1" runat="server" Text='<%# Bind("KadarBayaran_ID") %>'></asp:Label>
                                    </ItemTemplate>
                                    <HeaderStyle CssClass="styleDisplayNone" />
                                    <ItemStyle CssClass="styleDisplayNone" />
                                </asp:TemplateField>


                                <asp:TemplateField HeaderText="No.">
                                    <ItemTemplate>
                                        <%# Container.DataItemIndex + 1 %>
                                    </ItemTemplate>
                                    <EditItemTemplate>
                                        <%# Container.DataItemIndex + 1 %>
                                    </EditItemTemplate>
                                    <HeaderStyle Width="5%" />
                                </asp:TemplateField>

                                <asp:TemplateField HeaderText="Bayaran">
                                    <ItemTemplate>
                                        <asp:TextBox ID="txtKadarBayaran_Desc" runat="server" Text='<%# Bind("KadarBayaran_Desc") %>' CssClass="form-control" ReadOnly="true" BorderStyle="None"></asp:TextBox><br />
                                        Jabatan/Agensi :
                                        <asp:Label ID="lblJabatanAgensi_Description" runat="server" Text='<%# Eval("JabatanAgensi_Description") %>'></asp:Label>
                                    </ItemTemplate>
                                    <EditItemTemplate>
                                        <asp:TextBox ID="txtKadarBayaran_Desc" runat="server" Text='<%# Bind("KadarBayaran_Desc") %>' onkeyup="this.value=this.value.toUpperCase()" CssClass="form-control"></asp:TextBox>
                                        <asp:RequiredFieldValidator ID="rvKadarBayaran_Desc" runat="server" CssClass="cssRequiredField"
                                            ControlToValidate="txtKadarBayaran_Desc" ErrorMessage="Sila Isi" ValidationGroup="frmEdit" Display="Dynamic"></asp:RequiredFieldValidator>
                                    </EditItemTemplate>
                                    <HeaderStyle Width="55%" HorizontalAlign="Left" />
                                    <ItemStyle HorizontalAlign="Left" />
                                </asp:TemplateField>

                                <asp:TemplateField HeaderText="Jumlah (RM)">
                                    <ItemTemplate>
                                        <asp:Label ID="lblKadarBayaran_Amount" runat="server" Text='<%# Eval("KadarBayaran_Amount", "{0:N2}") %>'></asp:Label>
                                    </ItemTemplate>
                                    <EditItemTemplate>
                                        <asp:TextBox ID="txtKadarBayaran_Amount" runat="server" Text='<%# Bind("KadarBayaran_Amount") %>' CssClass="form-control" type="number"></asp:TextBox>
                                        <asp:RequiredFieldValidator ID="rvKadarBayaran_Amount" runat="server" CssClass="cssRequiredField"
                                            ControlToValidate="txtKadarBayaran_Amount" ErrorMessage="Sila Isi" ValidationGroup="frmEdit" Display="Dynamic"></asp:RequiredFieldValidator>
                                    </EditItemTemplate>
                                    <HeaderStyle Width="25%" />
                                </asp:TemplateField>

                                <asp:TemplateField ShowHeader="True" HeaderText="Pilih?">
                                    <EditItemTemplate>
                                    </EditItemTemplate>
                                    <ItemTemplate>
                                        <asp:CheckBox ID="cbsel" runat="server" Enabled='<%# If(Eval("IsPublish") = False, True, False) %>' Checked='<%# Eval("IsSelect") %>' OnCheckedChanged="cbsel_CheckedChanged" AutoPostBack="true" />
                                    </ItemTemplate>
                                </asp:TemplateField>

                                <asp:TemplateField ShowHeader="False">
                                    <EditItemTemplate>
                                        <div class="d-flex align-items-center justify-content-center gap-1">
                                            <asp:LinkButton ID="LinkButton1" runat="server" CausesValidation="True" CommandName="Update" ToolTip="Simpan" CssClass="btn btn-warning btn-sm btn-action-icon">
                                                <i class="bi bi-check-lg"></i>
                                            </asp:LinkButton>
                                            <asp:LinkButton ID="LinkButton2" runat="server" CausesValidation="False" CommandName="Cancel" ToolTip="Cancel" CssClass="btn btn-default btn-sm btn-action-icon">
                                                <i class="bi bi-x-lg"></i>
                                            </asp:LinkButton>
                                        </div>
                                    </EditItemTemplate>
                                    <ItemTemplate>
                                        <asp:LinkButton ID="lbEdit" runat="server" CausesValidation="False" CommandName="Edit" Text="Kemaskini"
                                            Visible='<%# If(IsDBNull(Eval("KadarBayaran_PermohonanAgensiID")), True, If(Eval("KadarBayaran_PermohonanAgensiID") = Session.Item("sessionEstateId"), True, False)) %>' CssClass="btn btn-warning btn-sm" ToolTip="Kemaskini"></asp:LinkButton>
                                    </ItemTemplate>
                                    <HeaderStyle Width="10%" />
                                    <ItemStyle HorizontalAlign="Center" />
                                </asp:TemplateField>

                                <asp:TemplateField>
                                    <HeaderTemplate>
                                        <asp:LinkButton ID="btnAddNew" runat="server" Text="+" CssClass="btn btn-warning btn-sm" ToolTip="Tambah" OnClick="btnAddNew_Click" />
                                    </HeaderTemplate>
                                    <ItemTemplate>
                                        <asp:LinkButton ID="lbDelete" runat="server" CausesValidation="False" CssClass="btn btn-danger btn-sm"
                                            Visible='<%# If(IsDBNull(Eval("KadarBayaran_PermohonanAgensiID")), True, If(Eval("KadarBayaran_PermohonanAgensiID") = Session.Item("sessionEstateId"), True, False)) %>' CommandName="Delete" Text="Padam" OnClientClick="return confirm('Anda pasti untuk padam rekod ini?');" ToolTip="Padam"></asp:LinkButton>
                                    </ItemTemplate>
                                    <FooterStyle HorizontalAlign="Center" />
                                    <HeaderStyle Width="5%" HorizontalAlign="Center" />
                                    <ItemStyle HorizontalAlign="Center" />
                                </asp:TemplateField>

                            </Columns>

                            <PagerStyle CssClass="pgr" />
                        </asp:GridView>

                        <asp:SqlDataSource ID="SqlDataSourceTabBayaran" runat="server"
                            ConnectionString="<%$ ConnectionStrings:webcon_ConnectionStr %>"
                            SelectCommand=" SELECT a.*,b.JabatanAgensi_Description, c.IsPublish ,isnull(a.KadarBayaran_PermohonanAgensiID,0) as KadarBayaran_PermohonanAgensiID
                        FROM LESEN_KadarBayaran a
                        left join LESEN_JabatanAgensi b on b.JabatanAgensi_ID = a.KadarBayaran_PermohonanAgensiID
                        left join LESEN_Permohonan c on c.Permohonan_ID = a.KadarBayaran_PermohonanID 
                        where KadarBayaran_PermohonanID = @PermohonanID 
                        and case when isnull(b.JabatanAgensi_Type,'J') = 'J' then 0 when cast(@AgensiID as int) &gt; 0 then KadarBayaran_PermohonanAgensiID else 0 end = case when isnull(b.JabatanAgensi_Type,'J') = 'J' then 0 when cast(@AgensiID as int) &gt; 0 then cast(@AgensiID as int) else 0 end 
                        order by CreatedDt asc, KadarBayaran_ID asc"
                            DeleteCommand="DELETE FROM LESEN_KadarBayaran where KadarBayaran_ID = @KadarBayaran_ID "
                            UpdateCommand="UPDATE LESEN_KadarBayaran SET KadarBayaran_Desc = @KadarBayaran_Desc, LastModID = @LastModID, LastModDt = GETDATE(), KadarBayaran_Amount = @KadarBayaran_Amount WHERE (KadarBayaran_ID = @KadarBayaran_ID)">
                            <DeleteParameters>
                                <asp:ControlParameter ControlID="gvTabBayaran" DefaultValue="" Name="KadarBayaran_ID" PropertyName="SelectedValue" />

                            </DeleteParameters>

                            <SelectParameters>
                                <asp:ControlParameter ControlID="GridView1" PropertyName="SelectedDataKey.Values[0]" Name="PermohonanID"></asp:ControlParameter>
                                <asp:SessionParameter SessionField="sessionEstateID" DefaultValue="0" Name="AgensiID"></asp:SessionParameter>

                            </SelectParameters>
                            <UpdateParameters>
                                <asp:Parameter Name="KadarBayaran_Desc" />
                                <asp:SessionParameter Name="LastModID" SessionField="sessionUserName" />
                                <asp:Parameter Name="KadarBayaran_Amount" />
                                <asp:Parameter Name="KadarBayaran_ID" />
                            </UpdateParameters>
                        </asp:SqlDataSource>

                    </ContentTemplate>
                </asp:TabPanel>

                <%-- --- Tab 6: Surat Mohon Ulasan --- --%>
                <asp:TabPanel runat="server" ID="TabSurat" HeaderText="Surat Mohon Ulasan">
                    <HeaderTemplate>Surat</HeaderTemplate>
                    <ContentTemplate>
                        <br />

                        <asp:Panel ID="pnlSuratAuto" runat="server">
                            <div class="row">
                                <div class="col-md-6">
                                    <div class="form-group">
                                        <label>Tandatangan Agensi/Jabatan Dalaman</label>
                                        <asp:DropDownList ID="ddlTandatangan" CssClass="form-control select2" style="width: 100%;" runat="server" AutoPostBack="false"
                                            DataSourceID="sdsSignature" DataTextField="Users_Fullname" DataValueField="Users_Id">
                                        </asp:DropDownList>
                                        <asp:SqlDataSource runat="server" ID="sdsSignature" ConnectionString='<%$ ConnectionStrings:webcon_ConnectionStr %>'
                                            DeleteCommand=""
                                            SelectCommand="select *,
                                                case when (
                                                    select count(*) 
                                                    from LESEN_PermohonanAgensiStaff x 
                                                    inner join LESEN_PermohonanAgensi x2 on x2.PermohonanAgensi_ID = x.PermohonanAgensi_ID
                                                    where x.PermohonanAgensiStaffID_UsersID = a.Users_ID 
                                                    and x2.Permohonan_ID = @Permohonan_ID
                                                ) = 0 then 'false' else 'true' end as isSelect
                                                from TBL_USERS a
                                                INNER JOIN LESEN_JabatanAgensi b ON b.JabatanAgensi_ID = a.estate_id
                                                where a.Users_Enabled=1 
                                                and a.Users_Register=1
                                                and a.Users_IsPenilaian = 1 
                                                and b.JabatanAgensi_IsLesen = 1">
                                            <DeleteParameters>
                                                <asp:Parameter Name="JenisLesenAgensi_ID"></asp:Parameter>
                                            </DeleteParameters>
                                            <SelectParameters>
                                                <asp:ControlParameter ControlID="GridView1" PropertyName="SelectedDataKey.Values[0]" Name="Permohonan_ID"></asp:ControlParameter>
                                                <%--<asp:SessionParameter SessionField="sessionEstateID" DefaultValue="0" Name="AgensiID"></asp:SessionParameter>--%>
                                            </SelectParameters>
                                        </asp:SqlDataSource>

                                    </div>
                                </div>
                            </div>
                            <br />

                            <div class="row">
                                <div class="col-md-6">

                                    <div class="form-group">
                                        <label>Tandatangan Agensi/Jabatan Luar</label>
                                        <asp:DropDownList ID="ddlTandatanganLuar" CssClass="form-control select2" style="width: 100%;" runat="server" AutoPostBack="false"
                                            DataSourceID="sdsSignatureLuar" DataTextField="Users_Fullname" DataValueField="Users_Id">
                                        </asp:DropDownList>
                                        <asp:SqlDataSource runat="server" ID="sdsSignatureLuar" ConnectionString='<%$ ConnectionStrings:webcon_ConnectionStr %>'
                                            DeleteCommand=""
                                            SelectCommand="select *,
                                                        case when (
                                                        select count(*) 
                                                        from LESEN_PermohonanAgensiStaff x 
                                                        inner join LESEN_PermohonanAgensi x2 on x2.PermohonanAgensi_ID = x.PermohonanAgensi_ID
                                                        where x.PermohonanAgensiStaffID_UsersID = a.Users_ID
                                                        and x2.Permohonan_ID = @Permohonan_ID
                                                        ) = 0 then 'false' else 'true' end as isSelect
                                                        from TBL_USERS a
                                                        INNER JOIN LESEN_JabatanAgensi b ON b.JabatanAgensi_ID = a.estate_id
                                                        where a.Users_Enabled=1 
                                                        and a.Users_Register=1
                                                        and a.Users_IsPeraku = 1 
                                                        and b.JabatanAgensi_IsLesen = 1">
                                            <DeleteParameters>
                                                <asp:Parameter Name="JenisLesenAgensi_ID"></asp:Parameter>
                                            </DeleteParameters>
                                            <SelectParameters>
                                                <asp:ControlParameter ControlID="GridView1" PropertyName="SelectedDataKey.Values[0]" Name="Permohonan_ID"></asp:ControlParameter>
                                                <%--<asp:SessionParameter SessionField="sessionEstateID" DefaultValue="0" Name="AgensiID"></asp:SessionParameter>--%>
                                            </SelectParameters>
                                        </asp:SqlDataSource>
                                    </div>
                                </div>
                            </div>
                        </asp:Panel>
                        <br />
                        <div class="row">
                            <div class="col-md-6 text-center">
                                <asp:LinkButton ID="btnSaveLetter" runat="server" CausesValidation="False" Text="Simpan" CssClass="btn btn-warning" OnClick="btnSaveLetter_Click" />
                            </div>
                        </div>
                        <br />
                    </ContentTemplate>
                </asp:TabPanel>

                <%-- --- Tab 7: Jabatan Agensi --- --%>
                <asp:TabPanel runat="server" ID="TabJabatanAgensi" HeaderText="Jabatan Agensi">
                    <HeaderTemplate>Jabatan Agensi</HeaderTemplate>
                    <ContentTemplate>
                        <div class="card">
                            <div class="card-body">

                                <div class="row">
                                    <div class="col-12">
                                        <asp:FormView ID="FormViewMaintenanceTemplate" Width="100%" DefaultMode="Insert" runat="server" DataKeyNames="PermohonanAgensi_ID" DataSourceID="SqlDataSourceFormviewMaintenanceTemplate">
                                            <InsertItemTemplate>
                                                <asp:Panel runat="server">
                                                    <div class="card card-default shadow-none">
                                                        <div class="card-header">
                                                            <h3 class="card-title" style="color: white">Tambah Jabatan Agensi</h3>
                                                        </div>
                                                        <!-- /.card-header -->
                                                        <div class="card-body">
                                                            <div class="row">
                                                                <div class="col-md-6">
                                                                    <div class="form-group">
                                                                        <label>Jabatan Agensi</label>
                                                                        <asp:DropDownList ID="DDL_JabatanAgensi" Text='<%# Bind("JabatanAgensi_ID") %>' CssClass="form-control select2" style="width: 100%;" runat="server"
                                                                            DataSourceID="SqlDataSourceJabatanAgensi" DataTextField="JabatanAgensi_Description" DataValueField="JabatanAgensi_ID">
                                                                        </asp:DropDownList>
                                                                        <asp:SqlDataSource runat="server" ID="SqlDataSourceJabatanAgensi" ConnectionString='<%$ ConnectionStrings:webcon_ConnectionStr %>'
                                                                            SelectCommand="select * from 
                                                                            (select NULL as JabatanAgensi_ID, '-- Sila Pilih --' as JabatanAgensi_Description
                                                                            union all
                                                                            select JabatanAgensi_ID,  JabatanAgensi_Description from LESEN_JabatanAgensi where JabatanAgensi_IsActive=1
                                                                            ) as tbl1 order by JabatanAgensi_Description "></asp:SqlDataSource>
                                                                    </div>
                                                                </div>
                                                                <div class="col-md-2">
                                                                    <br />
                                                                    <asp:LinkButton runat="server" Text="Tambah" CssClass="btn btn-primary" ValidationGroup="insertMaintenanceTemplateForm" CommandName="Insert" ID="LinkButton3" CausesValidation="True" />
                                                                </div>
                                                            </div>
                                                        </div>
                                                    </div>
                                                </asp:Panel>
                                            </InsertItemTemplate>
                                        </asp:FormView>
                                        <br />
                                        <asp:SqlDataSource runat="server" ID="SqlDataSourceFormviewMaintenanceTemplate" ConnectionString='<%$ ConnectionStrings:webcon_ConnectionStr %>'
                                            InsertCommand="INSERT INTO LESEN_PermohonanAgensi(Permohonan_ID, JabatanAgensi_ID, IsMandatory) VALUES (@Permohonan_ID, @JabatanAgensi_ID, 1 ^ @Is24Jam); SELECT @PermohonanAgensi_ID = SCOPE_IDENTITY();"
                                            SelectCommand="SELECT a.PermohonanAgensi_ID, a.Permohonan_ID, a.JabatanAgensi_ID, b.StatusID FROM LESEN_PermohonanAgensi a
                                            INNER JOIN LESEN_Permohonan b ON a.Permohonan_ID = b.Permohonan_ID 
                                            WHERE PermohonanAgensi_ID = @PermohonanAgensi_ID">
                                            <InsertParameters>
                                                <asp:ControlParameter ControlID="GridView1" PropertyName="SelectedValue" Name="Permohonan_ID"></asp:ControlParameter>
                                                <asp:ControlParameter ControlID="GridView1" PropertyName="SelectedDataKey.Values[5]" Name="Is24Jam"></asp:ControlParameter>
                                                <asp:Parameter Name="JabatanAgensi_ID"></asp:Parameter>
                                                <asp:Parameter Name="PermohonanAgensi_ID" Type="Int32" Direction="Output" />
                                            </InsertParameters>
                                            <SelectParameters>
                                                <asp:ControlParameter ControlID="GridViewMaintenanceTemplate" PropertyName="SelectedValue" Name="PermohonanAgensi_ID"></asp:ControlParameter>
                                            </SelectParameters>
                                        </asp:SqlDataSource>
                                    </div>
                                </div>
                                <!-- /.tab-1 Formview -->
                                <div class="row">
                                    <div class="col-12">
                                        <asp:GridView ID="GridViewMaintenanceTemplate" HeaderStyle-ForeColor="Black" CssClass="table table-bordered" AllowPaging="True" ShowHeaderWhenEmpty="True" EmptyDataText="No records Found" AllowSorting="True" runat="server" AutoGenerateColumns="False" DataKeyNames="PermohonanAgensi_ID, JenisLesenIdList, IsMandatory, JabatanAgensi_ID" DataSourceID="SqlDataSourceGridMaintenanceTemplate">
                                            <Columns>
                                                <asp:BoundField DataField="JabatanAgensi_Description" HeaderText="Jabatan Agensi" SortExpression="JabatanAgensi_Description"></asp:BoundField>
                                                <asp:TemplateField HeaderText="ItemID" Visible="false">
                                                    <ItemTemplate>
                                                        <asp:Label ID="itemID" runat="server" Text='<%# Eval("PermohonanAgensi_ID") %>'></asp:Label>
                                                    </ItemTemplate>
                                                </asp:TemplateField>
                                                <asp:TemplateField ShowHeader="True" HeaderText="Tindakan Wajib">
                                                    <EditItemTemplate>
                                                    </EditItemTemplate>
                                                    <ItemTemplate>
                                                        <asp:CheckBox ID="cbman" runat="server" Enabled='<%# If(Eval("StatusID") < 1, True, False) %>' Checked='<%# Eval("IsMandatory") %>' OnCheckedChanged="cbman_CheckedChanged" AutoPostBack="true" />
                                                    </ItemTemplate>
                                                </asp:TemplateField>
                                                <asp:TemplateField HeaderText="Status Dihantar" SortExpression="SendStatus">
                                                    <ItemTemplate>
                                                        <span class='<%# If(Eval("SendStatus") = "Dihantar", "status-pill status-pill-sent", If(Eval("SendStatus") = "Belum Dihantar", "status-pill status-pill-pending", "status-pill status-pill-notrequired")) %>'>
                                                            <i class='<%# If(Eval("SendStatus") = "Dihantar", "bi bi-check-circle-fill status-pill-icon", If(Eval("SendStatus") = "Belum Dihantar", "bi bi-clock-fill status-pill-icon", "bi bi-info-circle-fill status-pill-icon")) %>' aria-hidden="true"></i>
                                                            <span class="status-pill-content">
                                                                <span class="status-pill-label"><%# If(Eval("SendStatus") = "Dihantar", "Telah Dihantar", If(Eval("SendStatus") = "Belum Dihantar", "Belum Dihantar", "Tidak Diperlukan")) %></span>
                                                                <span class="status-pill-description"><%# If(Eval("SendStatus") = "Dihantar", "Surat telah berjaya dihantar", If(Eval("SendStatus") = "Belum Dihantar", "Surat belum dihantar ke agensi", "Tiada tindakan diperlukan")) %></span>
                                                            </span>
                                                        </span>
                                                    </ItemTemplate>
                                                </asp:TemplateField>
                                                <asp:BoundField DataField="ViewStatus" HeaderText="Status Dibaca" SortExpression="ViewStatus"></asp:BoundField>
                                                <asp:TemplateField HeaderText="Ulasan">
                                                    <HeaderStyle HorizontalAlign="Center" />
                                                    <ItemStyle HorizontalAlign="Center" />
                                                    <ItemTemplate>
                                                        <button type="button" title="Lihat Ulasan" onclick="lihatUlasanAgensi(this)"
                                                            class="<%# If(Convert.ToString(Eval("reviewStatusID")) = "3", "btn-ulasan-view ulasan-semula", "btn-ulasan-view") %>"
                                                            style="<%# If(Convert.ToString(Eval("kbReview")).Trim() <> "" OrElse Convert.ToString(Eval("kjReview")).Trim() <> "", "", "display:none") %>"
                                                            data-agensi="<%# HttpUtility.HtmlEncode(Convert.ToString(Eval("JabatanAgensi_Description"))) %>"
                                                            data-status="<%# Convert.ToString(Eval("reviewStatusID")) %>"
                                                            data-kb="<%# HttpUtility.HtmlEncode(Convert.ToString(Eval("kbReview"))) %>"
                                                            data-kj="<%# HttpUtility.HtmlEncode(Convert.ToString(Eval("kjReview"))) %>">
                                                            <i class="bi bi-eye"></i>
                                                        </button>
                                                        <span class="ulasan-none" style="<%# If(Convert.ToString(Eval("kbReview")).Trim() <> "" OrElse Convert.ToString(Eval("kjReview")).Trim() <> "", "display:none", "") %>">&mdash;</span>
                                                    </ItemTemplate>
                                                </asp:TemplateField>
                                                <asp:TemplateField ShowHeader="False">
                                                    <EditItemTemplate>
                                                    </EditItemTemplate>
                                                    <ItemTemplate>
                                                        <asp:LinkButton runat="server" Text="Surat" CommandName="Surat" CausesValidation="False" ID="lbSurat" CssClass="btn btn-warning btn-sm" CommandArgument='<%# Container.DataItemIndex %>'></asp:LinkButton>
                                                        <asp:LinkButton runat="server" CommandName="Delete" Visible='<%# If(IsDBNull(Eval("reviewStatusID")), True, If(Eval("reviewStatusID") <> "2", True, False)) %>' CssClass="btn btn-warning btn-sm" CommandArgument='<%# Container.DataItemIndex %>' OnClientClick="return confirm('Padam pilihan ini?');" title="Delete" CausesValidation="False" ID="lbPadam">Padam</asp:LinkButton>
                                                        <asp:LinkButton runat="server"
                                                            OnClientClick="return confirm('Hantar Untuk Semakan?');"
                                                            CssClass='<%# If(IsDBNull(Eval("reviewStatusID")), "btn btn-warning btn-sm", If(Eval("reviewStatusID") = "1", "btn btn-warning btn-sm Disabled", If(Eval("reviewStatusID") = "2", "btn btn-warning btn-sm Disabled", If(Eval("reviewStatusID") = "3", "btn btn-warning btn-sm", "")))) %>'
                                                            Text='<%# If(IsDBNull(Eval("reviewStatusID")), "Hantar Untuk Semakan", If(Eval("reviewStatusID") = "1", "Dalam Proses Semakan", If(Eval("reviewStatusID") = "2", "Diluluskan", If(Eval("reviewStatusID") = "3", "Semakan Semula", "")))) %>'
                                                            readonly="true"
                                                            Enabled='<%# If(IsDBNull(Eval("reviewStatusID")), True, If(Eval("reviewStatusID") = "1", False, If(Eval("reviewStatusID") = "2", False, If(Eval("reviewStatusID") = "3", True, False)))) %>'
                                                            BackColor='<%# If(IsDBNull(Eval("reviewStatusID")), System.Drawing.ColorTranslator.FromHtml("#87CEEB"), If(Eval("reviewStatusID") = "1", System.Drawing.ColorTranslator.FromHtml("#FFA500"), If(Eval("reviewStatusID") = "2", System.Drawing.ColorTranslator.FromHtml("#00FF00"), If(Eval("reviewStatusID") = "3", System.Drawing.ColorTranslator.FromHtml("#FF0000"), "")))) %>'
                                                            CommandName="review" CausesValidation="False" ID="LinkButton4" CommandArgument='<%# Container.DataItemIndex %>'></asp:LinkButton>

                                                    </ItemTemplate>
                                                </asp:TemplateField>
                                            </Columns>
                                        </asp:GridView>
                                        <asp:SqlDataSource runat="server" ID="SqlDataSourceGridMaintenanceTemplate" ConnectionString='<%$ ConnectionStrings:webcon_ConnectionStr %>'
                                            DeleteCommand="DELETE FROM LESEN_PermohonanAgensi WHERE PermohonanAgensi_ID = @PermohonanAgensi_ID"
                                            SelectCommand="SELECT kbReview,kjReview,reviewStatusID,a.PermohonanAgensi_ID, a.Permohonan_ID, b.JabatanAgensi_ID, b.JabatanAgensi_Description, 
                                            a.StatusID AS StatusAgensi, c.StatusID, a.IsMandatory, c.JenisLesenIdList, 
                                            IIF(ISNULL(a.IsMandatory,0)=0 AND c.StatusID=0, 'Tidak Diperlukan' ,IIF(c.StatusID &gt; 0, 'Dihantar', 'Belum Dihantar')) AS SendStatus, 
                                            IIF(a.totalViews &gt; 0, 'Dibaca', 'Belum Dibaca') AS ViewStatus 
                                            FROM LESEN_PermohonanAgensi a 
                                            INNER JOIN LESEN_JabatanAgensi b ON a.JabatanAgensi_ID = b.JabatanAgensi_ID 
                                            INNER JOIN LESEN_Permohonan c ON a.Permohonan_ID = c.Permohonan_ID 
                                            WHERE a.Permohonan_ID = @Permohonan_ID">
                                            <DeleteParameters>
                                                <asp:Parameter Name="PermohonanAgensi_ID"></asp:Parameter>
                                            </DeleteParameters>
                                            <SelectParameters>
                                                <asp:ControlParameter ControlID="GridView1" PropertyName="SelectedValue" Name="Permohonan_ID"></asp:ControlParameter>
                                            </SelectParameters>
                                        </asp:SqlDataSource>
                                    </div>
                                </div>
                                <!-- /.tab-1 Gridview -->
                            </div>
                        </div>
                    </ContentTemplate>
                </asp:TabPanel>

                <%-- --- Tab 8: Jabatan Agensi Batal --- --%>
                <asp:TabPanel runat="server" ID="TabJabatanAgensiBatal" HeaderText="Jabatan Agensi Batal">
                    <HeaderTemplate>Jabatan Agensi</HeaderTemplate>
                    <ContentTemplate>
                        <div class="card">
                            <div class="card-body">
                                <div class="row">
                                    <div class="col-12">
                                        <asp:GridView ID="GridViewJabatanAgensiBatal" HeaderStyle-ForeColor="Black" CssClass="table table-bordered" AllowPaging="True" ShowHeaderWhenEmpty="True" EmptyDataText="No records Found" AllowSorting="True" runat="server" AutoGenerateColumns="False" DataKeyNames="PermohonanAgensi_ID, JenisLesenIdList, JabatanAgensi_ID, IsMandatory" DataSourceID="SqlDataSourceGridJabatanAgensiBatal">
                                            <Columns>
                                                <asp:BoundField DataField="JabatanAgensi_Description" HeaderText="Jabatan Agensi" SortExpression="JabatanAgensi_Description"></asp:BoundField>
                                                <asp:TemplateField HeaderText="ItemID" Visible="false">
                                                    <ItemTemplate>
                                                        <asp:Label ID="itemID" runat="server" Text='<%# Eval("PermohonanAgensi_ID") %>'></asp:Label>
                                                    </ItemTemplate>
                                                </asp:TemplateField>
                                                <asp:TemplateField ShowHeader="True" HeaderText="Tindakan Wajib">
                                                    <EditItemTemplate>
                                                    </EditItemTemplate>
                                                    <ItemTemplate>
                                                        <asp:CheckBox ID="cbman" runat="server" Enabled='<%# If(Eval("StatusID") < 1, True, False) %>' Checked='<%# Eval("IsMandatory") %>' OnCheckedChanged="cbman_CheckedChanged2" AutoPostBack="true" />
                                                    </ItemTemplate>
                                                </asp:TemplateField>
                                                <asp:TemplateField HeaderText="Status Dihantar" SortExpression="SendStatus">
                                                    <ItemTemplate>
                                                        <span class='<%# If(Eval("SendStatus") = "Dihantar", "status-pill status-pill-sent", If(Eval("SendStatus") = "Belum Dihantar", "status-pill status-pill-pending", "status-pill status-pill-notrequired")) %>'>
                                                            <i class='<%# If(Eval("SendStatus") = "Dihantar", "bi bi-check-circle-fill status-pill-icon", If(Eval("SendStatus") = "BELUM Dihantar", "bi bi-clock-fill status-pill-icon", "bi bi-info-circle-fill status-pill-icon")) %>' aria-hidden="true"></i>
                                                            <span class="status-pill-content">
                                                                <span class="status-pill-label"><%# If(Eval("SendStatus") = "Dihantar", "Telah Dihantar", If(Eval("SendStatus") = "Belum Dihantar", "Belum Dihantar", "Tidak Diperlukan")) %></span>
                                                                <span class="status-pill-description"><%# If(Eval("SendStatus") = "Dihantar", "Surat telah berjaya dihantar", If(Eval("SendStatus") = "Belum Dihantar", "Surat belum dihantar ke agensi", "Tiada tindakan diperlukan")) %></span>
                                                            </span>
                                                        </span>
                                                    </ItemTemplate>
                                                </asp:TemplateField>
                                                <asp:BoundField DataField="ViewStatus" HeaderText="Status Dibaca" SortExpression="ViewStatus"></asp:BoundField>
                                                <asp:TemplateField HeaderText="Ulasan">
                                                    <HeaderStyle HorizontalAlign="Center" />
                                                    <ItemStyle HorizontalAlign="Center" />
                                                    <ItemTemplate>
                                                        <button type="button" title="Lihat Ulasan" onclick="lihatUlasanAgensi(this)"
                                                            class="<%# If(Convert.ToString(Eval("reviewStatusID")) = "3", "btn-ulasan-view ulasan-semula", "btn-ulasan-view") %>"
                                                            style="<%# If(Convert.ToString(Eval("kbReview")).Trim() <> "" OrElse Convert.ToString(Eval("kjReview")).Trim() <> "", "", "display:none") %>"
                                                            data-agensi="<%# HttpUtility.HtmlEncode(Convert.ToString(Eval("JabatanAgensi_Description"))) %>"
                                                            data-status="<%# Convert.ToString(Eval("reviewStatusID")) %>"
                                                            data-kb="<%# HttpUtility.HtmlEncode(Convert.ToString(Eval("kbReview"))) %>"
                                                            data-kj="<%# HttpUtility.HtmlEncode(Convert.ToString(Eval("kjReview"))) %>">
                                                            <i class="bi bi-eye"></i>
                                                        </button>
                                                        <span class="ulasan-none" style="<%# If(Convert.ToString(Eval("kbReview")).Trim() <> "" OrElse Convert.ToString(Eval("kjReview")).Trim() <> "", "display:none", "") %>">&mdash;</span>
                                                    </ItemTemplate>
                                                </asp:TemplateField>
                                                <asp:TemplateField ShowHeader="False">
                                                    <EditItemTemplate>
                                                    </EditItemTemplate>
                                                    <ItemTemplate>
                                                        <asp:LinkButton runat="server" Text="Surat" CommandName="Surat" CausesValidation="False" ID="lbSurat" CssClass="btn btn-warning btn-sm" CommandArgument='<%# Container.DataItemIndex %>'></asp:LinkButton>
                                                        <asp:LinkButton runat="server" CommandName="Delete" Visible='<%# If(IsDBNull(Eval("reviewStatusID")), True, If(Eval("reviewStatusID") <> "2", True, False)) %>' CssClass="btn btn-warning btn-sm" CommandArgument='<%# Container.DataItemIndex %>' OnClientClick="return confirm('Padam pilihan ini?');" title="Delete" CausesValidation="False" ID="lbPadam">Padam</asp:LinkButton>
                                                        <asp:LinkButton runat="server"
                                                            OnClientClick="return confirm('Hantar Untuk Semakan?');"
                                                            CssClass='<%# If(IsDBNull(Eval("reviewStatusID")), "btn btn-warning btn-sm", If(Eval("reviewStatusID") = "1", "btn btn-warning btn-sm Disabled", If(Eval("reviewStatusID") = "2", "btn btn-warning btn-sm Disabled", If(Eval("reviewStatusID") = "3", "btn btn-warning btn-sm", "")))) %>'
                                                            Text='<%# If(IsDBNull(Eval("reviewStatusID")), "Hantar Untuk Semakan", If(Eval("reviewStatusID") = "1", "Dalam Proses Semakan", If(Eval("reviewStatusID") = "2", "Diluluskan", If(Eval("reviewStatusID") = "3", "Semakan Semula", "")))) %>'
                                                            readonly="true"
                                                            Enabled='<%# If(IsDBNull(Eval("reviewStatusID")), True, If(Eval("reviewStatusID") = "1", False, If(Eval("reviewStatusID") = "2", False, If(Eval("reviewStatusID") = "3", True, False)))) %>'
                                                            BackColor='<%# If(IsDBNull(Eval("reviewStatusID")), System.Drawing.ColorTranslator.FromHtml("#87CEEB"), If(Eval("reviewStatusID") = "1", System.Drawing.ColorTranslator.FromHtml("#FFA500"), If(Eval("reviewStatusID") = "2", System.Drawing.ColorTranslator.FromHtml("#00FF00"), If(Eval("reviewStatusID") = "3", System.Drawing.ColorTranslator.FromHtml("#FF0000"), "")))) %>'
                                                            CommandName="review" CausesValidation="False" ID="LinkButton4" CommandArgument='<%# Container.DataItemIndex %>'></asp:LinkButton>

                                                    </ItemTemplate>
                                                </asp:TemplateField>
                                            </Columns>
                                        </asp:GridView>
                                        <asp:SqlDataSource runat="server" ID="SqlDataSourceGridJabatanAgensiBatal" ConnectionString='<%$ ConnectionStrings:webcon_ConnectionStr %>'
                                            DeleteCommand="DELETE FROM LESEN_PermohonanAgensiBatal WHERE PermohonanAgensi_ID = @PermohonanAgensi_ID"
                                            SelectCommand="SELECT kbReview,kjReview,reviewStatusID,a.PermohonanAgensi_ID, a.Permohonan_ID, b.JabatanAgensi_ID, b.JabatanAgensi_Description, 
                                            a.StatusID AS StatusAgensi, c.StatusID, a.IsMandatory, c.JenisLesenIdlist, 
                                            IIF(ISNULL(a.IsMandatory,0)=0 AND c.StatusID=0, 'Tidak Diperlukan' ,IIF(c.StatusID &gt; 0, 'Dihantar', 'Belum Dihantar')) AS SendStatus, 
                                            IIF(a.totalViews &gt; 0, 'Dibaca', 'Belum Dibaca') AS ViewStatus 
                                            FROM LESEN_PermohonanAgensiBatal a 
                                            INNER JOIN LESEN_JabatanAgensi b ON a.JabatanAgensi_ID = b.JabatanAgensi_ID 
                                            INNER JOIN LESEN_Permohonan c ON a.Permohonan_ID = c.Permohonan_ID
                                            WHERE a.Permohonan_ID = @Permohonan_ID">
                                            <DeleteParameters>
                                                <asp:Parameter Name="PermohonanAgensi_ID"></asp:Parameter>
                                            </DeleteParameters>
                                            <SelectParameters>
                                                <asp:ControlParameter ControlID="GridView1" PropertyName="SelectedValue" Name="Permohonan_ID"></asp:ControlParameter>
                                            </SelectParameters>
                                        </asp:SqlDataSource>
                                    </div>
                                </div>
                                <!-- /.tab-1 Gridview -->
                            </div>
                        </div>
                    </ContentTemplate>
                </asp:TabPanel>

                <%-- --- Tab 9: Log Kelulusan --- --%>
                <asp:TabPanel runat="server" ID="TabLog" HeaderText="Log Kelulusan">
                    <HeaderTemplate>Log Kelulusan</HeaderTemplate>
                    <ContentTemplate>
                        <div class="card">
                            <div class="card-body">
                                <div class="status-proses-card" style="border: none; padding: 10px 15px; margin-bottom: 0;">
                                    <div class="status-proses-title">Status Proses</div>
                                    <div class="status-timeline">
                                        <asp:Repeater ID="rptStatusProses" runat="server" DataSourceID="SqlDataSourceLogKelulusan">
                                            <ItemTemplate>
                                                <div class="status-step <%# Eval("StepStatus") %>">
                                                    <div class="status-step-icon">
                                                        <%# StatusProses.StepIcon(Eval("StepGroup"), Eval("ApprStatusID"), Eval("StepStatus")) %>
                                                    </div>
                                                    <div class="status-step-title"><%# Eval("Description") %></div>

                                                    <div class="status-step-agensi" runat="server" visible='<%# Not IsDBNull(Eval("JabatanAgensi_Description")) AndAlso Eval("JabatanAgensi_Description").ToString() <> "" %>'>
                                                        <i class="bi bi-building"></i> <%# Eval("JabatanAgensi_Description") %>
                                                    </div>

                                                    <div class="status-step-date">
                                                        <%# If(Eval("StepStatus").ToString() = "pending", "Belum selesai",
                                                             If(Eval("StepStatus").ToString() = "current" AndAlso IsDBNull(Eval("ApprovalDate")), "Menunggu tindakan", Eval("ApprovalDate", "{0:dd MMM yyyy hh:mm tt}"))) %>
                                                    </div>

                                                    <div class="status-step-actionby" runat="server" visible='<%# (Eval("StepStatus").ToString() = "done" OrElse (Eval("StepStatus").ToString() = "current" AndAlso Not IsDBNull(Eval("ApprovalDate")))) AndAlso Not IsDBNull(Eval("ActionBy")) AndAlso Eval("ActionBy").ToString() <> "" %>'>
                                                        <i class="bi bi-person"></i> <%# Eval("ActionBy") %>
                                                    </div>
                                                    <%# StatusProses.NotaHtml(Eval("Nota"), Eval("NotaKJ")) %>
                                                </div>
                                            </ItemTemplate>
                                        </asp:Repeater>
                                    </div>
                                </div>
                                <asp:SqlDataSource runat="server" ID="SqlDataSourceLogKelulusan" ConnectionString='<%$ ConnectionStrings:webcon_ConnectionStr %>'
                                    SelectCommand="WITH PermohonanData AS (
    SELECT e.Permohonan_ID, e.StatusID, e.IsBatal, e.CreatedDt, e.CreatorID, f.Users_Fullname AS CreatorName,
           ISNULL('Draf' + 
           (SELECT CASE WHEN MIN(ISNULL(reviewStatusID,0)) = 0 THEN ' (Belum Disemak)' 
                        WHEN MIN(ISNULL(reviewStatusID,0)) = 1 THEN ' (Dalam Proses Semakan)'
                        WHEN MIN(ISNULL(reviewStatusID,0)) = 2 THEN ' (Telah Disemak)'
                        WHEN MIN(ISNULL(reviewStatusID,0)) = 3 THEN ' (Semakan Semula)' END
            FROM LESEN_PermohonanAgensi WHERE Permohonan_ID = e.Permohonan_ID),'Draf') AS DrafDesc
    FROM LESEN_Permohonan e
    LEFT JOIN TBL_USERS f ON f.Users_Name = e.CreatorID
    WHERE e.Permohonan_ID = @Permohonan_ID
),
AgensiList AS (
    SELECT pa.JabatanAgensi_ID AS AgensiID, ja.JabatanAgensi_Description, ISNULL(pa.IsMandatory, 1) AS IsMandatory
    FROM LESEN_PermohonanAgensi pa
    JOIN LESEN_JabatanAgensi ja ON ja.JabatanAgensi_ID = pa.JabatanAgensi_ID
    WHERE pa.Permohonan_ID = @Permohonan_ID
    UNION
    SELECT al.AgensiID, ja.JabatanAgensi_Description, 1 AS IsMandatory
    FROM LESEN_ApprovalList al
    JOIN LESEN_JabatanAgensi ja ON ja.JabatanAgensi_ID = al.AgensiID
    WHERE al.Permohonan_ID = @Permohonan_ID AND al.AgensiID IS NOT NULL
),
AgensiNumbered AS (
    SELECT AgensiID, JabatanAgensi_Description, IsMandatory,
           ROW_NUMBER() OVER (ORDER BY AgensiID) AS AgensiNo
    FROM AgensiList
),
StepDef AS (
    SELECT 0 AS StepGroup, 0 AS ApprStatusID, 0 AS SortOrder, 'Draf' AS PendingLabel,
           CAST(NULL AS INT) AS AgensiID, CAST(NULL AS NVARCHAR(255)) AS JabatanAgensi_Description, 1 AS IsMandatory
    WHERE EXISTS (SELECT 1 FROM PermohonanData p WHERE p.StatusID = 0)
    
    UNION ALL
    
    SELECT 1 AS StepGroup, 1 AS ApprStatusID, 1 AS SortOrder, 'Permohonan Baru' AS PendingLabel,
           CAST(NULL AS INT) AS AgensiID, CAST(NULL AS NVARCHAR(255)) AS JabatanAgensi_Description, 1 AS IsMandatory
    
    UNION ALL
    
    SELECT s.StepGroup, s.ApprStatusID, 
           (s.StepGroup * 100) + a.AgensiNo AS SortOrder,
           s.PendingLabel,
           a.AgensiID, a.JabatanAgensi_Description, a.IsMandatory
    FROM (VALUES
        (2, 2, 'Pilih Pegawai Lawatan Tapak Jabatan/Agensi'),
        (3, 3, 'Lawatan Tapak Jabatan/Agensi'),
        (4, 4, 'Pengesah Jabatan/Agensi')
    ) AS s(StepGroup, ApprStatusID, PendingLabel)
    CROSS JOIN AgensiNumbered a
    
    UNION ALL
    
    SELECT s.StepGroup, s.ApprStatusID, s.SortOrder, s.PendingLabel,
           CAST(NULL AS INT) AS AgensiID, CAST(NULL AS NVARCHAR(255)) AS JabatanAgensi_Description, 1 AS IsMandatory
    FROM (VALUES
        (5, 5, 800, 'Pengesah Jabatan Lesen'),
        (6, 6, 810, 'Menunggu Pengesahan'),
        (6, 7, 810, 'Menunggu Pengesahan'),
        (7, 8, 820, 'Peraku Jabatan Lesen'),
        (8, 9, 830, 'Kelulusan Peraku'),
        (8, 10, 830, 'Kelulusan Peraku')
    ) AS s(StepGroup, ApprStatusID, SortOrder, PendingLabel)
),
Actual AS (
    SELECT 
        d.StepGroup, d.SortOrder, d.ApprStatusID, d.PendingLabel,
        d.AgensiID, d.JabatanAgensi_Description, d.IsMandatory,
        CASE 
            WHEN d.ApprStatusID = 0 THEN p.CreatedDt 
            WHEN d.ApprStatusID = 1 AND p.StatusID >= 1 THEN ISNULL(a.ApprovalDate, p.CreatedDt)
            ELSE a.ApprovalDate 
        END AS ApprovalDate,
        a.ApprovalID, 
        CASE WHEN d.ApprStatusID = 0 THEN p.DrafDesc ELSE b.Description END AS Description,
        CASE 
            WHEN d.ApprStatusID = 0 THEN ISNULL(p.CreatorName, p.CreatorID)
            WHEN d.ApprStatusID = 1 THEN ISNULL(dd.Users_Fullname, p.CreatorName)
            WHEN d.ApprStatusID = 3 THEN 
                ISNULL(
                    (SELECT STRING_AGG(d1.Users_Fullname, ', ') FROM LESEN_PermohonanAgensiStaff a1 
                     INNER JOIN LESEN_PermohonanAgensi b1 ON b1.Permohonan_ID = @Permohonan_ID 
                         AND b1.PermohonanAgensi_ID = a1.PermohonanAgensi_ID 
                         AND b1.JabatanAgensi_ID = d.AgensiID
                     INNER JOIN TBL_USERS d1 ON d1.Users_Id = a1.PermohonanAgensiStaffID_UsersID),
                    dd.Users_Fullname
                )
            ELSE dd.Users_Fullname 
        END AS ActionBy,
        p.StatusID AS PermohonanStatusID
    FROM StepDef d
    CROSS JOIN PermohonanData p
    LEFT JOIN ApprovalStatus b ON b.ApprStatusID = d.ApprStatusID
    LEFT JOIN LESEN_ApprovalList a 
        ON a.ApprStatusID = d.ApprStatusID 
        AND a.Permohonan_ID = @Permohonan_ID 
        AND ((d.AgensiID IS NOT NULL AND a.AgensiID = d.AgensiID) OR (d.AgensiID IS NULL AND a.AgensiID IS NULL))
        AND a.ApprovalDate IS NOT NULL
    LEFT JOIN TBL_USERS dd ON dd.Users_Id = a.ApproverID
),
Picked AS (
    SELECT *,
        ROW_NUMBER() OVER (
            PARTITION BY StepGroup, ISNULL(AgensiID, 0)
            ORDER BY CASE WHEN ApprovalDate IS NOT NULL AND ApprStatusID > 0 THEN 0 ELSE 1 END, ApprStatusID
        ) AS rn
    FROM Actual
),
Result AS (
    SELECT StepGroup, SortOrder, AgensiID, IsMandatory,
           CASE WHEN ApprovalDate IS NOT NULL THEN ApprStatusID ELSE NULL END AS ApprStatusID,
           CASE WHEN ApprovalDate IS NOT NULL THEN Description ELSE PendingLabel END AS Description,
           ApprovalDate, ApprovalID, 
           JabatanAgensi_Description, ActionBy,
        CASE 
            WHEN PermohonanStatusID = 0 AND ApprStatusID = 0 THEN 'current'
            WHEN PermohonanStatusID = 0 AND ApprStatusID > 0 THEN 'pending'
            WHEN ApprovalDate IS NOT NULL THEN 'done'
            WHEN PermohonanStatusID IN (6, 9, 10) THEN 'pending'
            WHEN AgensiID IS NOT NULL AND StepGroup = (
                SELECT MIN(p2.StepGroup) FROM Picked p2 
                WHERE p2.rn = 1 AND p2.AgensiID = Picked.AgensiID AND p2.ApprovalDate IS NULL
            ) THEN 'current'
            WHEN StepGroup = 5 AND (
                PermohonanStatusID >= 5 OR NOT EXISTS (
                    SELECT 1 FROM Picked p2 
                    WHERE p2.rn = 1 AND p2.AgensiID IS NOT NULL AND p2.IsMandatory = 1 AND p2.ApprovalDate IS NULL
                )
            ) THEN 'current'
            WHEN StepGroup = 7 AND (
                PermohonanStatusID >= 8 OR EXISTS (
                    SELECT 1 FROM Picked p2 WHERE p2.rn = 1 AND p2.StepGroup = 5 AND p2.ApprovalDate IS NOT NULL
                )
            ) THEN 'current'
            ELSE 'pending'
        END AS StepStatus
    FROM Picked
    WHERE rn = 1
)
SELECT r.*,
    /* Ulasan pegawai atasan untuk rujukan kerani: KB Agensi (4), Pengesah Jabatan Lesen (5), Peraku (8) */
    CASE WHEN r.ApprovalDate IS NULL THEN NULL
         WHEN r.StepGroup = 4 THEN (SELECT TOP 1 CAST(x.PengesahNotaKelulusan AS NVARCHAR(MAX)) FROM LESEN_PermohonanAgensi x WHERE x.Permohonan_ID = @Permohonan_ID AND x.JabatanAgensi_ID = r.AgensiID)
         WHEN r.StepGroup = 5 THEN (SELECT CAST(x.NotaKelulusanPengesah AS NVARCHAR(MAX)) FROM LESEN_Permohonan x WHERE x.Permohonan_ID = @Permohonan_ID)
         WHEN r.StepGroup = 8 THEN (SELECT CAST(x.NotaKelulusan AS NVARCHAR(MAX)) FROM LESEN_Permohonan x WHERE x.Permohonan_ID = @Permohonan_ID)
    END AS Nota,
    CASE WHEN r.ApprovalDate IS NOT NULL AND r.StepGroup = 8 THEN
         (SELECT CASE x.NotaKelulusanKJ WHEN 1 THEN 'Diluluskan' WHEN 2 THEN 'Diluluskan dengan pindaan' WHEN 4 THEN 'Ditolak' WHEN 6 THEN 'Lain-lain' END FROM LESEN_Permohonan x WHERE x.Permohonan_ID = @Permohonan_ID)
    END AS NotaKJ
FROM Result r
WHERE NOT (r.StepGroup IN (6, 8) AND r.StepStatus <> 'done')
ORDER BY r.SortOrder">
                                    <SelectParameters>
                                        <asp:ControlParameter ControlID="GridView1" PropertyName="SelectedValue" Name="Permohonan_ID"></asp:ControlParameter>
                                    </SelectParameters>
                                </asp:SqlDataSource>
                            </div>
                        </div>
                    </ContentTemplate>
                </asp:TabPanel>

                <%-- --- Tab 10: Log Pembatalan --- --%>
                <asp:TabPanel runat="server" ID="TabLogBatal" HeaderText="Log Pembatalan">
                    <HeaderTemplate>Log Pembatalan</HeaderTemplate>
                    <ContentTemplate>
                        <div class="card">
                            <div class="card-body">
                                <div class="status-proses-card" style="border: none; padding: 10px 15px; margin-bottom: 0;">
                                    <div class="status-proses-title">Status Proses</div>
                                    <div class="status-timeline">
                                        <asp:Repeater ID="rptStatusProsesBatal" runat="server" DataSourceID="SqlDataSourceLogBatal">
                                            <ItemTemplate>
                                                <div class="status-step <%# Eval("StepStatus") %>">
                                                    <div class="status-step-icon">
                                                        <%# StatusProses.StepIcon(Eval("StepGroup"), Eval("ApprStatusID"), Eval("StepStatus")) %>
                                                    </div>
                                                    <div class="status-step-title"><%# Eval("Description") %></div>

                                                    <div class="status-step-agensi" runat="server" visible='<%# Not IsDBNull(Eval("JabatanAgensi_Description")) AndAlso Eval("JabatanAgensi_Description").ToString() <> "" %>'>
                                                        <i class="bi bi-building"></i> <%# Eval("JabatanAgensi_Description") %>
                                                    </div>

                                                    <div class="status-step-date">
                                                        <%# If(Eval("StepStatus").ToString() = "pending", "Belum selesai",
                                                             If(Eval("StepStatus").ToString() = "current" AndAlso IsDBNull(Eval("ApprovalDate")), "Menunggu tindakan", Eval("ApprovalDate", "{0:dd MMM yyyy hh:mm tt}"))) %>
                                                    </div>

                                                    <div class="status-step-actionby" runat="server" visible='<%# (Eval("StepStatus").ToString() = "done" OrElse (Eval("StepStatus").ToString() = "current" AndAlso Not IsDBNull(Eval("ApprovalDate")))) AndAlso Not IsDBNull(Eval("ActionBy")) AndAlso Eval("ActionBy").ToString() <> "" %>'>
                                                        <i class="bi bi-person"></i> <%# Eval("ActionBy") %>
                                                    </div>
                                                    <%# StatusProses.NotaHtml(Eval("Nota"), Eval("NotaKJ")) %>
                                                </div>
                                            </ItemTemplate>
                                        </asp:Repeater>
                                    </div>
                                </div>
                                <asp:SqlDataSource runat="server" ID="SqlDataSourceLogBatal" ConnectionString='<%$ ConnectionStrings:webcon_ConnectionStr %>'
                                    SelectCommand="WITH PermohonanData AS (
    SELECT e.Permohonan_ID, e.StatusID, e.IsBatal, e.CreatedDt, e.CreatorID, f.Users_Fullname AS CreatorName,
           ISNULL('Draf' + 
           (SELECT CASE WHEN MIN(ISNULL(reviewStatusID,0)) = 0 THEN ' (Belum Disemak)' 
                        WHEN MIN(ISNULL(reviewStatusID,0)) = 1 THEN ' (Dalam Proses Semakan)'
                        WHEN MIN(ISNULL(reviewStatusID,0)) = 2 THEN ' (Telah Disemak)'
                        WHEN MIN(ISNULL(reviewStatusID,0)) = 3 THEN ' (Semakan Semula)' END
            FROM LESEN_PermohonanAgensiBatal WHERE Permohonan_ID = e.Permohonan_ID),'Draf') AS DrafDesc
    FROM LESEN_Permohonan e
    LEFT JOIN TBL_USERS f ON f.Users_Name = e.CreatorID
    WHERE e.Permohonan_ID = @Permohonan_ID
),
AgensiList AS (
    SELECT pa.JabatanAgensi_ID AS AgensiID, ja.JabatanAgensi_Description, ISNULL(pa.IsMandatory, 1) AS IsMandatory
    FROM LESEN_PermohonanAgensiBatal pa
    JOIN LESEN_JabatanAgensi ja ON ja.JabatanAgensi_ID = pa.JabatanAgensi_ID
    WHERE pa.Permohonan_ID = @Permohonan_ID
    UNION
    SELECT al.AgensiID, ja.JabatanAgensi_Description, 1 AS IsMandatory
    FROM LESEN_ApprovalListBatal al
    JOIN LESEN_JabatanAgensi ja ON ja.JabatanAgensi_ID = al.AgensiID
    WHERE al.Permohonan_ID = @Permohonan_ID AND al.AgensiID IS NOT NULL
),
AgensiNumbered AS (
    SELECT AgensiID, JabatanAgensi_Description, IsMandatory,
           ROW_NUMBER() OVER (ORDER BY AgensiID) AS AgensiNo
    FROM AgensiList
),
StepDef AS (
    SELECT 0 AS StepGroup, 0 AS ApprStatusID, 0 AS SortOrder, 'Draf' AS PendingLabel,
           CAST(NULL AS INT) AS AgensiID, CAST(NULL AS NVARCHAR(255)) AS JabatanAgensi_Description, 1 AS IsMandatory
    WHERE EXISTS (SELECT 1 FROM PermohonanData p WHERE p.StatusID = 0)
    
    UNION ALL
    
    SELECT 1 AS StepGroup, 1 AS ApprStatusID, 1 AS SortOrder, 'Permohonan Baru' AS PendingLabel,
           CAST(NULL AS INT) AS AgensiID, CAST(NULL AS NVARCHAR(255)) AS JabatanAgensi_Description, 1 AS IsMandatory
    
    UNION ALL
    
    SELECT s.StepGroup, s.ApprStatusID, 
           (s.StepGroup * 100) + a.AgensiNo AS SortOrder,
           s.PendingLabel,
           a.AgensiID, a.JabatanAgensi_Description, a.IsMandatory
    FROM (VALUES
        (2, 2, 'Pilih Pegawai Lawatan Tapak Jabatan/Agensi'),
        (3, 3, 'Lawatan Tapak Jabatan/Agensi'),
        (4, 4, 'Pengesah Jabatan/Agensi')
    ) AS s(StepGroup, ApprStatusID, PendingLabel)
    CROSS JOIN AgensiNumbered a
    
    UNION ALL
    
    SELECT s.StepGroup, s.ApprStatusID, s.SortOrder, s.PendingLabel,
           CAST(NULL AS INT) AS AgensiID, CAST(NULL AS NVARCHAR(255)) AS JabatanAgensi_Description, 1 AS IsMandatory
    FROM (VALUES
        (5, 5, 800, 'Pengesah Jabatan Lesen'),
        (6, 6, 810, 'Menunggu Pengesahan'),
        (6, 7, 810, 'Menunggu Pengesahan'),
        (7, 8, 820, 'Peraku Jabatan Lesen'),
        (8, 9, 830, 'Kelulusan Peraku'),
        (8, 10, 830, 'Kelulusan Peraku')
    ) AS s(StepGroup, ApprStatusID, SortOrder, PendingLabel)
),
Actual AS (
    SELECT 
        d.StepGroup, d.SortOrder, d.ApprStatusID, d.PendingLabel,
        d.AgensiID, d.JabatanAgensi_Description, d.IsMandatory,
        CASE 
            WHEN d.ApprStatusID = 0 THEN p.CreatedDt 
            WHEN d.ApprStatusID = 1 AND p.StatusID >= 1 THEN ISNULL(a.ApprovalDate, p.CreatedDt)
            ELSE a.ApprovalDate 
        END AS ApprovalDate,
        a.ApprovalID, 
        CASE WHEN d.ApprStatusID = 0 THEN p.DrafDesc ELSE b.Description END AS Description,
        CASE 
            WHEN d.ApprStatusID = 0 THEN ISNULL(p.CreatorName, p.CreatorID)
            WHEN d.ApprStatusID = 1 THEN ISNULL(dd.Users_Fullname, p.CreatorName)
            WHEN d.ApprStatusID = 3 THEN 
                ISNULL(
                    (SELECT STRING_AGG(d1.Users_Fullname, ', ') FROM LESEN_PermohonanAgensiStaffBatal a1 
                     INNER JOIN LESEN_PermohonanAgensiBatal b1 ON b1.Permohonan_ID = @Permohonan_ID 
                         AND b1.PermohonanAgensi_ID = a1.PermohonanAgensi_ID 
                         AND b1.JabatanAgensi_ID = d.AgensiID
                     INNER JOIN TBL_USERS d1 ON d1.Users_Id = a1.PermohonanAgensiStaffID_UsersID),
                    ISNULL(
                        (SELECT STRING_AGG(d1.Users_Fullname, ', ') FROM LESEN_PermohonanAgensiStaff a1 
                         INNER JOIN LESEN_PermohonanAgensi b1 ON b1.Permohonan_ID = @Permohonan_ID 
                             AND b1.PermohonanAgensi_ID = a1.PermohonanAgensi_ID 
                             AND b1.JabatanAgensi_ID = d.AgensiID
                         INNER JOIN TBL_USERS d1 ON d1.Users_Id = a1.PermohonanAgensiStaffID_UsersID),
                        dd.Users_Fullname
                    )
                )
            ELSE dd.Users_Fullname 
        END AS ActionBy,
        p.StatusID AS PermohonanStatusID
    FROM StepDef d
    CROSS JOIN PermohonanData p
    LEFT JOIN ApprovalStatusBatal b ON b.ApprStatusID = d.ApprStatusID
    LEFT JOIN LESEN_ApprovalListBatal a 
        ON a.ApprStatusID = d.ApprStatusID 
        AND a.Permohonan_ID = @Permohonan_ID 
        AND ((d.AgensiID IS NOT NULL AND a.AgensiID = d.AgensiID) OR (d.AgensiID IS NULL AND a.AgensiID IS NULL))
        AND a.ApprovalDate IS NOT NULL
    LEFT JOIN TBL_USERS dd ON dd.Users_Id = a.ApproverID
),
Picked AS (
    SELECT *,
        ROW_NUMBER() OVER (
            PARTITION BY StepGroup, ISNULL(AgensiID, 0)
            ORDER BY CASE WHEN ApprovalDate IS NOT NULL AND ApprStatusID > 0 THEN 0 ELSE 1 END, ApprStatusID
        ) AS rn
    FROM Actual
),
Result AS (
    SELECT StepGroup, SortOrder, AgensiID, IsMandatory,
           CASE WHEN ApprovalDate IS NOT NULL THEN ApprStatusID ELSE NULL END AS ApprStatusID,
           CASE WHEN ApprovalDate IS NOT NULL THEN Description ELSE PendingLabel END AS Description,
           ApprovalDate, ApprovalID, 
           JabatanAgensi_Description, ActionBy,
        CASE 
            WHEN PermohonanStatusID = 0 AND ApprStatusID = 0 THEN 'current'
            WHEN PermohonanStatusID = 0 AND ApprStatusID > 0 THEN 'pending'
            WHEN ApprovalDate IS NOT NULL THEN 'done'
            WHEN EXISTS (SELECT 1 FROM Picked p2 WHERE p2.rn = 1 AND p2.ApprStatusID IN (6, 9, 10) AND p2.ApprovalDate IS NOT NULL) THEN 'pending'
            WHEN AgensiID IS NOT NULL AND StepGroup = (
                SELECT MIN(p2.StepGroup) FROM Picked p2 
                WHERE p2.rn = 1 AND p2.AgensiID = Picked.AgensiID AND p2.ApprovalDate IS NULL
            ) THEN 'current'
            WHEN StepGroup = 5 AND (
                PermohonanStatusID >= 5 OR NOT EXISTS (
                    SELECT 1 FROM Picked p2 
                    WHERE p2.rn = 1 AND p2.AgensiID IS NOT NULL AND p2.IsMandatory = 1 AND p2.ApprovalDate IS NULL
                )
            ) THEN 'current'
            WHEN StepGroup = 7 AND (
                PermohonanStatusID >= 8 OR EXISTS (
                    SELECT 1 FROM Picked p2 WHERE p2.rn = 1 AND p2.StepGroup = 5 AND p2.ApprovalDate IS NOT NULL
                )
            ) THEN 'current'
            ELSE 'pending'
        END AS StepStatus
    FROM Picked
    WHERE rn = 1
)
SELECT r.*,
    /* Ulasan pegawai atasan untuk rujukan kerani: KB Agensi (4), Pengesah Jabatan Lesen (5), Peraku (8) */
    CASE WHEN r.ApprovalDate IS NULL THEN NULL
         WHEN r.StepGroup = 4 THEN (SELECT TOP 1 CAST(x.PengesahNotaKelulusan AS NVARCHAR(MAX)) FROM LESEN_PermohonanAgensiBatal x WHERE x.Permohonan_ID = @Permohonan_ID AND x.JabatanAgensi_ID = r.AgensiID)
         WHEN r.StepGroup = 5 THEN (SELECT CAST(x.NotaKelulusanPengesahBatal AS NVARCHAR(MAX)) FROM LESEN_Permohonan x WHERE x.Permohonan_ID = @Permohonan_ID)
         WHEN r.StepGroup = 8 THEN (SELECT CAST(x.NotaKelulusanBatal AS NVARCHAR(MAX)) FROM LESEN_Permohonan x WHERE x.Permohonan_ID = @Permohonan_ID)
    END AS Nota,
    CASE WHEN r.ApprovalDate IS NOT NULL AND r.StepGroup = 8 THEN
         (SELECT CASE x.NotaKelulusanKJ WHEN 1 THEN 'Setuju untuk proses pembatalan' WHEN 2 THEN 'Setuju untuk proses pembatalan dengan pindaan' WHEN 3 THEN 'Setuju untuk proses pembatalan dan Wang Deposit dirampas' WHEN 5 THEN 'Setuju untuk proses pembatalan dan Wang Deposit dipulangkan' WHEN 4 THEN 'Pembatalan ditolak' WHEN 6 THEN 'Lain-lain' END FROM LESEN_Permohonan x WHERE x.Permohonan_ID = @Permohonan_ID)
    END AS NotaKJ
FROM Result r
WHERE NOT (r.StepGroup IN (6, 8) AND r.StepStatus <> 'done')
ORDER BY r.SortOrder">
                                    <SelectParameters>
                                        <asp:ControlParameter ControlID="GridView1" PropertyName="SelectedValue" Name="Permohonan_ID"></asp:ControlParameter>
                                    </SelectParameters>
                                </asp:SqlDataSource>
                            </div>
                        </div>
                    </ContentTemplate>
                </asp:TabPanel>

            </asp:TabContainer>

        </div>
    </section>
    <asp:Button ID="ui_btnPageBottom" runat="server" Text="-" Style="margin-left: -999px;" />
    <%--</ContentTemplate>
    </asp:UpdatePanel>--%>

    <%-- =========================================================================
         SECTION 6: Client Scripts (Initializers & QR Modal)
         ========================================================================= --%>
    <script type="text/javascript">
        // =========================================================================
        // FormView1 Validation Guards:
        // Ensure RequiredFieldValidators for insertForm and updateForm only trigger
        // AFTER the user clicks "Simpan" or "Kemaskini".
        // =========================================================================
        var formValidationTriggered = {
            insertForm: false,
            updateForm: false
        };

        function setupValidationGuards() {
            if (typeof window.Page_ClientValidate === 'function' && !window.Page_ClientValidate._isGuarded) {
                var _origPageClientValidate = window.Page_ClientValidate;
                window.Page_ClientValidate = function (validationGroup) {
                    if (validationGroup === 'insertForm' || validationGroup === 'updateForm') {
                        formValidationTriggered[validationGroup] = true;
                    }
                    return _origPageClientValidate.apply(this, arguments);
                };
                window.Page_ClientValidate._isGuarded = true;
            }

            if (typeof window.ValidatorValidate === 'function' && !window.ValidatorValidate._isGuarded) {
                var _origValidatorValidate = window.ValidatorValidate;
                window.ValidatorValidate = function (val, validationGroup, event) {
                    if (!val) return;
                    var grp = val.validationGroup;
                    if (grp === 'insertForm' || grp === 'updateForm') {
                        if (!formValidationTriggered[grp]) {
                            // User has not clicked Simpan / Kemaskini yet; keep valid & hidden
                            val.isvalid = true;
                            if (typeof ValidatorUpdateDisplay === 'function') {
                                ValidatorUpdateDisplay(val);
                            } else {
                                val.style.display = 'none';
                                val.style.visibility = 'hidden';
                            }
                            return;
                        }
                    }
                    return _origValidatorValidate.apply(this, arguments);
                };
                window.ValidatorValidate._isGuarded = true;
            }
        }

        function resetAndHideUnsubmittedValidators() {
            formValidationTriggered.insertForm = false;
            formValidationTriggered.updateForm = false;

            if (typeof Page_Validators !== 'undefined' && Page_Validators && Page_Validators.length) {
                for (var i = 0; i < Page_Validators.length; i++) {
                    var v = Page_Validators[i];
                    if (v && (v.validationGroup === 'insertForm' || v.validationGroup === 'updateForm')) {
                        v.isvalid = true;
                        if (typeof ValidatorUpdateDisplay === 'function') {
                            ValidatorUpdateDisplay(v);
                        } else {
                            v.style.display = 'none';
                            v.style.visibility = 'hidden';
                        }
                    }
                }
                if (typeof ValidatorUpdateIsValid === 'function') {
                    ValidatorUpdateIsValid();
                }
            }
        }

        function initTarikhSebabBatal() {
            function isTargetSebab(val, text) {
                val = (val || '').toString().trim();
                text = (text || '').toString().trim().toLowerCase();
                return (val === '30700' || val === '30701' || val === '30702' ||
                        text === 'notis' || text === 'tindakan polis' || text === 'ulasan teknikal');
            }

            function checkVisibility(animate) {
                var $pnl = $('[id$="pnlbatalTarikh"]');
                if (!$pnl.length) return;

                var $ddl2 = $('select[id$="DDL_SebabBatal2"]');
                var $ddl1 = $('select[id$="DDL_SebabBatal1"]');

                var val = '';
                var text = '';

                if ($ddl2.length && $ddl2.closest('[id$="pnlbatal4"]').is(':visible')) {
                    val = $ddl2.val();
                    text = $ddl2.find('option:selected').text();
                } else if ($ddl1.length && $ddl1.closest('[id$="pnlbatal3"]').is(':visible')) {
                    val = $ddl1.val();
                    text = $ddl1.find('option:selected').text();
                } else if ($ddl2.length && $ddl2.val()) {
                    val = $ddl2.val();
                    text = $ddl2.find('option:selected').text();
                }

                if (isTargetSebab(val, text)) {
                    if (animate) {
                        $pnl.slideDown(200);
                    } else {
                        $pnl.show();
                    }
                } else {
                    if (animate) {
                        $pnl.slideUp(200);
                    } else {
                        $pnl.hide();
                    }
                }
            }

            $(document).off('change.tarikhBatal select2:select.tarikhBatal select2:clear.tarikhBatal', 'select[id$="DDL_SebabBatal2"], select[id$="DDL_SebabBatal1"]')
                       .on('change.tarikhBatal select2:select.tarikhBatal select2:clear.tarikhBatal', 'select[id$="DDL_SebabBatal2"], select[id$="DDL_SebabBatal1"]', function () {
                           checkVisibility(true);
                       });

            $(document).off('change.tarikhBatalJenis select2:select.tarikhBatalJenis', 'select[id$="DDL_JenisBatal"]')
                       .on('change.tarikhBatalJenis select2:select.tarikhBatalJenis', 'select[id$="DDL_JenisBatal"]', function () {
                           checkVisibility(false);
                       });

            checkVisibility(false);
        }

        function initKategoriEkspoLain() {
            function checkKategori($ddl) {
                if (!$ddl || !$ddl.length) return;
                var text = ($ddl.find('option:selected').text() || '').trim().toUpperCase();
                var $pnl = $ddl.closest('.form-group').find('.pnl-kategori-ekspo-lain');
                if (text === 'LAIN-LAIN') {
                    $pnl.slideDown(150);
                } else {
                    $pnl.hide();
                }
            }

            $('select[id$="DDL_KategoriEkspo"], select[id$="DDL_KategoriEkspo_ins"]').each(function () {
                var $ddl = $(this);
                checkKategori($ddl);

                $ddl.off('change.kategoriEkspo select2:select.kategoriEkspo select2:clear.kategoriEkspo')
                    .on('change.kategoriEkspo select2:select.kategoriEkspo select2:clear.kategoriEkspo', function () {
                        checkKategori($(this));
                    });
            });

            $(document).off('change.kategoriEkspoDoc select2:select.kategoriEkspoDoc', 'select[id$="DDL_KategoriEkspo"], select[id$="DDL_KategoriEkspo_ins"]')
                       .on('change.kategoriEkspoDoc select2:select.kategoriEkspoDoc', 'select[id$="DDL_KategoriEkspo"], select[id$="DDL_KategoriEkspo_ins"]', function () {
                        checkKategori($(this));
                       });
        }

        function initBakaLain() {
            function checkBaka($ddl) {
                if (!$ddl || !$ddl.length) return;
                var text = ($ddl.find('option:selected').text() || '').trim().toUpperCase();
                var $pnl = $ddl.closest('.form-group').find('.pnl-baka-lain');
                if (text === 'LAIN-LAIN') {
                    $pnl.slideDown(150);
                } else {
                    $pnl.hide();
                }
            }

            $('select[id$="DDL_BakaAnjing1"], select[id$="DDL_BakaAnjing1_ins"]').each(function () {
                var $ddl = $(this);
                checkBaka($ddl);

                $ddl.off('change.bakaLain select2:select.bakaLain select2:clear.bakaLain')
                    .on('change.bakaLain select2:select.bakaLain select2:clear.bakaLain', function () {
                        checkBaka($(this));
                    });
            });

            $(document).off('keypress.bakaLain', 'input[id*="TB_BakaLain1"]')
                       .on('keypress.bakaLain', 'input[id*="TB_BakaLain1"]', function (e) {
                           if (e.ctrlKey || e.altKey || e.metaKey || (e.key && e.key.length > 1)) {
                               return true;
                           }
                           var char = e.key || String.fromCharCode(e.which || e.keyCode);
                           if (!/^[a-zA-Z\s]$/.test(char)) {
                               e.preventDefault();
                               return false;
                           }
                       });

            $(document).off('input.bakaLain paste.bakaLain', 'input[id*="TB_BakaLain1"]')
                       .on('input.bakaLain paste.bakaLain', 'input[id*="TB_BakaLain1"]', function () {
                           var $el = $(this);
                           setTimeout(function () {
                               var clean = $el.val().replace(/[^a-zA-Z\s]/g, '');
                               if ($el.val() !== clean) {
                                   $el.val(clean);
                               }
                           }, 0);
                       });
        }

        $(document).ready(function () {
            initTarikhSebabBatal();
            initBakaLain();
            initKategoriEkspoLain();
            setupValidationGuards();
            resetAndHideUnsubmittedValidators();
            initFilterCollapse();
        });

        function pageLoad() {
            initTarikhSebabBatal();
            initBakaLain();
            initKategoriEkspoLain();
            setupValidationGuards();
            resetAndHideUnsubmittedValidators();
            initPembetulanDiffFilter();
            initFilterCollapse();

            $(function () {
                $('.datepicker').datepicker({
                    dateFormat: 'dd/mm/yy',
                    defaultDate: new Date()
                });

                // Initialize Select2 Elements
                // "select.select2" sahaja: span .select2-container yang dicipta oleh select2
                // juga ada kelas "select2"; kalau di-init semula ia dapat select2-hidden-accessible
                // (tinggi 1px, clip) dan dropdown nampak kosong
                $('select.select2').each(function () {
                    var $el = $(this);
                    var ph = $el.attr('data-placeholder') || undefined;
                    var isMultiple = $el.prop('multiple');
                    $el.select2({
                        width: '100%',
                        dropdownAutoWidth: false,
                        placeholder: ph,
                        closeOnSelect: !isMultiple
                    });
                });
                $('.select2bs4').each(function () {
                    $(this).select2({
                        theme: 'bootstrap4',
                        width: '100%',
                        dropdownAutoWidth: false
                    });
                });

                // Datemasks
                $('#datemask').inputmask('dd/mm/yyyy', { 'placeholder': 'dd/mm/yyyy' });
                $('#datemask2').inputmask('mm/dd/yyyy', { 'placeholder': 'mm/dd/yyyy' });
                $('[data-mask]').inputmask();
            });
        }

        // Dynamically lock opened dropdown width to match the dropdownlist size exactly
        $(document).on('select2:open', function (e) {
            var $target = $(e.target);
            var $container = null;
            if ($target.data('select2') && $target.data('select2').$container) {
                $container = $target.data('select2').$container;
            } else {
                $container = $target.next('.select2-container');
                if (!$container.length) {
                    $container = $target.siblings('.select2-container');
                }
            }

            if ($container && $container.length) {
                var width = $container.outerWidth();
                if (width > 0) {
                    var $open = $('.select2-container--open');
                    $open.css({
                        'width': width + 'px',
                        'min-width': width + 'px',
                        'max-width': width + 'px'
                    });
                    $open.find('.select2-dropdown').css({
                        'width': width + 'px',
                        'min-width': width + 'px',
                        'max-width': width + 'px'
                    });
                }
            }
        });

        function printQrOnly() {
            var printContents = document.getElementById('qrPrintArea').innerHTML;
            var printWindow = window.open('', '_blank', 'width=400,height=500');
            printWindow.document.write('<html><head><title>Cetak QR Code</title></head><body style="text-align:center; padding-top:40px;">' + printContents + '</body></html>');
            printWindow.document.close();
            printWindow.focus();
            printWindow.print();
            printWindow.close();
        }

        function closeQrModal() {
            if (typeof $ !== 'undefined' && $.fn.modal) {
                $('#modalQrCode').modal('hide');
            } else if (typeof bootstrap !== 'undefined') {
                var modalEl = document.getElementById('modalQrCode');
                var modalInstance = bootstrap.Modal.getInstance(modalEl);
                if (modalInstance) modalInstance.hide();
            }
        }

        function printBantingQrOnly() {
            var printContents = document.getElementById('bantingQrPrintArea').innerHTML;
            var printWindow = window.open('', '_blank', 'width=520,height=620');
            printWindow.document.write('<html><head><title>Cetak Kod QR Banting</title>');
            printWindow.document.write('<style>');
            printWindow.document.write('body { font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, Arial, sans-serif; text-align: center; padding: 25px; margin: 0; }');
            printWindow.document.write('.badge { display: inline-block; padding: 4px 8px; font-size: 13px; font-weight: bold; background: #007bff; color: #fff; border-radius: 4px; }');
            printWindow.document.write('.row { display: flex; margin-bottom: 6px; text-align: left; }');
            printWindow.document.write('.col-4 { width: 35%; font-size: 12px; font-weight: bold; color: #555; }');
            printWindow.document.write('.col-8 { width: 65%; font-size: 12px; color: #222; }');
            printWindow.document.write('img { max-width: 220px; height: auto; }');
            printWindow.document.write('@media print { body { padding: 10px; } }');
            printWindow.document.write('</style></head><body>');
            printWindow.document.write('<div style="border: 2px dashed #007bff; border-radius: 8px; padding: 20px; max-width: 360px; margin: 0 auto;">');
            printWindow.document.write('<h4 style="margin: 0 0 10px 0; color: #007bff;">KOD QR BANTING / SEPANDUK</h4>');
            printWindow.document.write(printContents);
            printWindow.document.write('</div>');
            printWindow.document.write('</body></html>');
            printWindow.document.close();
            printWindow.focus();
            setTimeout(function () {
                printWindow.print();
                printWindow.close();
            }, 300);
        }

        function cleanupModalBackdrops() {
            document.querySelectorAll('.modal-backdrop').forEach(function (el) {
                el.remove();
            });
            document.body.classList.remove('modal-open');
            document.body.style.overflow = '';
            document.body.style.paddingRight = '';
        }

        function lihatUlasanAgensi(btn) {
            var modalEl = document.getElementById('modalUlasanAgensi');
            if (!modalEl || !btn) return;
            var kb = (btn.getAttribute('data-kb') || '').trim();
            var kj = (btn.getAttribute('data-kj') || '').trim();
            var st = btn.getAttribute('data-status') || '';
            var label = { '1': 'Dalam Proses Semakan', '2': 'Diluluskan', '3': 'Semakan Semula' };

            document.getElementById('ulasanAgensiNama').textContent = btn.getAttribute('data-agensi') || '';
            var badge = document.getElementById('ulasanStatusBadge');
            badge.textContent = label[st] || '';
            badge.className = 'ulasan-badge' + (label[st] ? ' st-' + st : '');
            badge.style.display = label[st] ? '' : 'none';

            var tKb = document.getElementById('ulasanTeksKb');
            tKb.textContent = kb || 'Tiada ulasan.';
            tKb.classList.toggle('kosong', !kb);
            document.getElementById('ulasanTeksKj').textContent = kj;
            document.getElementById('ulasanBlokKj').style.display = kj ? '' : 'none';

            cleanupModalBackdrops();
            if (typeof bootstrap !== 'undefined' && bootstrap.Modal) {
                var inst = bootstrap.Modal.getOrCreateInstance ? bootstrap.Modal.getOrCreateInstance(modalEl) : new bootstrap.Modal(modalEl);
                inst.show();
            } else if (typeof $ !== 'undefined' && $.fn.modal) {
                $('#modalUlasanAgensi').modal('show');
            }
            modalEl.removeEventListener('hidden.bs.modal', cleanupModalBackdrops);
            modalEl.addEventListener('hidden.bs.modal', cleanupModalBackdrops);
        }

        function showSuratBalasanModal() {
            var modalEl = document.getElementById('modalSuratBalasan');
            if (!modalEl) return;

            // Clean up any orphaned backdrops left behind by UpdatePanel partial postback
            cleanupModalBackdrops();

            if (typeof bootstrap !== 'undefined' && bootstrap.Modal) {
                var modalInstance = bootstrap.Modal.getOrCreateInstance ? bootstrap.Modal.getOrCreateInstance(modalEl) : new bootstrap.Modal(modalEl);
                modalInstance.show();
            } else if (typeof $ !== 'undefined' && $.fn.modal) {
                $('#modalSuratBalasan').modal('show');
            }

            modalEl.removeEventListener('hidden.bs.modal', cleanupModalBackdrops);
            modalEl.addEventListener('hidden.bs.modal', cleanupModalBackdrops);
        }

        function closeSuratBalasanModal() {
            var modalEl = document.getElementById('modalSuratBalasan');
            if (modalEl) {
                if (typeof bootstrap !== 'undefined' && bootstrap.Modal) {
                    var modalInstance = bootstrap.Modal.getInstance(modalEl);
                    if (modalInstance) {
                        modalInstance.hide();
                    }
                } else if (typeof $ !== 'undefined' && $.fn.modal) {
                    $('#modalSuratBalasan').modal('hide');
                }
                modalEl.classList.remove('show');
                modalEl.style.display = 'none';
                modalEl.setAttribute('aria-hidden', 'true');
                modalEl.removeAttribute('aria-modal');
                modalEl.removeAttribute('role');
            }
            cleanupModalBackdrops();
            setTimeout(cleanupModalBackdrops, 350);
        }

        function _unusedHelper1() {
        }

        function _tempCloseSuratBalasanModal() {
            var modalEl = document.getElementById('modalSuratBalasan');
            if (modalEl) {
                if (typeof bootstrap !== 'undefined' && bootstrap.Modal) {
                    var modalInstance = bootstrap.Modal.getInstance(modalEl);
                    if (modalInstance) {
                        modalInstance.hide();
                    }
                } else if (typeof $ !== 'undefined' && $.fn.modal) {
                    $('#modalSuratBalasan').modal('hide');
                }
                modalEl.classList.remove('show');
                modalEl.style.display = 'none';
                modalEl.setAttribute('aria-hidden', 'true');
                modalEl.removeAttribute('aria-modal');
                modalEl.removeAttribute('role');
            }
            cleanupModalBackdrops();
            setTimeout(cleanupModalBackdrops, 350);
        }

        function _unusedOldShowSuratBalasanModal() {
            var modalEl = document.getElementById('modalSuratBalasan');
            if (!modalEl) return;
            if (typeof $ !== 'undefined' && $.fn.modal) {
                $('#modalSuratBalasan').modal('show');
            } else if (typeof bootstrap !== 'undefined' && bootstrap.Modal) {
                var modalInstance = bootstrap.Modal.getOrCreateInstance ? bootstrap.Modal.getOrCreateInstance(modalEl) : new bootstrap.Modal(modalEl);
                modalInstance.show();
            }
        }

        function _tempCloseSuratBalasanModal() {
            var modalEl = document.getElementById('modalSuratBalasan');
            if (!modalEl) return;
            if (typeof $ !== 'undefined' && $.fn.modal) {
                $('#modalSuratBalasan').modal('hide');
            } else if (typeof bootstrap !== 'undefined' && bootstrap.Modal) {
                var modalInstance = bootstrap.Modal.getInstance(modalEl);
                if (modalInstance) modalInstance.hide();
            }
        }

        function closeBantingQrModal() {
            if (typeof $ !== 'undefined' && $.fn.modal) {
                $('#modalBantingQrCode').modal('hide');
            } else if (typeof bootstrap !== 'undefined') {
                var modalEl = document.getElementById('modalBantingQrCode');
                var modalInstance = bootstrap.Modal.getInstance(modalEl);
                if (modalInstance) modalInstance.hide();
            }
        }

        function toggleLokasiEdit(el, isEdit) {
            var header = el.closest('.lokasi-card-header');
            if (!header) return false;

            var viewPanel = header.querySelector('.lokasi-view-panel');
            var editPanel = header.querySelector('.lokasi-edit-panel');
            var actionsView = header.querySelector('.lokasi-actions-view');
            var actionsEdit = header.querySelector('.lokasi-actions-edit');
            var input = editPanel ? editPanel.querySelector('.lokasi-edit-input') : null;
            var displayText = viewPanel ? viewPanel.querySelector('.lokasi-text') : null;

            if (isEdit) {
                if (viewPanel) {
                    viewPanel.classList.add('d-none');
                    viewPanel.classList.remove('d-flex');
                }
                if (actionsView) {
                    actionsView.classList.add('d-none');
                    actionsView.classList.remove('d-inline-flex');
                }
                if (editPanel) {
                    editPanel.classList.remove('d-none');
                    editPanel.classList.add('d-flex');
                }
                if (actionsEdit) {
                    actionsEdit.classList.remove('d-none');
                    actionsEdit.classList.add('d-inline-flex');
                }
                if (input && displayText) {
                    input.value = displayText.textContent.trim();
                    input.focus();
                    input.select();
                }
            } else {
                if (editPanel) {
                    editPanel.classList.add('d-none');
                    editPanel.classList.remove('d-flex');
                }
                if (actionsEdit) {
                    actionsEdit.classList.add('d-none');
                    actionsEdit.classList.remove('d-inline-flex');
                }
                if (viewPanel) {
                    viewPanel.classList.remove('d-none');
                    viewPanel.classList.add('d-flex');
                }
                if (actionsView) {
                    actionsView.classList.remove('d-none');
                    actionsView.classList.add('d-inline-flex');
                }
                if (input && displayText) {
                    input.value = displayText.textContent.trim();
                }
            }
            return false;
        }

        function onLokasiEditKey(event, input) {
            if (event.key === 'Enter') {
                event.preventDefault();
                var header = input.closest('.lokasi-card-header');
                if (header) {
                    var saveBtn = header.querySelector('.btn-save-lokasi');
                    if (saveBtn) {
                        saveBtn.click();
                    }
                }
            } else if (event.key === 'Escape') {
                event.preventDefault();
                toggleLokasiEdit(input, false);
            }
        }

        // =========================================================================
        // Pembetulan Maklumat Permohonan - Differences Filter & Detection Engine
        // =========================================================================
        function initPembetulanDiffFilter() {
            var $card = $('#cardPembetulanMaklumat');
    var $tabMaklumat = $('#tabMaklumat').length ? $('#tabMaklumat') : $('[id$="tabMaklumat"]');
    var $formView = $('#FormView1').length ? $('#FormView1') : $('[id$="FormView1"]');

           if (!$card.length || !$tabMaklumat.length || !$formView.length) {
                return;
            }

            var aliasMap = {};

            var skipInputIds = [
                'TB_SaizIklan1_ins', 'DDL_Iklan1_ins', 'TB_UnitIklan1_ins',
                'DDL_BakaAnjing1_ins', 'TB_Jantan1_ins', 'TB_Betina1_ins', 'TB_JantanMandul1_ins', 'TB_BetinaMandul1_ins'
            ];

            function normalizeVal(val) {
                if (val === null || val === undefined) return '';
                return String(val).replace(/\r\n/g, '\n').replace(/\r/g, '\n').trim();
            }

            function isEquivalentBlank(v) {
                return v === '' || v === '-' || v === '0' || v === '-- Sila Pilih --' || v === 'NULL';
            }

            function areDatesEqual(d1, d2) {
                if (!d1 || !d2) return false;
                var t1 = Date.parse(d1);
                var t2 = Date.parse(d2);
                return !isNaN(t1) && !isNaN(t2) && t1 === t2;
            }

            var diffCount = 0;

            // 1. Process regular fields in tabMaklumat
            var $allInsInputs = $tabMaklumat.find('input[id$="_ins"], textarea[id$="_ins"], select[id$="_ins"]');

            $allInsInputs.each(function () {
                var $insInput = $(this);
                if ($insInput.attr('type') === 'hidden') return;

                var rawId = $insInput.attr('id') || '';
                var lastIdPart = rawId.indexOf('$') !== -1 ? rawId.split('$').pop() : rawId.split('_').slice(-2).join('_');
                if (lastIdPart.indexOf('_ins') === -1) {
                    var parts = rawId.split('_');
                    lastIdPart = parts[parts.length - 1] === 'ins' ? parts[parts.length - 2] + '_ins' : parts[parts.length - 1];
                }

                if (skipInputIds.indexOf(lastIdPart) !== -1) return;

                var targetBaseId = aliasMap[lastIdPart] || lastIdPart.replace(/_ins$/, '');

                var $origCtrl = $formView.find('[id$="_' + targetBaseId + '"]').not('[id$="_ins"]');
                if (!$origCtrl.length) {
                    $origCtrl = $('[id$="_' + targetBaseId + '"]').not('[id*="tabMaklumat"]').not('[id$="_ins"]');
                }

                var valIns = normalizeVal($insInput.val());
                var valOrig = $origCtrl.length ? normalizeVal($origCtrl.val()) : '';

                var isDiff = false;
                if ($origCtrl.length) {
                    if (areDatesEqual(valIns, valOrig)) {
                        isDiff = false;
                    } else if (isEquivalentBlank(valIns) && isEquivalentBlank(valOrig)) {
                        isDiff = false;
                    } else if (valIns.toLowerCase() === valOrig.toLowerCase()) {
                        isDiff = false;
                    } else {
                        isDiff = true;
                    }
                }

                var $fieldCol = $insInput.closest('[class*="col-"]');
                if (!$fieldCol.length) $fieldCol = $insInput.parent();

                if (isDiff) {
                    diffCount++;
                    $fieldCol.attr('data-has-diff', 'true');
                    $fieldCol.addClass('field-has-diff');

                    var $label = $fieldCol.find('label.form-label-custom');
                    if ($label.length && !$label.find('.badge-diff-status').length) {
                        $label.append('<span class="badge-diff-status ms-2"><i class="bi bi-pencil-fill me-1"></i>Diubah</span>');
                    }

                    var displayOrig = valOrig;
                    if ($origCtrl.is('select') && $origCtrl[0].selectedIndex >= 0) {
                        var opt = $origCtrl[0].options[$origCtrl[0].selectedIndex];
                        if (opt && opt.text && !isEquivalentBlank(opt.text)) displayOrig = opt.text;
                    }
                    if (!displayOrig || displayOrig === '') displayOrig = '(Tiada / Kosong)';

                    $fieldCol.find('.hint-orig-val').remove();
                    var $hint = $('<div class="hint-orig-val"><i class="bi bi-clock-history me-1 text-secondary"></i><span>Asal di FormView1:</span> <span class="badge-orig" title="' + $('<div>').text(displayOrig).html() + '">' + $('<div>').text(displayOrig).html() + '</span></div>');
                    $insInput.after($hint);
                } else {
                    $fieldCol.attr('data-has-diff', 'false');
                    $fieldCol.removeClass('field-has-diff');
                    $fieldCol.find('.badge-diff-status').remove();
                    $fieldCol.find('.hint-orig-val').remove();
                }
            });

            // 2. Process list sections (Iklan, Anjing)
            // (a) Papan Iklan
            var hfIklanSaizIns = $('[id$="HF_SaizIklanList_ins"]').val() || '';
            var hfIklanSaizOrig = $('[id$="HF_SaizIklanList"]').not('[id$="_ins"]').val() || '';
            var hfIklanCahayaIns = $('[id$="HF_CahayaIklanList_ins"]').val() || '';
            var hfIklanCahayaOrig = $('[id$="HF_CahayaIklanList"]').not('[id$="_ins"]').val() || '';
            var hfIklanUnitIns = $('[id$="HF_UnitIklanList_ins"]').val() || '';
            var hfIklanUnitOrig = $('[id$="HF_UnitIklanList"]').not('[id$="_ins"]').val() || '';

            var isIklanDiff = (normalizeVal(hfIklanSaizIns) !== normalizeVal(hfIklanSaizOrig)) ||
                              (normalizeVal(hfIklanCahayaIns) !== normalizeVal(hfIklanCahayaOrig)) ||
                              (normalizeVal(hfIklanUnitIns) !== normalizeVal(hfIklanUnitOrig));

            var $iklanTable = $('[id$="gvIklanList_ins"]').closest('[class*="col-"]');
            var $iklanAddRow = $tabMaklumat.find('#TB_SaizIklan1_ins, [id$="TB_SaizIklan1_ins"]').closest('.row');
            if ($iklanTable.length) {
                if (isIklanDiff) {
                    diffCount++;
                    $iklanTable.attr('data-has-diff', 'true');
                    $iklanTable.addClass('table-has-diff');
                    if ($iklanAddRow.length) $iklanAddRow.attr('data-has-diff', 'true');
                } else {
                    $iklanTable.attr('data-has-diff', 'false');
                    $iklanTable.removeClass('table-has-diff');
                    if ($iklanAddRow.length) $iklanAddRow.attr('data-has-diff', 'false');
                }
            }

            // (b) Anjing List
            var hfAnjingBakaIns = $('[id$="HF_BakaAnjingList_ins"]').val() || '';
            var hfAnjingBakaOrig = $('[id$="HF_BakaAnjingList"]').not('[id$="_ins"]').val() || '';
            var hfAnjingJantanIns = $('[id$="HF_AnjingJantanList_ins"]').val() || '';
            var hfAnjingJantanOrig = $('[id$="HF_AnjingJantanList"]').not('[id$="_ins"]').val() || '';
            var hfAnjingBetinaIns = $('[id$="HF_AnjingBetinaList_ins"]').val() || '';
            var hfAnjingBetinaOrig = $('[id$="HF_AnjingBetinaList"]').not('[id$="_ins"]').val() || '';

            var isAnjingDiff = (normalizeVal(hfAnjingBakaIns) !== normalizeVal(hfAnjingBakaOrig)) ||
                               (normalizeVal(hfAnjingJantanIns) !== normalizeVal(hfAnjingJantanOrig)) ||
                               (normalizeVal(hfAnjingBetinaIns) !== normalizeVal(hfAnjingBetinaOrig));

            var $anjingTable = $('[id$="gvAnjingList_ins"]').closest('[class*="col-"]');
            var $anjingAddRow = $tabMaklumat.find('#DDL_BakaAnjing1_ins, [id$="DDL_BakaAnjing1_ins"]').closest('.row');
            if ($anjingTable.length) {
                if (isAnjingDiff) {
                    diffCount++;
                    $anjingTable.attr('data-has-diff', 'true');
                    $anjingTable.addClass('table-has-diff');
                    if ($anjingAddRow.length) $anjingAddRow.attr('data-has-diff', 'true');
                } else {
                    $anjingTable.attr('data-has-diff', 'false');
                    $anjingTable.removeClass('table-has-diff');
                    if ($anjingAddRow.length) $anjingAddRow.attr('data-has-diff', 'false');
                }
            }

            // 3. Update Rows: Mark rows with diff
            $tabMaklumat.find('.row').each(function () {
                var $row = $(this);
                var rowDiffs = $row.find('[data-has-diff="true"]').length;
                if ($row.attr('data-has-diff') === 'true') rowDiffs++;
                $row.attr('data-row-has-diff', rowDiffs > 0 ? 'true' : 'false');
            });

            // 4. Update Panels: Mark panels with diff
            var subPanels = ['pnlesen1_ins', 'pnlesen1b_ins', 'pnlesen1c_ins', 'pnlesen1d_ins', 'pnlesen1e_ins', 'pnlesen1a_ins', 'pnlbillboard_ins', 'pnlesen2_ins', 'pnlesen3_ins', 'pnlesen4_ins', 'pnlesen5_ins'];
            $.each(subPanels, function (idx, pnlId) {
                var $pnl = $('[id$="' + pnlId + '"]');
                if ($pnl.length) {
                    var pnlDiffs = $pnl.find('[data-has-diff="true"]').length;
                    $pnl.attr('data-panel-has-diff', pnlDiffs > 0 ? 'true' : 'false');
                }
            });

            // 5. Update Header Badge and Counts
            $('#countDiffSpan').text(diffCount);
            var $badge = $('#badgeDiffCount');
            if (diffCount > 0) {
                $badge.removeClass('badge-success text-white').addClass('badge-warning text-dark')
                      .html('<i class="bi bi-exclamation-circle-fill me-1"></i>' + diffCount + ' Medan Diubah');
            } else {
                $badge.removeClass('badge-warning text-dark').addClass('badge-success text-white')
                      .html('<i class="bi bi-check-circle-fill me-1"></i>Semua Data Sama');
            }

            // 6. Apply current filter mode
            applyPembetulanDiffDisplay();
        }

        function applyPembetulanDiffDisplay() {
            var $card = $('#cardPembetulanMaklumat');
            var $tabMaklumat = $('#tabMaklumat').length ? $('#tabMaklumat') : $('[id$="tabMaklumat"]');
            var isDiffOnly = $card.hasClass('filter-diff-active');
            var diffCount = parseInt($('#countDiffSpan').text(), 10) || 0;

            if (isDiffOnly) {
                $tabMaklumat.find('[data-has-diff="false"]').hide();
                $tabMaklumat.find('[data-has-diff="true"]').show();

                $tabMaklumat.find('.row[data-row-has-diff="false"]').hide();
                $tabMaklumat.find('.row[data-row-has-diff="true"]').show();

                $tabMaklumat.find('[data-panel-has-diff="false"]').hide();
                $tabMaklumat.find('[data-panel-has-diff="true"]').show();

                if (diffCount === 0) {
                    $('#alertNoDiff').slideDown(150);
                } else {
                    $('#alertNoDiff').hide();
                }
            } else {
                $tabMaklumat.find('[data-has-diff]').show();
                $tabMaklumat.find('.row').show();
                $tabMaklumat.find('[data-panel-has-diff]').show();
                $('#alertNoDiff').hide();
            }

            // Check Read-Only Mode (when BT_Maklumat is not visible)
            var $btMaklumat = $('#MainContent_BT_Maklumat, [id$="BT_Maklumat"]');
            var isReadOnly = (!$btMaklumat.length || !$btMaklumat.is(':visible'));
            if (isReadOnly) {
                $tabMaklumat.find('input:not([type="hidden"]), textarea').prop('readonly', true);
                $tabMaklumat.find('select').prop('disabled', true);
                $tabMaklumat.find('[id$="btnAddIklan_ins"], [id$="btnAddAnjing_ins"], [id$="btnRemove_ins"]').hide();
            } else {
                $tabMaklumat.find('input:not([type="hidden"]), textarea').prop('readonly', false);
                $tabMaklumat.find('select').prop('disabled', false);
                $tabMaklumat.find('[id$="btnAddIklan_ins"], [id$="btnAddAnjing_ins"], [id$="btnRemove_ins"]').show();
            }
        }

        $(document).on('click', '#btnShowDiffOnly', function (e) {
            e.preventDefault();
            $('#cardPembetulanMaklumat').addClass('filter-diff-active').removeClass('filter-all-active');
            $('#btnShowDiffOnly').addClass('btn-light active').removeClass('btn-outline-light');
            $('#btnShowDiffOnly').find('i').addClass('text-primary');
            $('#btnShowAllFields').addClass('btn-outline-light').removeClass('btn-light active');
            $('#btnShowAllFields').find('i').removeClass('text-primary');
            applyPembetulanDiffDisplay();
        });

        $(document).on('click', '#btnShowAllFields', function (e) {
            e.preventDefault();
            $('#cardPembetulanMaklumat').removeClass('filter-diff-active').addClass('filter-all-active');
            $('#btnShowAllFields').addClass('btn-light active').removeClass('btn-outline-light');
            $('#btnShowAllFields').find('i').addClass('text-primary');
            $('#btnShowDiffOnly').addClass('btn-outline-light').removeClass('btn-light active');
            $('#btnShowDiffOnly').find('i').removeClass('text-primary');
            applyPembetulanDiffDisplay();
        });

        // Trigger on tab header click
        $(document).on('click', '[id*="tabMaklumat"], .ajax__tab_header', function () {
            setTimeout(function () {
                initPembetulanDiffFilter();
            }, 100);
        });

        // Re-evaluate on user typing/editing in tabMaklumat
        $(document).on('input change', '#tabMaklumat input, #tabMaklumat textarea, #tabMaklumat select', function () {
            clearTimeout(window._diffDebounceTimer);
            window._diffDebounceTimer = setTimeout(function () {
                initPembetulanDiffFilter();
            }, 300);
        });

        /* =========================================================================
           Collapsible Extra Filters (panelFilter)
           ========================================================================= */
        function initFilterCollapse() {
            var $collapse = $('#collapseFilterExtra');
            if (!$collapse.length) return;

            var $hf = $('[id$="hfFilterExpanded"]');

            var $topBtn = $('#btnToggleFilterExtra');
            var $bottomBtn = $('#btnToggleFilterBottom');
            var $topText = $('#btnToggleFilterExtraText');
            var $bottomText = $('#btnToggleFilterBottomText');
            var $topIcon = $('#iconFilterCollapse');
            var $bottomIcon = $('#iconFilterCollapseBottom');
            var $badge = $('#badgeActiveExtraCount');
            var $badgeBottom = $('#badgeActiveExtraCountBottom');
            var $badgePemohon = $('#badgePemohonActive');
            var $badgePermohonan = $('#badgePermohonanActive');

            function refreshSelect2In($container) {
                if (!$container || !$container.length) return;
                $container.find('select.select2').each(function () {
                    var $s = $(this);
                    var ph = $s.attr('data-placeholder') || undefined;
                    var isMultiple = $s.prop('multiple');
                    if ($s.data('select2')) {
                        $s.next('.select2-container').css('width', '100%');
                        // render semula supaya lebar placeholder (multi-select) dikira semasa panel kelihatan
                        $s.trigger('change.select2');
                    } else {
                        $s.select2({
                            width: '100%',
                            dropdownAutoWidth: false,
                            placeholder: ph,
                            closeOnSelect: !isMultiple
                        });
                    }
                });
            }

            // Sync multi-select Jenis Lesen
            var $lstJenis = $('[id$="lstJenisLesen"]');
            var $hfJenis = $('[id$="hfSelectedJenisLesen"]');

            if ($lstJenis.length && $hfJenis.length) {
                var savedLesen = $hfJenis.val();
                if (savedLesen && savedLesen.trim() !== '' && savedLesen !== '0') {
                    var selectedArr = savedLesen.split('|');
                    $lstJenis.val(selectedArr).trigger('change.select2');
                }

                $lstJenis.off('change.syncJenis').on('change.syncJenis', function () {
                    var vals = $(this).val();
                    var valStr = (vals && vals.length) ? vals.join('|') : '';
                    $hfJenis.val(valStr);
                    updateBadges();
                });
            }

            $('[id$="btnSearch"]').off('click.syncJenis').on('click.syncJenis', function () {
                if ($lstJenis.length && $hfJenis.length) {
                    var vals = $lstJenis.val();
                    var valStr = (vals && vals.length) ? vals.join('|') : '';
                    $hfJenis.val(valStr);
                }
            });

            // Value Checkers
            function isPemohonActive() {
                var $d = $('[id$="DDL_Pemohon"]');
                return $d.length && $d.val() && $d.val() !== '0' && $d.val() !== '';
            }
            function isPemohonICActive() {
                var $t = $('[id$="txtFilterPemohonIC"]');
                return $t.length && $t.val() && $t.val().trim() !== '';
            }
            function isPemohonTelActive() {
                var $t = $('[id$="txtFilterPemohonTel"]');
                return $t.length && $t.val() && $t.val().trim() !== '';
            }
            function isPemohonEmailActive() {
                var $t = $('[id$="txtFilterPemohonEmail"]');
                return $t.length && $t.val() && $t.val().trim() !== '';
            }
            function isSyarikatActive() {
                var $t = $('[id$="txtFilterSyarikat"]');
                return $t.length && $t.val() && $t.val().trim() !== '';
            }
            function isNoPendaftaranActive() {
                var $t = $('[id$="txtFilterNoPendaftaran"]');
                return $t.length && $t.val() && $t.val().trim() !== '';
            }

            function isJenisLesenActive() {
                var $hf = $('[id$="hfSelectedJenisLesen"]');
                if ($hf.length && $hf.val() && $hf.val().trim() !== '' && $hf.val() !== '0') return true;
                var $l = $('[id$="lstJenisLesen"]');
                return $l.length && $l.val() && $l.val().length > 0;
            }
            function isAlamatActive() {
                var $t = $('[id$="TB_Alamat"]');
                return $t.length && $t.val() && $t.val().trim() !== '';
            }
            function isPerniagaanActive() {
                var $t = $('[id$="txtFilterJenisPerniagaan"]');
                return $t.length && $t.val() && $t.val().trim() !== '';
            }
            function isAkaunActive() {
                var $t = $('[id$="txtFilterNoAkaun"]');
                return $t.length && $t.val() && $t.val().trim() !== '';
            }
            function isRisikoActive() {
                var $d = $('[id$="DDL_Risiko"]');
                return $d.length && $d.val() && $d.val() !== '2' && $d.val() !== '';
            }
            function isPembatalanActive() {
                var $d = $('[id$="DDL_Pembatalan"]');
                return $d.length && $d.val() && $d.val() !== '2' && $d.val() !== '';
            }
            function isTahunActive() {
                var $d = $('[id$="DDL_Tahun"]');
                return $d.length && $d.val() && $d.val() !== '0' && $d.val() !== '';
            }
            function isRemarksActive() {
                var $t = $('[id$="txtFilterRemarksFail"]');
                return $t.length && $t.val() && $t.val().trim() !== '';
            }
            function isTajukVisualActive() {
                var $t = $('[id$="txtFilterTajukVisual"]');
                return $t.length && $t.val() && $t.val().trim() !== '';
            }

            function countActivePemohonFilters() {
                var c = 0;
                if (isPemohonActive()) c++;
                if (isPemohonICActive()) c++;
                if (isPemohonTelActive()) c++;
                if (isPemohonEmailActive()) c++;
                if (isSyarikatActive()) c++;
                if (isNoPendaftaranActive()) c++;
                return c;
            }

            function countActivePermohonanFilters() {
                var c = 0;
                if (isJenisLesenActive()) c++;
                if (isAlamatActive()) c++;
                if (isPerniagaanActive()) c++;
                if (isAkaunActive()) c++;
                if (isRisikoActive()) c++;
                if (isPembatalanActive()) c++;
                if (isTahunActive()) c++;
                if (isTajukVisualActive()) c++;
                if (isRemarksActive()) c++;
                return c;
            }

            function countActiveExtraFilters() {
                return countActivePemohonFilters() + countActivePermohonanFilters();
            }

            function updateBadges() {
                var pemohonCount = countActivePemohonFilters();
                var permohonanCount = countActivePermohonanFilters();
                var totalCount = pemohonCount + permohonanCount;

                if ($badgePemohon.length) {
                    if (pemohonCount > 0) $badgePemohon.text(pemohonCount + ' aktif').removeClass('d-none');
                    else $badgePemohon.addClass('d-none');
                }
                if ($badgePermohonan.length) {
                    if (permohonanCount > 0) $badgePermohonan.text(permohonanCount + ' aktif').removeClass('d-none');
                    else $badgePermohonan.addClass('d-none');
                }
                if ($badge.length) {
                    if (totalCount > 0) $badge.text(totalCount + ' aktif').removeClass('d-none');
                    else $badge.addClass('d-none');
                }
                if ($badgeBottom.length) {
                    if (totalCount > 0) $badgeBottom.text(totalCount + ' aktif').removeClass('d-none');
                    else $badgeBottom.addClass('d-none');
                }
            }

            function updateUiState(isOpen) {
                if ($hf.length) $hf.val(isOpen ? '1' : '0');

                var text = isOpen ? 'Tutup Carian Tambahan' : 'Carian Tambahan';
                if ($topText.length) $topText.text(text);
                if ($bottomText.length) $bottomText.text(text);

                var rotate = isOpen ? 'rotate(180deg)' : 'rotate(0deg)';
                if ($topIcon.length) $topIcon.css('transform', rotate);
                if ($bottomIcon.length) $bottomIcon.css('transform', rotate);

                $topBtn.attr('aria-expanded', isOpen ? 'true' : 'false');
                $bottomBtn.attr('aria-expanded', isOpen ? 'true' : 'false');

                updateBadges();
            }

            // Determine if collapse should be open
            var activeCount = countActiveExtraFilters();
            var shouldOpen = ($hf.length && $hf.val() === '1') || (activeCount > 0);

            if (shouldOpen) {
                $collapse.addClass('show');
                updateUiState(true);
            } else {
                $collapse.removeClass('show');
                updateUiState(false);
            }

            // Collapse events
            $collapse.off('show.bs.collapse shown.bs.collapse hide.bs.collapse hidden.bs.collapse');
            $collapse.on('show.bs.collapse', function () {
                updateUiState(true);
            });
            $collapse.on('shown.bs.collapse', function () {
                $(window).trigger('resize');
                refreshSelect2In($collapse);
            });
            $collapse.on('hide.bs.collapse', function () {
                updateUiState(false);
            });

            // Recompute badge on filter change
            $('#collapseFilterExtra').off('change.filterBadge input.filterBadge', 'select, input');
            $('#collapseFilterExtra').on('change.filterBadge input.filterBadge', 'select, input', function () {
                updateBadges();
            });

            // Quick reset for extra filters only
            $('#btnResetExtraOnly').off('click').on('click', function (e) {
                e.preventDefault();
                var $dPemohon = $('[id$="DDL_Pemohon"]');
                var $dRisiko = $('[id$="DDL_Risiko"]');
                var $dPembatalan = $('[id$="DDL_Pembatalan"]');
                var $lstLesen = $('[id$="lstJenisLesen"]');
                var $hfLesen = $('[id$="hfSelectedJenisLesen"]');

                if ($dPemohon.length) $dPemohon.val('0').trigger('change.select2');
                if ($dRisiko.length) $dRisiko.val('2').trigger('change.select2');
                if ($dPembatalan.length) $dPembatalan.val('2').trigger('change.select2');
                $('[id$="DDL_Tahun"]').val('0').trigger('change.select2');
                if ($lstLesen.length) $lstLesen.val(null).trigger('change.select2');
                if ($hfLesen.length) $hfLesen.val('');

                $('[id$="txtFilterSyarikat"]').val('');
                $('[id$="txtFilterPemohonIC"]').val('');
                $('[id$="txtFilterPemohonTel"]').val('');
                $('[id$="txtFilterPemohonEmail"]').val('');
                $('[id$="txtFilterNoPendaftaran"]').val('');
                $('[id$="TB_Alamat"]').val('');
                $('[id$="txtFilterJenisPerniagaan"]').val('');
                $('[id$="txtFilterNoAkaun"]').val('');
                $('[id$="txtFilterTajukVisual"]').val('');
                $('[id$="txtFilterRemarksFail"]').val('');

                updateBadges();
            });

            updateBadges();
            refreshSelect2In($collapse);
        }
    </script>
</asp:Content>
