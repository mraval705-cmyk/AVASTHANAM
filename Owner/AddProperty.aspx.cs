using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using AVASTHANAM.DataAccess;
using AVASTHANAM.Models;

namespace AVASTHANAM.Owner
{
    public partial class AddProperty : Page
    {
        private string OwnerName
        {
            get
            {
                string name = Session["UserName"] as string;
                return !string.IsNullOrEmpty(name) ? name : "Rameshbhai Patel";
            }
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                Session.Remove("AddProp_Rooms");
                Session.Remove("AddProp_UploadedImages");
                mvAddProperty.ActiveViewIndex = 0;
                RenderStepIndicator();
            }
        }

        private void RenderStepIndicator()
        {
            int currentStep = mvAddProperty.ActiveViewIndex;
            if (currentStep >= 7)
            {
                litStepIndicator.Text = "";
                return;
            }

            string[] stepNames = { "Basic Info", "Pricing", "Rooms", "Facilities", "Food & Rules", "Images", "Review" };
            StringBuilder sb = new StringBuilder();
            sb.Append("<div class=\"wizard-steps-bar\">");

            for (int i = 0; i < stepNames.Length; i++)
            {
                if (i < currentStep)
                {
                    sb.Append("<span class=\"wizard-step-pill completed\"><span class=\"pill-icon check\">&#10003;</span> " + stepNames[i] + "</span>");
                }
                else if (i == currentStep)
                {
                    sb.Append("<span class=\"wizard-step-pill active\"><span class=\"pill-icon active-num\">" + (i + 1) + "</span> " + stepNames[i] + "</span>");
                }
                else
                {
                    sb.Append("<span class=\"wizard-step-pill\"><span class=\"pill-icon\">" + (i + 1) + "</span> " + stepNames[i] + "</span>");
                }

                if (i < stepNames.Length - 1)
                {
                    sb.Append("<span class=\"wizard-step-line\"></span>");
                }
            }

            sb.Append("</div>");
            litStepIndicator.Text = sb.ToString();
        }

        private List<string> GetSelectedFacilities()
        {
            List<string> list = new List<string>();
            if (chkWifi.Checked) list.Add("WiFi");
            if (chkFood.Checked) list.Add("Food");
            if (chkLaundry.Checked) list.Add("Laundry");
            if (chkParking.Checked) list.Add("Parking");
            if (chkCCTV.Checked) list.Add("CCTV");
            if (chkPowerBackup.Checked) list.Add("Power Backup");
            if (chkStudyArea.Checked) list.Add("Study Area");
            if (chkHousekeeping.Checked) list.Add("Housekeeping");
            if (chkCommonRoom.Checked) list.Add("Common Room");
            if (chkDrinkingWater.Checked) list.Add("Drinking Water");
            return list;
        }

