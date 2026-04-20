<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Experienceform.aspx.cs" Inherits="JobApplicationForm.Experienceform" %>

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
                    <h1>Experienced IT Job Application form</h1>
                </td>
            </tr>
                <tr>
                    <td>
                        <h2>Personal Details</h2>
                    </td>
                </tr>
                <tr>
                    <td>
                        <asp:Label ID="lblfname" runat="server" Text="First Name: "></asp:Label>
                    </td>
                    <td>
                        <asp:TextBox ID="txtfname" runat="server"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvfname" runat="server" ControlToValidate="txtfname" ErrorMessage="Please Enter Firstname " ForeColor="Red"></asp:RequiredFieldValidator>
                        <asp:RegularExpressionValidator ID="revfname" runat="server" ControlToValidate="txtfname" ErrorMessage="Firstname should be in Aplhabets" ValidationExpression="^[A-Za-z]+$" ForeColor="Red"></asp:RegularExpressionValidator>
                    </td>
                </tr>
                <tr>
                    <td>
                        <asp:Label ID="lbllname" runat="server" Text="Last Name: "></asp:Label>
                       
                    </td>
                    <td>
                        <asp:TextBox ID="txtlname" runat="server"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvlname" runat="server" ControlToValidate="txtlname" ErrorMessage="Please Enter Lastname " ForeColor="Red"></asp:RequiredFieldValidator>
                        <asp:RegularExpressionValidator ID="revlname" runat="server" ControlToValidate="txtlname" ErrorMessage="Lastname should be in Aplhabets" ValidationExpression="^[A-Za-z]+$" ForeColor="Red"></asp:RegularExpressionValidator>

                    </td>
                </tr>
                <tr>
                    <td>
                        <asp:Label ID="lbldob" runat="server" Text="Date Of Birth: "></asp:Label>
                    </td>
                    <td>
                
                        <asp:TextBox ID="txtdob" runat="server" TextMode="Date"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvdob" runat="server" ControlToValidate="txtdob" ErrorMessage="Please Enter Date of Birth " ForeColor="Red"></asp:RequiredFieldValidator>
                    </td>
                </tr>
                <tr>
                    <td>
                        <asp:Label ID="lblgender" runat="server" Text="Gender: "></asp:Label>
                    </td>
                    <td>
                        <asp:RadioButton ID="rbfemale" runat="server" Text="Female" GroupName="gender" AutoPostBack="true" />
                        <asp:RadioButton ID="rbmale" runat="server" Text="Male" GroupName="gender" AutoPostBack="true" />
                        <asp:RadioButton ID="rbothers" runat="server" Text="Others" GroupName="gender" AutoPostBack="true" />
                        <asp:CustomValidator ID="cvgender" runat="server" OnServerValidate="cvgender_ServerValidate" ErrorMessage="Gender is Mandatory" ForeColor="Red" ></asp:CustomValidator>
                    </td>
                </tr>
                <tr>
                    <td>
                        <asp:Label ID="lblphno" runat="server" Text="Contact NO: "></asp:Label>
                    </td>
                    <td>
                        <asp:TextBox ID="txtphno" runat="server"></asp:TextBox>
                         <asp:RequiredFieldValidator ID="rfvphno" runat="server" ControlToValidate="txtphno" ErrorMessage="Please Enter Contact No " ForeColor="Red"></asp:RequiredFieldValidator>
                         <asp:RegularExpressionValidator ID="revphno" runat="server" ControlToValidate="txtphno" ErrorMessage="Contact No should Contain 10 digits" ValidationExpression="^\d{10}$" ForeColor="Red"></asp:RegularExpressionValidator>

                    </td>
                </tr>
                <tr>
                    <td>
                        <asp:Label ID="lblemail" runat="server" Text="Email ID: "></asp:Label>
                    </td>
                    <td>
                        <asp:TextBox ID="txtemail" runat="server" TextMode="Email"></asp:TextBox>
                         <asp:RequiredFieldValidator ID="rfvemail" runat="server" ControlToValidate="txtemail" ErrorMessage="Please Enter Email ID " ForeColor="Red"></asp:RequiredFieldValidator>
                        <asp:RegularExpressionValidator ID="revemail" runat="server" ControlToValidate="txtemail" ErrorMessage="Mail ID should contain'@' and '.' Symbals" ValidationExpression="^[A-Za-z0-9]+@[A-Za-z]+\.[a-z]{2,}$" ForeColor="Red"></asp:RegularExpressionValidator>

                    </td>
                </tr>
                <tr>
                    <td>
                        <asp:Label ID="lbladdress" runat="server" Text="Address: "></asp:Label>
                    </td>
                    <td>
                        <asp:TextBox ID="txtaddress" runat="server" TextMode="MultiLine" ></asp:TextBox>
                         <asp:RequiredFieldValidator ID="rfvaddress" runat="server" ControlToValidate="txtaddress" ErrorMessage="Please Enter Address " ForeColor="Red"></asp:RequiredFieldValidator>
                    </td>
                </tr>
                <tr>
                    <td>
                        <h2>Educational Details</h2>
                    </td>
                </tr>
                <tr>
                    <td>
                        <asp:Label ID="lblssc" runat="server" Text="SSC Board: " Font-Bold="true" Font-Size="Large"></asp:Label>
                    </td>
                    <td>
                        <asp:TextBox ID="txtssc" runat="server"></asp:TextBox>
                         <asp:RequiredFieldValidator ID="rfvssc" runat="server" ControlToValidate="txtssc" ErrorMessage="Please Enter SSC Board " ForeColor="Red"></asp:RequiredFieldValidator>
                    </td>
                </tr>
                <tr>
                    <td>
                        <asp:Label ID="lblshname" runat="server" Text="Shool Name: "></asp:Label>
                    </td>
                    <td>
                        <asp:TextBox ID="txtshname" runat="server"></asp:TextBox>
                         <asp:RequiredFieldValidator ID="rfvshname" runat="server" ControlToValidate="txtshname" ErrorMessage="Please Enter Shool name " ForeColor="Red"></asp:RequiredFieldValidator>
                    </td>
                </tr>
                <tr>
                    <td>
                        <asp:Label ID="lblpy" runat="server" Text="Passed Year: "></asp:Label>
                    </td>
                    <td>
                        <asp:TextBox ID="txtpy" runat="server" TextMode="Number"></asp:TextBox>
                         <asp:RequiredFieldValidator ID="rfvpy" runat="server" ControlToValidate="txtpy" ErrorMessage="Please Enter Passed Out Year " ForeColor="Red"></asp:RequiredFieldValidator>
                    </td>
                </tr>
                <tr>
                    <td>
                        <asp:Label ID="lblpom" runat="server" Text="Percentage of Marks: "></asp:Label>
                    </td>
                    <td>
                        <asp:TextBox ID="txtpom" runat="server" TextMode="Range"></asp:TextBox>
                         <asp:RequiredFieldValidator ID="rfvpom" runat="server" ControlToValidate="txtpom" ErrorMessage="Please Enter Percentage of marks " ForeColor="Red"></asp:RequiredFieldValidator>
                    </td>
                </tr>
                <tr>
                    <td>
                         <asp:Label ID="lblinter" runat="server" Text="Intermediate: " Font-Bold="true" Font-Size="Large"></asp:Label>
                    </td>
                    <td>
                    <asp:DropDownList ID="ddlinter" runat="server">
                        <asp:ListItem>--select group--</asp:ListItem>
                        <asp:ListItem>MPC</asp:ListItem>
                         <asp:ListItem>CEC</asp:ListItem>
                         <asp:ListItem>MEC</asp:ListItem>
                    </asp:DropDownList>
                    <asp:RequiredFieldValidator ID="rfvinter" runat="server" ControlToValidate="ddlinter" ErrorMessage="Select your group" ForeColor="Red"></asp:RequiredFieldValidator>
                  </td>
                </tr>
                <tr>
                    <td>
                        <asp:Label ID="lblinterclgname" runat="server" Text="College Name: "></asp:Label>
                    </td>
                    <td>
                          <asp:TextBox ID="txtinterclgname" runat="server"></asp:TextBox>
                          <asp:RequiredFieldValidator ID="rfvinterclgname" runat="server" ControlToValidate="txtinterclgname" ErrorMessage="Please Enter Intermediate College name " ForeColor="Red"></asp:RequiredFieldValidator>
                          
                    </td>
                </tr>
                <tr>
                    <td>
                      <asp:Label ID="lblinterpy" runat="server" Text="Passed Year: "></asp:Label>
                    </td>
                    <td>
                       <asp:TextBox ID="txtinterpy" runat="server" TextMode="Number"></asp:TextBox>
                       <asp:RequiredFieldValidator ID="rfvinterpy" runat="server" ControlToValidate="txtinterpy" ErrorMessage="Please Enter Passed Out Year " ForeColor="Red"></asp:RequiredFieldValidator>
                     </td>
                </tr>
                <tr>
                    <td>
                       <asp:Label ID="lblinterpom" runat="server" Text="Percentage of Marks: "></asp:Label>
                    </td>
                       <td>
                        <asp:TextBox ID="txtinterpom" runat="server" TextMode="Range"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvinterpom" runat="server" ControlToValidate="txtinterpom" ErrorMessage="Please Enter Percentage of marks " ForeColor="Red"></asp:RequiredFieldValidator>
                   </td>
                </tr>

                 <tr>
                   <td>
                     <asp:Label ID="lbldegree" runat="server" Text="Degree: " Font-Bold="true" Font-Size="Large"></asp:Label>
     </td>
     <td>
     <asp:DropDownList ID="ddldegree" runat="server">
         <asp:ListItem>--select group--</asp:ListItem>
         <asp:ListItem>Bsc Computers</asp:ListItem>
          <asp:ListItem>Bcom Computer</asp:ListItem>
          <asp:ListItem>BCA</asp:ListItem>
     </asp:DropDownList>
     <asp:RequiredFieldValidator ID="rfvdegree" runat="server" ControlToValidate="ddldegree" ErrorMessage="Select your group" ForeColor="Red"></asp:RequiredFieldValidator>
   </td>
 </tr>
 <tr>
     <td>
         <asp:Label ID="lbldegreeclgname" runat="server" Text="College Name: "></asp:Label>
     </td>
     <td>
           <asp:TextBox ID="txtdegreeclgname" runat="server"></asp:TextBox>
           <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" ControlToValidate="txtdegreeclgname" ErrorMessage="Please Enter Degree College name " ForeColor="Red"></asp:RequiredFieldValidator>
           
     </td>
 </tr>
                <tr>
                    <td>
                        <asp:Label ID="lbldegreeuname" runat="server" Text="Univercity Name: "></asp:Label>
                    </td>
                    <td>
                        <asp:TextBox ID="txtdegreeuname" runat="server" ></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvdegreeuname" runat="server" ControlToValidate="txtdegreeuname" ErrorMessage="Please Enter Univercity Name" ForeColor="Red"></asp:RequiredFieldValidator>
                    </td>
                </tr>
 <tr>
     <td>
       <asp:Label ID="lbldegreepy" runat="server" Text="Passed Year: "></asp:Label>
     </td>
     <td>
        <asp:TextBox ID="txtdegreepy" runat="server" TextMode="Number"></asp:TextBox>
        <asp:RequiredFieldValidator ID="rfvdegreepy" runat="server" ControlToValidate="txtdegreepy" ErrorMessage="Please Enter Passed Out Year " ForeColor="Red"></asp:RequiredFieldValidator>
      </td>
 </tr>
 <tr>
     <td>
        <asp:Label ID="lbldegreepom" runat="server" Text="Percentage of Marks: "></asp:Label>
     </td>
        <td>
         <asp:TextBox ID="txtdegreepom" runat="server" TextMode="Range"></asp:TextBox>
         <asp:RequiredFieldValidator ID="rfvdegreepom" runat="server" ControlToValidate="txtdegreepom" ErrorMessage="Please Enter Percentage of marks " ForeColor="Red"></asp:RequiredFieldValidator>
    </td>
 </tr>
         <tr>
         <td>
          <asp:Label ID="lblpg" runat="server" Text="Post Graduation: " Font-Bold="true" Font-Size="Large"></asp:Label>
    </td>
    <td>
    <asp:DropDownList ID="ddlpg" runat="server">
        <asp:ListItem>--select group--</asp:ListItem>
        <asp:ListItem>MCA</asp:ListItem>
         <asp:ListItem>MBA</asp:ListItem>
         <asp:ListItem>Msc Computers</asp:ListItem>
    </asp:DropDownList>
    
  </td>
