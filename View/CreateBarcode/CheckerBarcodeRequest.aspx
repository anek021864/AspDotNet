<%@ Page Title="" Language="C#" MasterPageFile="~/View/Site1.Master" AutoEventWireup="true" CodeBehind="CheckerBarcodeRequest.aspx.cs" Inherits="JIGCTRLONLINE_PHASE2_NEW.View.CreateBarcode.CheckerBarcodeRequest" %>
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
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
        <div   style="width:100%; font-weight:bold;font-size:20px;vertical-align:middle;vertical-align:central"><i class="glyphicon glyphicon-send"></i> System : Checker Barcode ID Request<i class="glyphicon glyphicon-send"></i></div>
    <div   style="width:100%; height:5px;background-color:#337ab7"></div>
    <br />
    <div class="well form-horizontal " id="detail_jig">
        <fieldset>

            <!-- Form Name -->
            <legend>Please enter correct data.  !!!</legend>


            <!-- Text input-->
            <div class="form-group">
                <label class="col-md-4 control-label">Model</label>
                <div class="col-md-4 selectContainer">
                    <div class="input-group">
                        <span class="input-group-addon"><i class="fa fa-align-left"></i></span>
                        <select id="ddlModel" class="form-control" style="width: 100%">
                        </select>
                    </div>
                </div>
            </div>
            <!-- Text input-->

            <div class="form-group">
                <label class="col-md-4 control-label">Jig Code</label>
                <div class="col-md-4 inputGroupContainer">
                    <div class="input-group">
                        <span class="input-group-addon"><i class="fa fa-align-justify"></i></span>
                        <input id="txtJigCode" type="text" class="form-control" placeholder="Input JigCode" />
                    </div>
                </div>
            </div>

               <div class="form-group">
                <label class="col-md-4 control-label">Checker Name</label>
                <div class="col-md-4 selectContainer">
                    <div class="input-group">
                        <span class="input-group-addon"><i class="fa fa-align-left"></i></span>
                        <select id="ddlCheckerName" class="form-control" style="width: 100%">
                        </select>
                    </div>
                </div>
            </div>

            <!-- Text input-->
            <div class="form-group">
                <label class="col-md-4 control-label">IT Asset</label>
                <div class="col-md-4 inputGroupContainer">
                    <div class="input-group">
                        <span class="input-group-addon"><i class="fa fa-align-left"></i></span>

                        <input id="txtITAsset" type="text" class="form-control"  />

                    </div>
                </div>
            </div>
             <!-- Text input-->
            <div class="form-group">
                <label class="col-md-4 control-label">Fixesd Asset</label>
                <div class="col-md-4 inputGroupContainer">
                    <div class="input-group">
                        <span class="input-group-addon"><i class="fa fa-align-left"></i></span>

                        <input id="txtFixAsset" type="text" class="form-control"  />

                    </div>
                </div>
            </div>


            <!-- Text input-->
            <div class="form-group">
                <label class="col-md-4 control-label">Designer</label>
                <div class="col-md-4 selectContainer">
                    <div class="input-group">
                        <span class="input-group-addon"><i class="fa fa-align-left"></i></span>

                        <select id="ddlDesigner" class="form-control" style="width: 50%">
                        </select>

                    </div>
                </div>
            </div>

            <!-- Text input-->

            <div class="form-group">
                <label class="col-md-4 control-label">Rank</label>
                <div class="col-md-4 selectContainer">
                    <div class="input-group">
                        <span class="input-group-addon"><i class="fa fa-pencil"></i></span>
                        <select id="ddlRank" class="form-control" style="width: 40%">
                            <option value="0">-- Select --</option>
                            <option>A</option>
                            <option>B1</option>
                            <option>B2</option>
                            <option>C</option>
                        </select>

                    </div>
                </div>
            </div>

            <!-- Text input-->
            <div class="form-group" style="display: none">
                <label class="col-md-4 control-label">Register By</label>
                <div class="col-md-4 inputGroupContainer">
                    <div class="input-group">
                        <span class="input-group-addon"><i class="glyphicon glyphicon-home"></i></span>
                        <select name="state" class="form-control selectpicker" id="ddlWC" disabled="disabled">
                        </select>
                        <select name="state" class="form-control selectpicker" id="ddlDep" disabled="disabled">
                        </select>
                    </div>
                </div>
            </div>

            <div class="form-group">
                <label class="col-md-4 control-label">Type Of Jig</label>
                <div class="col-md-4 selectContainer">
                    <div class="input-group">
                        <span class="input-group-addon"><i class="fa fa-user"></i></span>

                        <select id="ddlJigType" class="form-control" style="width: 40%">
                            <option value="0">-- Select --</option>
                            <option value="INS_JIG">INS_JIG</option>
                            <option value="CAMERA">CAMERA</option>
                            <option value="FA_MACHINE">FA_MACHINE</option>
                            <option value="LINE_JIG">LINE_JIG</option>
                            <option value="MOLD_JIG">MOLD_JIG</option>
                            <option value="PCB_JIG">PCB_JIG</option>
                            <option value="PWB_JIG">PWB_JIG</option>
                            <option value="AGV">AGV</option>
                            <option value="SECOND_PROCESS">SECOND_PROCESS</option>
                        </select>

                    </div>
                </div>
            </div>
            <div class="form-group">
                <label class="col-md-4 control-label">Jig Combo M, E </label>
                <div class="col-md-4 selectContainer">
                    <div class="input-group">
                        <span class="input-group-addon"><i class="fa fa-pencil"></i></span>

                        <select id="ddlMain" class="form-control" style="width: 40%">
                            <option value="0">-- Select --</option>
                            <option value="M">M</option>
                            <option value="E">E</option>
                        </select>

                    </div>
                </div>
            </div>
            <div class="form-group">
                <label class="col-md-4 control-label">Type of Product</label>
                <div class="col-md-4 selectContainer">
                    <div class="input-group">
                        <span class="input-group-addon"><i class="fa fa-pencil"></i></span>
                        <select id="ddlTypeOfProduct" class="form-control" style="width: 50%">
                            <option value="0">-- Select --</option>
                            <option value="New_Model">New_Model</option>
                            <option value="Minor_Change">Minor_Change</option>
                            <option value="Current_Model">Current_Model</option>
                        </select>


                    </div>
                </div>
            </div>
            <div class="form-group">
                <label class="col-md-4 control-label">Design By</label>
                <div class="col-md-6 selectContainer">
                    <div class="input-group">
                        <span class="input-group-addon"><i class="fa fa-align-justify"></i></span>
                        <select id="ddlTypeOfAttach" class="form-control" style="width: 50%">
                            <option value="0">-- Select --</option>
                            <option value="1">Drawing_CHT</option>
                            <option value="2">Drawing_Japan_CVN</option>
                            <option value="3">Spec_Sheet [Supplier Design ]</option>
                        </select>
                    </div>
                </div>
            </div>
            <div class="form-group">
                <label class="col-md-4 control-label">Design Time(Mins)</label>
                <div class="col-md-6 inputGroupContainer">
                    <div class="input-group">
                        <span class="input-group-addon"><i class="fa fa-align-justify"></i></span>
                        <input id="txtDesignTime" type="text" class="form-control" onkeypress="return isNumberKey(event)" onkeyup="SetDelay(event);" placeholder="100" style="width: 100%" />
                        <span class="input-group-addon"><i>3D</i></span>
                        <input id="txt3D" class="form-control" style="width: 100%" readonly />
                        <span class="input-group-addon"><i>2D</i></span>
                        <input id="txt2D" class="form-control" style="width: 100%" readonly />
                    </div>
                </div>
            </div>
            <div class="form-group">
                <label class="col-md-4 control-label">EST.Cost Making(KB)</label>
                <div class="col-md-6 inputGroupContainer">
                    <div class="input-group">
                        <span class="input-group-addon"><i class="fa fa-align-justify"></i></span>
                        <input id="txtESTCost" type="text" class="form-control" onkeypress="return isNumberKey(event)" placeholder="100" style="width: 20%" />

                    </div>
                </div>
            </div>
            <div class="form-group">
                <label class="col-md-4 control-label">Request label size</label>
                <div class="col-md-6 selectContainer">
                    <div class="input-group">
                        <span class="input-group-addon"><i class="fa fa-align-justify"></i></span>
                        <select id="ddlLabelSize" class="form-control" style="width: 50%">
                            <option selected value="0">-- Select --</option>
                            <option value="Small">Small</option>
                            <option value="Big">Big</option>

                        </select>
                    </div>
                </div>
            </div>
            <div class="form-group">
                <label class="col-md-4 control-label">Label attached </label>
                <div class="col-md-6 selectContainer">
                    <div class="input-group">
                        <span class="input-group-addon"><i class="fa fa-align-justify"></i></span>
                        <select id="ddlLabelAttach" class="form-control" style="width: 50%">
                            <option selected value="0">-- Select --</option>
                            <option value="Yes">Yes</option>
                            <option value="No">No</option>

                        </select>
                    </div>
                </div>
            </div>
            <div class="form-group" style="display: none">
                <label class="col-md-4 control-label">Phase Request</label>
                <div class="col-md-6 inputGroupContainer">
                    <div class="input-group">
                        <span class="input-group-addon"><i class="fa fa-align-justify"></i></span>
                        <select id="ddlPhaseRequest" class="form-control btn btn-default" style="width: 50%">
                            <option selected value="0">กรุณาเลือก</option>
                            <option>Try0</option>
                            <option>MT1</option>
                            <option>MT2</option>
                            <option>MP</option>
                        </select>
                    </div>
                </div>
            </div>
            <div class="form-group" style="display: none">
                <label class="col-md-4 control-label">Reason of Request</label>
                <div class="col-md-6 inputGroupContainer">
                    <div class="input-group">
                        <span class="input-group-addon"><i class="fa fa-align-justify"></i></span>
                        <textarea id="txtReason" class="form-control">-</textarea>
                    </div>
                </div>
            </div>
            <div class="form-group">
                <label class="col-md-4 control-label">Send to J3Up check</label>
                <div class="col-md-6 selectContainer">
                    <div class="input-group">
                        <span class="input-group-addon"><i class="glyphicon glyphicon-list"></i></span>
                        <select name="state" id="ddlSendingCheck" class="form-control selectpicker">
                        </select>
                    </div>
                </div>
            </div>



            <!-- radio checks -->
            <div class="form-group" style="display: none">
                <label class="col-md-4 control-label">Do you accept ?</label>
                <div class="col-md-4">
                    <div class="radio">
                        <label>
                            <input type="checkbox" name="hosting" value="yes" id="terms" />
                            ยอมรับเงือนไข และยืนยันข้อมูลการลงทะเบียน
                        </label>

                    </div>

                </div>
            </div>



            <!-- Success message -->
            <div class="alert alert-success" role="alert" id="success_message">---> <i class="glyphicon glyphicon-thumbs-up"></i>Please check data before click button Register</div>

            <!-- Button -->
            <div class="form-group">
                <label class="col-md-4 control-label"></label>
                <div class="col-md-6">
                    <button type="button" id="btnSaveRegis" class="btn btn-primary">Register <span class="glyphicon glyphicon-send"></span></button>
                </div>

            </div>

        </fieldset>
    </div>
</asp:Content>
