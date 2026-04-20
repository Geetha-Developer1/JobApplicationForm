<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="JobApplicationMain.aspx.cs" Inherits="JobApplicationForm.JobApplicationMain" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
    
</head>
<body>
    <form id="form1" runat="server">
        <div>
            <table align="center">
                <tr>
                    <td>
                        <asp:Label ID="lblhead" runat="server" Text="Job Application Form" ForeColor="#cc0000" Font-Bold="true" Font-size="50px"></asp:Label>
                            
                    </td>
                </tr>
            </table>
            <table align="center">
                <tr>
                    <td>
                        <br />
                        <br />
                        <br />
                        <br /><br />
                        <asp:Button ID="btnfresher" runat="server" Text="Apply as Fresher" OnClick="btnfresher_Click" BackColor="MistyRose" Font-Bold="true"  Width="300px" Height="50px"/>
                    </td>
                    <td>
                        <br />
<br />
<br />
<br /><br />
                      &nbsp;&nbsp;&nbsp;
                       <asp:Button ID="btnexperience" runat="server" Text="Apply for Experience" OnClick="btnexperience_Click" BackColor="MistyRose" Font-Bold="true" Width="300px" Height="50px" />
                    </td>
                </tr>
            </table>
        </div>
    </form>
</body>
</html>