</tr>
<tr>
    <td>
        <asp:Label ID="lblpgclgname" runat="server" Text="College Name: "></asp:Label>
    </td>
    <td>
          <asp:TextBox ID="txtpgclgname" runat="server"></asp:TextBox>
          
          
    </td>
</tr>
               <tr>
                   <td>
                       <asp:Label ID="lblpguname" runat="server" Text="Univercity Name: "></asp:Label>
                   </td>
                   <td>
                       <asp:TextBox ID="txtpguname" runat="server" ></asp:TextBox>
                      
                   </td>
               </tr>
<tr>
    <td>
      <asp:Label ID="lblpgpy" runat="server" Text="Passed Year: "></asp:Label>
    </td>
    <td>
       <asp:TextBox ID="txtpgpy" runat="server" TextMode="Number"></asp:TextBox>
       
     </td>
</tr>
<tr>
    <td>
       <asp:Label ID="lblpgpom" runat="server" Text="Percentage of Marks: "></asp:Label>
    </td>
       <td>
        <asp:TextBox ID="txtpgpom" runat="server" TextMode="Range"></asp:TextBox>
        
   </td>
</tr>

                <tr>
                    <td>
                        <h2> Skill Set</h2>
                    </td>
                </tr>
                <tr>
                    <td>
                        <asp:Label ID="lblos" runat="server" Text="Operating System: "></asp:Label>
                    </td>
                    <td>
                    <asp:TextBox ID="txtos" runat="server" TextMode="MultiLine"></asp:TextBox>
                        </td>
                </tr>
                <tr>
                    <td>
                        <asp:Label ID="lblpl" runat="server" Text="Programming Languages: "></asp:Label>
                    </td>
                    <td>
                        <asp:TextBox ID="txtpl" runat="server" TextMode="MultiLine"></asp:TextBox>
                    </td>
                </tr>
                <tr>
                    <td>
                        <asp:Label ID="lbldb" runat="server" Text="Database: "></asp:Label>
                    </td>
                    <td>
                        <asp:TextBox ID="txtdb" runat="server" TextMode="MultiLine"></asp:TextBox>
                    </td>
                </tr>
                <tr>
                    <td>
                        <asp:Label ID="lblnet" runat="server" Text="Networks: "></asp:Label>
                    </td>
                    <td>
                        <asp:TextBox ID="txtnet" runat="server" TextMode="MultiLine"></asp:TextBox>
                    </td>
                </tr>
                <tr>
                    <td>
                        <asp:Label ID="lblosk" runat="server" Text="Other Skills: "></asp:Label>
                    </td>
                    <td>
                        <asp:TextBox ID="txtosk" runat="server" TextMode="MultiLine"></asp:TextBox>
                    </td>
                </tr>
                
                            <tr>
                                <td>
                                    <h2>Experience Details:</h2>
                                </td>
                            </tr>
                            <tr>
                                <td>
                                    <asp:Label ID="copname" runat="server" Text="Company Name: "></asp:Label>
                                </td>
                                <td>
                                    <asp:TextBox ID="txtcopname" runat="server"></asp:TextBox>
                                    <asp:RequiredFieldValidator ID="rfvcopname" runat="server" ControlToValidate="txtcopname" ErrorMessage="Please Enter Company Name" ForeColor="Red"></asp:RequiredFieldValidator>
                                </td>
                            </tr>
                            <tr>
                                <td>
                                  <asp:Label ID="lblcopadd" runat="server" Text="Company Address: "></asp:Label>
                                </td>
                                <td>
                                     <asp:TextBox ID="txtcopadd" runat="server" TextMode="MultiLine"></asp:TextBox>
                                     <asp:RequiredFieldValidator ID="rfvcopadd" runat="server" ControlToValidate="txtcopadd" ErrorMessage="Please Enter Company Address" ForeColor="Red"></asp:RequiredFieldValidator>

                                </td>
                            </tr>
                            <tr>
                                <td>
                                    <asp:Label ID="lblcopphno" runat="server" Text="Company Contact Number: "></asp:Label>
                                </td>
                                <td>
                                   <asp:TextBox ID="txtcopphno" runat="server" TextMode="Phone"></asp:TextBox>
                                    <asp:RequiredFieldValidator ID="rfvcopphno" runat="server" ControlToValidate="txtcopphno" ErrorMessage="Please Enter Company Contact Number" ForeColor="Red"></asp:RequiredFieldValidator>

                                </td>
                            </tr>
                            <tr>
                                <td>
                                    <asp:Label ID="lblcopwebsite" runat="server" Text="Company Website: "></asp:Label>
                                </td>
                                <td>
                                     <asp:TextBox ID="txtcopwebsite" runat="server" TextMode="Url"></asp:TextBox>
                                     <asp:RequiredFieldValidator ID="rfvcopwebsite" runat="server" ControlToValidate="txtcopwebsite" ErrorMessage="Please Enter Company WebSite" ForeColor="Red"></asp:RequiredFieldValidator>

                                </td>
                            </tr>
                            <tr>
                                <td>
                                     <asp:Label ID="lbldesig" runat="server" Text="Designation: "></asp:Label>
                                </td>
                                <td>
                                    <asp:TextBox ID="txtdesig" runat="server"></asp:TextBox>
                                    <asp:RequiredFieldValidator ID="rfvdesig" runat="server" ControlToValidate="txtdesig" ErrorMessage="Please Enter Designation" ForeColor="Red"></asp:RequiredFieldValidator>

                                </td>
                            </tr>
                            <tr>
                                <td>
                                    <asp:Label ID="lblrar" runat="server" Text="Roles And Responsabilityes: "></asp:Label>
                                </td>
                                <td>
                                    <asp:TextBox ID="txtrar" runat="server" TextMode="Number"></asp:TextBox>
                                     <asp:RequiredFieldValidator ID="rfvrar" runat="server" ControlToValidate="txtrar" ErrorMessage="Please Enter Roles&Responsabilityes" ForeColor="Red"></asp:RequiredFieldValidator>

                                </td>
                            </tr>
                            <tr>
                                <td>
                                   <asp:Label ID="lblctc" runat="server" Text="Current CTC(Salary): "></asp:Label>
                                </td>
                                <td>
                                     <asp:TextBox ID="txtctc" runat="server"></asp:TextBox>
                                      <asp:RequiredFieldValidator ID="rfvctc" runat="server" ControlToValidate="txtctc" ErrorMessage="Please Enter Your current CTC" ForeColor="Red"></asp:RequiredFieldValidator>

                                </td>
                            </tr>
                            <tr>
    <td>
        <asp:Button ID="btnsubmit" runat="server" Text="Submit" OnClick="btnsubmit_Click" />
    </td>
    <td>
        <asp:Button ID="btnreset" runat="server" Text="Reset" OnClick="btnreset_Click" />
    </td>