        protected void btnStep1Next_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid) return;
            mvAddProperty.ActiveViewIndex = 1;
            RenderStepIndicator();
        }

        protected void btnStep2Back_Click(object sender, EventArgs e)
        {
            mvAddProperty.ActiveViewIndex = 0;
            RenderStepIndicator();
        }

        protected void btnStep2Next_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid) return;
            mvAddProperty.ActiveViewIndex = 2;
            RenderStepIndicator();
        }

        protected void btnStep3Back_Click(object sender, EventArgs e)
        {
            mvAddProperty.ActiveViewIndex = 1;
            RenderStepIndicator();
        }

        protected void btnStep3Next_Click(object sender, EventArgs e)
        {
            mvAddProperty.ActiveViewIndex = 3;
            RenderStepIndicator();
        }

        protected void btnAddAnotherRoom_Click(object sender, EventArgs e)
        {
            var addedRooms = Session["AddProp_Rooms"] as List<Room> ?? new List<Room>();

            decimal fallbackRent = 8500;
            decimal.TryParse(txtRentAmount.Text.Trim(), out fallbackRent);
            if (fallbackRent <= 0) fallbackRent = 8500;

            int capacity = 2;
            int.TryParse(txtRoomCapacity.Text.Trim(), out capacity);
            if (capacity <= 0) capacity = 2;

            decimal roomRent = fallbackRent;
            decimal.TryParse(txtRoomRent.Text.Trim(), out roomRent);
            if (roomRent <= 0) roomRent = fallbackRent;

            int roomNum = 101 + addedRooms.Count;
            addedRooms.Add(new Room
            {
                Number = roomNum.ToString(),
                Type = ddlRoomType.SelectedValue,
                Capacity = capacity,
                Occupied = 0,
                Rent = roomRent,
                Status = "Available"
            });

            Session["AddProp_Rooms"] = addedRooms;
            BindAddedRooms();
            lblRoomAddedMsg.Text = "✓ " + ddlRoomType.SelectedValue + " added.";
            txtRoomRent.Text = "";
        }

        protected void rptAddedRooms_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            if (e.CommandName == "RemoveRoom")
            {
                int index;
                if (int.TryParse(Convert.ToString(e.CommandArgument), out index))
                {
                    var addedRooms = Session["AddProp_Rooms"] as List<Room>;
                    if (addedRooms != null && index >= 0 && index < addedRooms.Count)
                    {
                        addedRooms.RemoveAt(index);
                        Session["AddProp_Rooms"] = addedRooms;
                    }
                }
                BindAddedRooms();
            }
        }

        private void BindAddedRooms()
        {
            var addedRooms = Session["AddProp_Rooms"] as List<Room> ?? new List<Room>();
            rptAddedRooms.DataSource = addedRooms;
            rptAddedRooms.DataBind();
        }

        protected void btnStep4Back_Click(object sender, EventArgs e)
        {
            mvAddProperty.ActiveViewIndex = 2;
            RenderStepIndicator();
        }

        protected void btnStep4Next_Click(object sender, EventArgs e)
        {
            mvAddProperty.ActiveViewIndex = 4;
            RenderStepIndicator();
        }

        protected void btnStep5Back_Click(object sender, EventArgs e)
        {
            mvAddProperty.ActiveViewIndex = 3;
            RenderStepIndicator();
        }

        protected void btnStep5Next_Click(object sender, EventArgs e)
        {
            mvAddProperty.ActiveViewIndex = 5;
            RenderStepIndicator();
        }

        protected void btnStep6Back_Click(object sender, EventArgs e)
        {
            mvAddProperty.ActiveViewIndex = 4;
            RenderStepIndicator();
        }

        protected void btnStep6Next_Click(object sender, EventArgs e)
        {
            // Handle file upload
            List<string> uploadedFilenames = Session["AddProp_UploadedImages"] as List<string> ?? new List<string>();
            try
            {
                string uploadDir = Server.MapPath("~/Images/properties/");
                if (!System.IO.Directory.Exists(uploadDir))
                {
                    System.IO.Directory.CreateDirectory(uploadDir);
                }

                if (fuImages.HasFiles)
                {
                    uploadedFilenames.Clear();
                    int idx = 0;
                    foreach (HttpPostedFile postedFile in fuImages.PostedFiles)
                    {
                        if (postedFile != null && postedFile.ContentLength > 0)
                        {
                            string ext = System.IO.Path.GetExtension(postedFile.FileName).ToLower();
                            if (ext == ".jpg" || ext == ".jpeg" || ext == ".png" || ext == ".webp")
                            {
                                string safeName = "prop_" + DateTime.Now.ToString("yyyyMMddHHmmssfff") + "_" + idx + ext;
                                string savePath = System.IO.Path.Combine(uploadDir, safeName);
                                postedFile.SaveAs(savePath);
                                uploadedFilenames.Add(safeName);
                                idx++;
                            }
                        }
                    }
                }
                else if (fuImages.HasFile)
                {
                    uploadedFilenames.Clear();
                    HttpPostedFile postedFile = fuImages.PostedFile;
                    if (postedFile != null && postedFile.ContentLength > 0)
                    {
                        string ext = System.IO.Path.GetExtension(postedFile.FileName).ToLower();
                        if (ext == ".jpg" || ext == ".jpeg" || ext == ".png" || ext == ".webp")
                        {
                            string safeName = "prop_" + DateTime.Now.ToString("yyyyMMddHHmmssfff") + "_0" + ext;
                            string savePath = System.IO.Path.Combine(uploadDir, safeName);
                            postedFile.SaveAs(savePath);
                            uploadedFilenames.Add(safeName);
                        }
                    }
                }

                if (uploadedFilenames.Count > 0)
                {
                    Session["AddProp_UploadedImages"] = uploadedFilenames;
                    lblUploadStatus.Text = "&#10003; " + uploadedFilenames.Count + " photo(s) uploaded successfully.";
                }
            }
            catch (Exception ex)
            {
                lblUploadStatus.Text = "Note: Could not upload file (" + ex.Message + "). Default photo will be used.";
            }

            // Populate review summary values
            litRevName.Text = txtPropName.Text.Trim();
            litRevType.Text = ddlPropType.SelectedValue;
            litRevCity.Text = ddlCity.SelectedValue;
            litRevRent.Text = "\u20B9" + txtRentAmount.Text.Trim() + "/month";
            litRevDeposit.Text = "\u20B9" + txtDepositAmount.Text.Trim();

            List<string> facilities = GetSelectedFacilities();
            litRevFacilities.Text = facilities.Count > 0 ? string.Join(", ", facilities) : "None selected";
            litRevFood.Text = chkFoodAvailable.Checked ? "Yes (" + ddlFoodType.SelectedValue + ")" : "No";

            if (uploadedFilenames != null && uploadedFilenames.Count > 0)
            {
                StringBuilder sb = new StringBuilder();
                sb.Append("<div style='display:flex; gap:8px; flex-wrap:wrap; margin-top:4px;'>");
                foreach (var img in uploadedFilenames)
                {
                    sb.Append("<img src='" + ResolveUrl("~/Images/properties/" + img) + "' style='width:60px; height:45px; object-fit:cover; border-radius:6px; border:1px solid #d4c2b8;' />");
                }
                sb.Append("</div>");
                litRevPhotos.Text = sb.ToString();
            }
            else
            {
                litRevPhotos.Text = "<span style='color:#7c6355; font-size:13px;'>Default photo will be assigned</span>";
            }

            mvAddProperty.ActiveViewIndex = 6;
            RenderStepIndicator();
        }

        protected void btnStep7Back_Click(object sender, EventArgs e)
        {
            mvAddProperty.ActiveViewIndex = 5;
            RenderStepIndicator();
        }

        protected void btnSubmitProperty_Click(object sender, EventArgs e)
        {
            decimal rent;
            decimal.TryParse(txtRentAmount.Text.Trim(), out rent);
            if (rent <= 0) rent = 8500;

            decimal deposit;
            decimal.TryParse(txtDepositAmount.Text.Trim(), out deposit);
            if (deposit <= 0) deposit = 10000;

            List<string> facilities = GetSelectedFacilities();

            var uploadedImages = Session["AddProp_UploadedImages"] as List<string>;
            string mainImageClass = "r1";
            string galleryImagesStr = null;
            if (uploadedImages != null && uploadedImages.Count > 0)
            {
                mainImageClass = uploadedImages[0];
                galleryImagesStr = string.Join(",", uploadedImages);
            }

            Property newProp = new Property
            {
                Name = txtPropName.Text.Trim(),
                City = ddlCity.SelectedValue,
                Area = txtFullAddress.Text.Trim(),
                Address = txtFullAddress.Text.Trim() + ", " + ddlCity.SelectedValue,
                Type = ddlPropType.SelectedValue,
                Gender = "Co-ed",
                Rent = rent,
                Deposit = deposit,
                Distance = "Nearby",
                IsActive = true,
                IsVerified = false,
                OwnerName = OwnerName,
                Description = "Modern student accommodation with quality amenities and convenient location.",
                ImageClass = mainImageClass,
                GalleryImages = galleryImagesStr,
                Rating = 0,
                ReviewCount = 0,
                Facilities = facilities
            };

            // 1. Save Property to SQL Server LocalDB via DbHelper
            int dbPropId = 0;
            try
            {
                dbPropId = DbHelper.AddProperty(newProp);
                if (dbPropId > 0)
                {
                    newProp.Id = dbPropId;
                }
            }
            catch { }

            if (newProp.Id == 0)
            {
                newProp.Id = SampleData.Properties.Count == 0 ? 1 : SampleData.Properties.Max(p => p.Id) + 1;
            }

            if (!SampleData.Properties.Any(p => p.Id == newProp.Id))
            {
                SampleData.Properties.Add(newProp);
            }

            // 2. Prepare Room inventory for this property (all added rooms, or current form room)
            List<Room> roomsToSave = Session["AddProp_Rooms"] as List<Room>;
            if (roomsToSave == null || roomsToSave.Count == 0)
            {
                int capacity = 2;
                int.TryParse(txtRoomCapacity.Text.Trim(), out capacity);
                if (capacity <= 0) capacity = 2;

                decimal roomRent = rent;
                decimal.TryParse(txtRoomRent.Text.Trim(), out roomRent);
                if (roomRent <= 0) roomRent = rent;

                roomsToSave = new List<Room>
                {
                    new Room
                    {
                        Number = "101",
                        Type = ddlRoomType.SelectedValue,
                        Capacity = capacity,
                        Occupied = 0,
                        Rent = roomRent,
                        Status = "Available"
                    }
                };
            }

            // 3. Save each Room to SQL Server LocalDB via DbHelper
            foreach (Room r in roomsToSave)
            {
                r.PropertyId = newProp.Id;
                r.PropertyName = newProp.Name;

                int dbRoomId = 0;
                try
                {
                    dbRoomId = DbHelper.AddRoom(r);
                    if (dbRoomId > 0)
                    {
                        r.Id = dbRoomId;
                    }
                }
                catch { }

                if (r.Id == 0)
                {
                    r.Id = SampleData.Rooms.Count == 0 ? 1 : SampleData.Rooms.Max(rm => rm.Id) + 1;
                }

                if (!SampleData.Rooms.Any(rm => rm.Id == r.Id))
                {
                    SampleData.Rooms.Add(r);
                }
            }

            Session.Remove("AddProp_Rooms");
            Session.Remove("AddProp_UploadedImages");
            mvAddProperty.ActiveViewIndex = 7;
            RenderStepIndicator();
        }
    }
}
