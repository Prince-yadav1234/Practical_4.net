using System;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace OnlineEventRegistration
{
    public partial class Registration : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
        }

        protected void btnRegister_Click(object sender, EventArgs e)
        {
            if (Page.IsValid)
            {
                // Display a summary message using form values declared in the designer partial class
                lblMessage.CssClass = "success";
                lblMessage.Text = "Registration Successful!<br/>" +
                                  "Name: " + txtName.Text +
                                  "<br/>Email: " + txtEmail.Text +
                                  "<br/>Phone: " + txtPhone.Text +
                                  "<br/>Event: " + (ddlEvent.SelectedItem != null ? ddlEvent.SelectedItem.Text : string.Empty) +
                                  "<br/>Gender: " + (rblGender.SelectedItem != null ? rblGender.SelectedItem.Text : string.Empty) +
                                  "<br/>Ticket: " + (rblTicket.SelectedItem != null ? rblTicket.SelectedItem.Text : string.Empty) +
                                  "<br/>Number of Tickets: " + txtTickets.Text;
            }
        }

        protected void cvTerms_ServerValidate(object source, ServerValidateEventArgs args)
        {
            args.IsValid = chkTerms.Checked;
        }
    }
}