</tr>
                
             </table>

            <table align="center">
                <tr>
                    <td>
                          <asp:Label ID="lblpdd" runat="server" Text="Personal Details: " Font-Bold="true" Font-Size="20px" ForeColor="Blue"></asp:Label>
                    </td>
                </tr>
                <tr>
                    <td>
                        <asp:Label ID="lblmsg" runat="server" Font-Bold="true" ForeColor="Blue" Font-Size="20px"></asp:Label>
                    </td>
                </tr>
                 <tr>
     <td>
         <asp:Label ID="lblfnamed" runat="server"></asp:Label>
     </td>
 </tr>
                 <tr>
     <td>
         <asp:Label ID="lbllnamed" runat="server"></asp:Label>
     </td>
 </tr>
                 <tr>
     <td>
         <asp:Label ID="lbldobd" runat="server"></asp:Label>
     </td>
 </tr>
                 <tr>
     <td>
         <asp:Label ID="lblgenderd" runat="server"></asp:Label>
     </td>
 </tr>
                 <tr>
     <td>
         <asp:Label ID="lblphnod" runat="server"></asp:Label>
     </td>
 </tr>
                 <tr>
     <td>
         <asp:Label ID="lblmaild" runat="server"></asp:Label>
     </td>
 </tr>
                 <tr>
     <td>
         <asp:Label ID="lbladdressd" runat="server"></asp:Label>
     </td>
 </tr>
                <tr>
    <td>
        <asp:Label ID="lbledd" runat="server" Text="Educational Details: " Font-Bold="true" Font-Size="20px" ForeColor="Blue"></asp:Label>
    </td>
