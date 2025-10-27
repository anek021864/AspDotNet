<%@ Page Title="" Language="C#" MasterPageFile="~/View/Site1.Master" AutoEventWireup="true" CodeBehind="MasterData.aspx.cs" Inherits="JIGCTRLONLINE_PHASE2_NEW.View.MasterData.MasterData" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <link href="../../vendor/animate/animate.css" rel="stylesheet" />
    <link href="../../content/toastr.css" rel="stylesheet" />
    <link href="../../vendor/bootstrap/css/bootstrap-datetimepicker.css" rel="stylesheet" />
    <link href="../../jsgrid-1.5.3/jsgrid-1.5.3/css/jsgrid.css" rel="stylesheet" />
    <link href="../../jsgrid-1.5.3/jsgrid-1.5.3/css/theme.css" rel="stylesheet" />
    <script src="../../Scripts/jquery-3.3.1.min.js"></script>
    <link href="../../css/sweetalert.css" rel="stylesheet" />
    <script src="../../jsgrid-1.5.3/jsgrid-1.5.3/external/qunit/qunit-1.10.0.js"></script>
    <script src="../../jsgrid-1.5.3/jsgrid-1.5.3/dist/jsgrid.js"></script>
    <script src="../../jsgrid-1.5.3/jsgrid-1.5.3/dist/jsgrid.min.js"></script>
    <script src="../../Scripts/toastr.min.js"></script>
    <script src="../../Scripts/toastr.js"></script>
    <script src="../../Scripts/numeral.min.js"></script>
    <script src="../../Scripts/moment-with-locales.min.js"></script>
    <script src="../../vendor/bootstrap/js/bootstrap-datetimepicker.min.js"></script>
    <script src="../../Scripts/sweetalert.js"></script>
    <link href="../../css/sweetalert.css" rel="stylesheet" />
    <script type="text/javascript" charset="utf-8">

        $(document).ready(function () {

            if (sessionStorage.Brand != "Admin") {
                $('#modalAccess').modal({
                    backdrop: 'static',
                    keyboard: false
                });
            }
        });
    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <br />
    <%--<marquee><i class="fa fa-bomb fa-2x"> ยินดีต้อนรับเข้าสู่ โหมดผู้ดูแลระบบ/Welcome to system adminisatator</i></marquee>--%>


    <div class="row">
        <div class="row">
            <div class="col-lg-3">
                <div class="panel panel-info">
                    <div class="panel-heading">
                        <div class="row">
                            <div class="col-xs-2">
                                <i class="fa fa-user fa-5x"></i>
                            </div>
                            <div class="col-xs-10 text-right">
                                <div class="huge">1.</div>
                                <div>ระบบจัดการ Member!</div>
                            </div>
                        </div>
                    </div>
                    <a href="../../View/MasterData/MasterMember.aspx">
                        <div class="panel-footer">
                            <span class="pull-left">View Details</span>
                            <span class="pull-right"><i class="fa fa-arrow-circle-right"></i></span>
                            <div class="clearfix"></div>
                        </div>
                    </a>
                </div>
            </div>
            <div class="col-lg-3">
                <div class="panel panel-info">
                    <div class="panel-heading">
                        <div class="row">
                            <div class="col-xs-2">
                                <i class="fa fa-adjust fa-5x"></i>
                            </div>
                            <div class="col-xs-10 text-right">
                                <div class="huge">2.</div>
                                <div>ระบบจัดการ Supplier!</div>
                            </div>
                        </div>
                    </div>
                    <a href="../../View/MasterData/MasterSupplier.aspx">
                        <div class="panel-footer">
                            <span class="pull-left">View Details</span>
                            <span class="pull-right"><i class="fa fa-arrow-circle-right"></i></span>
                            <div class="clearfix"></div>
                        </div>
                    </a>
                </div>
            </div>
            <div class="col-lg-3">
                <div class="panel panel-info">
                    <div class="panel-heading">
                        <div class="row">
                            <div class="col-xs-2">
                                <i class="fa fa-at fa-5x"></i>
                            </div>
                            <div class="col-xs-10 text-right">
                                <div class="huge">3.</div>
                                <div>ระบบจัดการ Position!</div>
                            </div>
                        </div>
                    </div>
                    <a href="../../View/MasterData/MasterPosition.aspx">
                        <div class="panel-footer">
                            <span class="pull-left">View Details</span>
                            <span class="pull-right"><i class="fa fa-arrow-circle-right"></i></span>
                            <div class="clearfix"></div>
                        </div>
                    </a>
                </div>
            </div>
            <div class="col-lg-3">
                <div class="panel panel-info">
                    <div class="panel-heading">
                        <div class="row">
                            <div class="col-xs-2">
                                <i class="fa fa-print fa-5x"></i>
                            </div>
                            <div class="col-xs-10 text-right">
                                <div class="huge">4.</div>
                                <div>ระบบจัดการ Budget!</div>
                            </div>
                        </div>
                    </div>
                    <a href="../../View/MasterData/MasterModel.aspx">
                        <div class="panel-footer">
                            <span class="pull-left">View Details</span>
                            <span class="pull-right"><i class="fa fa-arrow-circle-right"></i></span>
                            <div class="clearfix"></div>
                        </div>
                    </a>
                </div>
            </div>
        </div>

        <div class="row">
            <div class="col-lg-3">
                <div class="panel panel-info">
                    <div class="panel-heading">
                        <div class="row">
                            <div class="col-xs-2">
                                <i class="fa fa-bell fa-5x"></i>
                            </div>
                            <div class="col-xs-10 text-right">
                                <div class="huge">5.</div>
                                <div>ระบบจัดการขอเข้าใช้งาน !</div>
                            </div>
                        </div>
                    </div>
                    <a href="../../View/MasterData/MasterAlertApproveMember.aspx">
                        <div class="panel-footer">
                            <span class="pull-left">View Details</span>
                            <span class="pull-right"><i class="fa fa-arrow-circle-right"></i></span>
                            <div class="clearfix"></div>
                        </div>
                    </a>
                </div>
            </div>
            <div class="col-lg-3">
                <div class="panel panel-info">
                    <div class="panel-heading">
                        <div class="row">
                            <div class="col-xs-2">
                                <i class="fa fa-cart-arrow-down fa-5x"></i>
                            </div>
                            <div class="col-xs-10 text-right">
                                <div class="huge">6.</div>
                                <div>ระบบจัดการคำสั่งซื้อ  Jig/Tool!</div>
                            </div>
                        </div>
                    </div>
                    <a href="../../View/MasterData/MasterOrder.aspx">
                        <div class="panel-footer">
                            <span class="pull-left">View Details</span>
                            <span class="pull-right"><i class="fa fa-arrow-circle-right"></i></span>
                            <div class="clearfix"></div>
                        </div>
                    </a>
                </div>
            </div>
            <div class="col-lg-3">
                <div class="panel panel-info">
                    <div class="panel-heading">
                        <div class="row">
                            <div class="col-xs-2">
                                <i class="fa fa-cart-arrow-down fa-5x"></i>
                            </div>
                            <div class="col-xs-10 text-right">
                                <div class="huge">6.1</div>
                                <div>ระบบจัดการคำสั่งซื้อ Spare Part!</div>
                            </div>
                        </div>
                    </div>
                    <a href="../../View/MasterData/MasterOrderSparpart.aspx">
                        <div class="panel-footer">
                            <span class="pull-left">View Details</span>
                            <span class="pull-right"><i class="fa fa-arrow-circle-right"></i></span>
                            <div class="clearfix"></div>
                        </div>
                    </a>
                </div>
            </div>
            <div class="col-lg-3">
                <div class="panel panel-info">
                    <div class="panel-heading">
                        <div class="row">
                            <div class="col-xs-2">
                                <i class="fa fa-cart-plus fa-5x"></i>
                            </div>
                            <div class="col-xs-10 text-right">
                                <div class="huge">7.</div>
                                <div>ระบบจัดการร้องขอ Barcode!</div>
                            </div>
                        </div>
                    </div>
                    <a href="../../View/MasterData/MasterManualOrder.aspx">
                        <div class="panel-footer">
                            <span class="pull-left">View Details</span>
                            <span class="pull-right"><i class="fa fa-arrow-circle-right"></i></span>
                            <div class="clearfix"></div>
                        </div>
                    </a>
                </div>
            </div>
        </div>

        <div class="row">
            <div class="col-lg-3">
                <div class="panel panel-info">
                    <div class="panel-heading">
                        <div class="row">
                            <div class="col-xs-2">
                                <i class="fa fa-archive fa-5x"></i>
                            </div>
                            <div class="col-xs-10 text-right">
                                <div class="huge">8.</div>
                                <div>ระบบจัดการ Stock!</div>
                            </div>
                        </div>
                    </div>
                    <a href="../../View/MasterData/MasterStock.aspx">
                        <div class="panel-footer">
                            <span class="pull-left">View Details</span>
                            <span class="pull-right"><i class="fa fa-arrow-circle-right"></i></span>
                            <div class="clearfix"></div>
                        </div>
                    </a>
                </div>
            </div>
            <div class="col-lg-3">
                <div class="panel panel-info">
                    <div class="panel-heading">
                        <div class="row">
                            <div class="col-xs-2">
                                <i class="fa fa-registered fa-5x"></i>
                            </div>
                            <div class="col-xs-10 text-right">
                                <div class="huge">9.</div>
                                <div>ระบบจัดการ ลงทะเบียน!</div>
                            </div>
                        </div>
                    </div>
                    <a href="../../View/MasterData/MasterRegister.aspx">
                        <div class="panel-footer">
                            <span class="pull-left">View Details</span>
                            <span class="pull-right"><i class="fa fa-arrow-circle-right"></i></span>
                            <div class="clearfix"></div>
                        </div>
                    </a>
                </div>
            </div>
            <div class="col-lg-3">
                <div class="panel panel-info">
                    <div class="panel-heading">
                        <div class="row">
                            <div class="col-xs-2">
                                <i class="fa fa-list-alt fa-5x"></i>
                            </div>
                            <div class="col-xs-10 text-right">
                                <div class="huge">10.</div>
                                <div>ระบบจัดการ Jig List!</div>
                            </div>
                        </div>
                    </div>
                    <a href="../../View/MasterData/MasterJigList.aspx">
                        <div class="panel-footer">
                            <span class="pull-left">View Details</span>
                            <span class="pull-right"><i class="fa fa-arrow-circle-right"></i></span>
                            <div class="clearfix"></div>
                        </div>
                    </a>
                </div>
            </div>
            <div class="col-lg-3">
                <div class="panel panel-info">
                    <div class="panel-heading">
                        <div class="row">
                            <div class="col-xs-2">
                                <i class="fa fa-image fa-5x"></i>
                            </div>
                            <div class="col-xs-10 text-right">
                                <div class="huge">11.</div>
                                <div>ระบบอัพโหลด รูป Jig/Tool!</div>
                            </div>
                        </div>
                    </div>
                    <a href="../../View/MasterData/MasterPicture.aspx">
                        <div class="panel-footer">
                            <span class="pull-left">View Details</span>
                            <span class="pull-right"><i class="fa fa-arrow-circle-right"></i></span>
                            <div class="clearfix"></div>
                        </div>
                    </a>
                </div>
            </div>
        </div>

        <div class="row">
            <div class="col-lg-3">
                <div class="panel panel-info">
                    <div class="panel-heading">
                        <div class="row">
                            <div class="col-xs-2">
                                <i class="fa fa-bullhorn fa-5x"></i>
                            </div>
                            <div class="col-xs-10 text-right">
                                <div class="huge">12.</div>
                                <div>ระบบจัดการ Pay WC!</div>
                            </div>
                        </div>
                    </div>
                    <a href="../../View/MasterData/MasterPay.aspx">
                        <div class="panel-footer">
                            <span class="pull-left">View Details</span>
                            <span class="pull-right"><i class="fa fa-arrow-circle-right"></i></span>
                            <div class="clearfix"></div>
                        </div>
                    </a>
                </div>
            </div>
            <div class="col-lg-3">
                <div class="panel panel-info">
                    <div class="panel-heading">
                        <div class="row">
                            <div class="col-xs-2">
                                <i class="fa fa-bullhorn fa-5x"></i>
                            </div>
                            <div class="col-xs-10 text-right">
                                <div class="huge">13.</div>
                                <div>ระบบจัดการ Use WC!</div>
                            </div>
                        </div>
                    </div>
                    <a href="../../View/MasterData/MasterUse.aspx">
                        <div class="panel-footer">
                            <span class="pull-left">View Details</span>
                            <span class="pull-right"><i class="fa fa-arrow-circle-right"></i></span>
                            <div class="clearfix"></div>
                        </div>
                    </a>
                </div>
            </div>
            <div class="col-lg-3">
                <div class="panel panel-info">
                    <div class="panel-heading">
                        <div class="row">
                            <div class="col-xs-2">
                                <i class="fa fa-bullhorn fa-5x"></i>
                            </div>
                            <div class="col-xs-10 text-right">
                                <div class="huge">14.</div>
                                <div>ระบบจัดการ Request WC!</div>
                            </div>
                        </div>
                    </div>
                    <a href="../../View/MasterData/MasterRequest.aspx">
                        <div class="panel-footer">
                            <span class="pull-left">View Details</span>
                            <span class="pull-right"><i class="fa fa-arrow-circle-right"></i></span>
                            <div class="clearfix"></div>
                        </div>
                    </a>
                </div>
            </div>
            <div class="col-lg-3">
                <div class="panel panel-info">
                    <div class="panel-heading">
                        <div class="row">
                            <div class="col-xs-2">
                                <i class="fa fa-bullhorn fa-5x"></i>
                            </div>
                            <div class="col-xs-10 text-right">
                                <div class="huge">15.</div>
                                <div>ระบบจัดการ Phase Order!</div>
                            </div>
                        </div>
                    </div>
                    <a href="../../View/MasterData/MasterPhase.aspx">
                        <div class="panel-footer">
                            <span class="pull-left">View Details</span>
                            <span class="pull-right"><i class="fa fa-arrow-circle-right"></i></span>
                            <div class="clearfix"></div>
                        </div>
                    </a>
                </div>
            </div>
        </div>

        <div class="row">
            <div class="col-lg-3">
                <div class="panel panel-info">
                    <div class="panel-heading">
                        <div class="row">
                            <div class="col-xs-2">
                                <i class="fa fa-bullhorn fa-5x"></i>
                            </div>
                            <div class="col-xs-10 text-right">
                                <div class="huge">16.</div>
                                <div>ระบบจัดการ Classifier!</div>
                            </div>
                        </div>
                    </div>
                    <a href="../../View/MasterData/MasterClassifier.aspx">
                        <div class="panel-footer">
                            <span class="pull-left">View Details</span>
                            <span class="pull-right"><i class="fa fa-arrow-circle-right"></i></span>
                            <div class="clearfix"></div>
                        </div>
                    </a>
                </div>
            </div>
            <div class="col-lg-3">
                <div class="panel panel-info">
                    <div class="panel-heading">
                        <div class="row">
                            <div class="col-xs-2">
                                <i class="fa fa-calendar fa-5x"></i>
                            </div>
                            <div class="col-xs-10 text-right">
                                <div class="huge">17.</div>
                                <div>Jig Change Due!</div>
                            </div>
                        </div>
                    </div>
                    <a href="/View/MasterData/MasterChangeDueJig.aspx">
                        <div class="panel-footer">
                            <span class="pull-left">View Details</span>
                            <span class="pull-right"><i class="fa fa-arrow-circle-right"></i></span>
                            <div class="clearfix"></div>
                        </div>
                    </a>
                </div>
            </div>
            <div class="col-lg-3">
                <div class="panel panel-info">
                    <div class="panel-heading">
                        <div class="row">
                            <div class="col-xs-2">
                                <i class="fa fa-calendar fa-5x"></i>
                            </div>
                            <div class="col-xs-10 text-right">
                                <div class="huge">18.</div>
                                <div>Spare Change Due!</div>
                            </div>
                        </div>
                    </div>
                    <a href="/View/MasterData/MasterChangeDueSpare.aspx">
                        <div class="panel-footer">
                            <span class="pull-left">View Details</span>
                            <span class="pull-right"><i class="fa fa-arrow-circle-right"></i></span>
                            <div class="clearfix"></div>
                        </div>
                    </a>
                </div>
            </div>
            <div class="col-lg-3">
                <div class="panel panel-info">
                    <div class="panel-heading">
                        <div class="row">
                            <div class="col-xs-2">
                                <i class="fa fa-money fa-5x"></i>
                            </div>
                            <div class="col-xs-10 text-right">
                                <div class="huge">19.</div>
                                <div>ระบบจัดการ Design Cost!</div>
                            </div>
                        </div>
                    </div>
                    <a href="/View/MasterData/MasterDesignCost.aspx">
                        <div class="panel-footer">
                            <span class="pull-left">View Details</span>
                            <span class="pull-right"><i class="fa fa-arrow-circle-right"></i></span>
                            <div class="clearfix"></div>
                        </div>
                    </a>
                </div>
            </div>
        </div>

        <div class="row">
            <div class="col-lg-3">
                <div class="panel panel-info">
                    <div class="panel-heading">
                        <div class="row">
                            <div class="col-xs-2">
                                <i class="fa fa-bell fa-5x"></i>
                            </div>
                            <div class="col-xs-10 text-right">
                                <div class="huge">20.</div>
                                <div>ระบบจัดการ Control Sending!</div>
                            </div>
                        </div>
                    </div>
                    <a href="/View/MasterData/MasterControlSending.aspx">
                        <div class="panel-footer">
                            <span class="pull-left">View Details</span>
                            <span class="pull-right"><i class="fa fa-arrow-circle-right"></i></span>
                            <div class="clearfix"></div>
                        </div>
                    </a>
                </div>
            </div>
            <div class="col-lg-3">
                <div class="panel panel-info">
                    <div class="panel-heading">
                        <div class="row">
                            <div class="col-xs-2">
                                <i class="fa fa-random fa-5x"></i>
                            </div>
                            <div class="col-xs-10 text-right">
                                <div class="huge">21.</div>
                                <div>ระบบจัดการ Inventory!</div>
                            </div>
                        </div>
                    </div>
                    <a href="/View/MasterData/MasterInventory.aspx">
                        <div class="panel-footer">
                            <span class="pull-left">View Details</span>
                            <span class="pull-right"><i class="fa fa-arrow-circle-right"></i></span>
                            <div class="clearfix"></div>
                        </div>
                    </a>
                </div>
            </div>
            <div class="col-lg-3">
                <div class="panel panel-info">
                    <div class="panel-heading">
                        <div class="row">
                            <div class="col-xs-2">
                                <i class="fa fa-code fa-5x"></i>
                            </div>
                            <div class="col-xs-10 text-right">
                                <div class="huge">22.</div>
                                <div>ระบบจัดการ Model!</div>
                            </div>
                        </div>
                    </div>
                    <a href="/View/MasterData/MasterModelName.aspx">
                        <div class="panel-footer">
                            <span class="pull-left">View Details</span>
                            <span class="pull-right"><i class="fa fa-arrow-circle-right"></i></span>
                            <div class="clearfix"></div>
                        </div>
                    </a>
                </div>
            </div>
             <div class="col-lg-3">
                <div class="panel panel-info">
                    <div class="panel-heading">
                        <div class="row">
                            <div class="col-xs-2">
                                <i class="fa fa-chevron-circle-left fa-5x"></i>
                            </div>
                            <div class="col-xs-10 text-right">
                                <div class="huge">23.</div>
                                <div>ระบบจัดการ Fixed Asset!</div>
                            </div>
                        </div>
                    </div>
                    <a href="/View/MasterData/MasterFixedAsset.aspx">
                        <div class="panel-footer">
                            <span class="pull-left">View Details</span>
                            <span class="pull-right"><i class="fa fa-arrow-circle-right"></i></span>
                            <div class="clearfix"></div>
                        </div>
                    </a>
                </div>
            </div>


               <div class="col-lg-3">
                <div class="panel panel-info">
                    <div class="panel-heading">
                        <div class="row">
                            <div class="col-xs-2">
                                <i class="fa fa-chevron-circle-left fa-5x"></i>
                            </div>
                            <div class="col-xs-10 text-right">
                                <div class="huge">24.</div>
                                <div>ระบบจัดการ Inspection file !</div>
                            </div>
                        </div>
                    </div>
                    <a href="/View/MasterData/MasterInspectionFile.aspx">
                        <div class="panel-footer">
                            <span class="pull-left">View Details</span>
                            <span class="pull-right"><i class="fa fa-arrow-circle-right"></i></span>
                            <div class="clearfix"></div>
                        </div>
                    </a>
                </div>
            </div>
               <div class="col-lg-3">
                <div class="panel panel-info">
                    <div class="panel-heading">
                        <div class="row">
                            <div class="col-xs-2">
                                <i class="fa fa-chevron-circle-left fa-5x"></i>
                            </div>
                            <div class="col-xs-10 text-right">
                                <div class="huge">25.</div>
                                <div>ระบบจัดการ Esitmate cost file!</div>
                            </div>
                        </div>
                    </div>
                    <a href="/View/MasterData/MasterEstimateCostFile.aspx">
                        <div class="panel-footer">
                            <span class="pull-left">View Details</span>
                            <span class="pull-right"><i class="fa fa-arrow-circle-right"></i></span>
                            <div class="clearfix"></div>
                        </div>
                    </a>
                </div>
            </div>
              <div class="col-lg-3">
                <div class="panel panel-info">
                    <div class="panel-heading">
                        <div class="row">
                            <div class="col-xs-2">
                                <i class="fa fa-chevron-circle-left fa-5x"></i>
                            </div>
                            <div class="col-xs-10 text-right">
                                <div class="huge">26.</div>
                                <div>ระบบจัดการ Cate Invent!</div>
                            </div>
                        </div>
                    </div>
                    <a href="/View/MasterData/MasterDataInvenCategory.aspx">
                        <div class="panel-footer">
                            <span class="pull-left">View Details</span>
                            <span class="pull-right"><i class="fa fa-arrow-circle-right"></i></span>
                            <div class="clearfix"></div>
                        </div>
                    </a>
                </div>
            </div>
            <div class="col-lg-3">
                <div class="panel panel-info">
                    <div class="panel-heading">
                        <div class="row">
                            <div class="col-xs-2">
                                <i class="fa fa-chevron-circle-left fa-5x"></i>
                            </div>
                            <div class="col-xs-10 text-right">
                                <div class="huge">27.</div>
                                <div>ระบบจัดการ Part Request!</div>
                            </div>
                        </div>
                    </div>
                    <a href="/View/MasterData/MasterPartRequest.aspx">
                        <div class="panel-footer">
                            <span class="pull-left">View Details</span>
                            <span class="pull-right"><i class="fa fa-arrow-circle-right"></i></span>
                            <div class="clearfix"></div>
                        </div>
                    </a>
                </div>
            </div>


            <div class="col-lg-3">
                <div class="panel panel-info">
                    <div class="panel-heading">
                        <div class="row">
                            <div class="col-xs-2">
                                <i class="fa fa-chevron-circle-left fa-5x"></i>
                            </div>
                            <div class="col-xs-10 text-right">
                                <div class="huge">27.</div>
                                <div>ระบบจัดการ Invoice&Inspection!</div>
                            </div>
                        </div>
                    </div>
                    <a href="/View/MasterData/MasterInvoiceInspection.aspx">
                        <div class="panel-footer">
                            <span class="pull-left">View Details</span>
                            <span class="pull-right"><i class="fa fa-arrow-circle-right"></i></span>
                            <div class="clearfix"></div>
                        </div>
                    </a>
                </div>
            </div>
        </div>


    </div>
</asp:Content>