</tr>
                </table>

            <table  id="etable" align="center" border="1" >
                
                <tr>
                   
                    <td>
                        <h3>Group</h3>
                    </td>
                    <td>
                        <h3>School Name/college Name with Univercity</h3>
                    </td>
                    
                    <td>
                       <h3> year of Passing</h3>
                    </td>
                    <td>
                        <h3>Percentage of Marks</h3>
                    </td>
                </tr>
                
   <tr>
    <td>
        <asp:Label ID="lblsscd" runat="server" Font-Bold="true" ForeColor="Blue" ></asp:Label>
    </td>

                              
    <td>
        <asp:Label ID="lblshoolnd" runat="server"></asp:Label>
    </td>

    <td>
        <asp:Label ID="lblpyd" runat="server"></asp:Label>
    </td>

    <td>
        <asp:Label ID="lblpmd" runat="server"></asp:Label>
    </td>
 </tr>
                <tr>
    <td>
        <asp:Label ID="lblinterd" runat="server" Font-Bold="true" ForeColor="Blue"></asp:Label>
    </td>

    <td>
        <asp:Label ID="lblinterclgnamed" runat="server"></asp:Label>
    </td>

    <td>
        <asp:Label ID="lblinterpyd" runat="server"></asp:Label>
    </td>
    <td>
        <asp:Label ID="lblinterpmd" runat="server"></asp:Label>
    </td>
     </tr>

  <tr>
    <td>
        <asp:Label ID="lbldegreed" runat="server" Font-Bold="true" ForeColor="Blue"></asp:Label>
    </td>

    <td>
        <asp:Label ID="lbldcld" runat="server"></asp:Label>
    
       </td>

    <td>
        <asp:Label ID="lbldpyd" runat="server"></asp:Label>
    </td>

    <td>
        <asp:Label ID="lbldpmd" runat="server"></asp:Label>
    </td>
</tr>
  <tr>
    <td>
        <asp:Label ID="lblpgd" runat="server" Font-Bold="true" ForeColor="Blue"></asp:Label>
    </td>

    <td>
        <asp:Label ID="lblpgclnd" runat="server"></asp:Label>
    </td>

    <td>
        <asp:Label ID="lblpgpyd" runat="server"></asp:Label>
    </td>

    <td>
        <asp:Label ID="lblpgpmd" runat="server"></asp:Label>
    </td>
</tr>
                             </table>
            <table align="center" >
                <tr>
                    <td>
                          <asp:Label ID="lblssd" runat="server" Text="Skill Set: " Font-Bold="true" Font-Size="20px" ForeColor="Blue"></asp:Label>
                    </td>
                </tr>
                <tr>
                    <td>
                        <asp:Label ID="lblosd" runat="server" Font-Bold="true" ForeColor="Blue" Font-Size="20px"></asp:Label>
                    </td>
                </tr>
                                <tr>

    <td>
        <asp:Label ID="lblopd" runat="server"></asp:Label>
    </td>
</tr>
                                <tr>
    <td>
        <asp:Label ID="lblpld" runat="server"></asp:Label>
    </td>
</tr>
                                <tr>
    <td>
        <asp:Label ID="lbldatabd" runat="server"></asp:Label>
    </td>
</tr>
                                <tr>
    <td>
        <asp:Label ID="lblnetwd" runat="server"></asp:Label>
    </td>
</tr>
                                <tr>
    <td>
        <asp:Label ID="lblothersd" runat="server"></asp:Label>
    </td>
</tr>
                <tr>
                    <td>
                        <asp:Label ID="comdetails" runat="server" Text="Company Details:" Font-Bold="true" ForeColor="Blue" Font-Size="20px"></asp:Label>
                    </td>
                </tr>
                <tr>
                    <td>
                    <asp:Label ID="lblcnd" runat="server" ></asp:Label>
                        </td>
                 </tr>
                  <tr>
      <td>
      <asp:Label ID="lblcaddd" runat="server" ></asp:Label>
          </td>
   </tr>
                  <tr>
      <td>
      <asp:Label ID="lblcphnod" runat="server" ></asp:Label>
          </td>
   </tr>
                  <tr>
      <td>
      <asp:Label ID="lblcwebd" runat="server" ></asp:Label>
          </td>
   </tr>
                  <tr>
      <td>
      <asp:Label ID="lblcdesigd" runat="server" ></asp:Label>
          </td>
   </tr>
                  <tr>
      <td>
      <asp:Label ID="lblcrard" runat="server" ></asp:Label>
          </td>
   </tr>
                  <tr>
      <td>
      <asp:Label ID="lblcctcd" runat="server" ></asp:Label>
          </td>
   </tr>
            </table>
        </div>
    </form>
</body>
</html>
