// Decompiled by Jad v1.5.8g. Copyright 2001 Pavel Kouznetsov.
// Jad home page: http://www.kpdus.com/jad.html
// Decompiler options: packimports(3) 
// Source File Name:   GetData.java

package Common;

import db.CloudDB;
import java.io.PrintStream;
import java.sql.ResultSet;
import java.util.ArrayList;
import javax.servlet.http.*;

public class GetData extends HttpServlet
{

    public GetData()
    {
        org_id = "";
        i = 0;
        emp_id = "";
        id = "";
        e_id = new ArrayList();
        organ_id = new ArrayList();
        organ_name = new ArrayList();
        stat_orgid = new ArrayList();
        stat_orgnam = new ArrayList();
        stat_orgstat = new ArrayList();
        stat_empid = new ArrayList();
        emp_teamid = new ArrayList();
        emp_name = new ArrayList();
        emp_des = new ArrayList();
        strHTML = "";
        orgid = "";
        rs_slt = null;
        sql = "";
        rs = null;
        login_id = "";
        fileID = new ArrayList();
        fileName = new ArrayList();
        dateUpload = new ArrayList();
        filetype = new ArrayList();
        del_fileid = new ArrayList();
        del_filename = new ArrayList();
        downpermit = true;
    }

    public void doPost(HttpServletRequest request, HttpServletResponse response)
    {
        session = request.getSession();
        emp_id = (String)session.getAttribute("Emp_id");
        db = new CloudDB();
        id = (String)session.getAttribute("Admin_id");
        try
        {
            String sql_slt = (new StringBuilder("SELECT org_id FROM `emp_details`where emp_id='")).append(emp_id).append("'").toString();
            rs_slt = db.selectQuery(sql_slt);
            if(rs_slt.next())
                orgid = rs_slt.getString(1);
            login_id = session.getAttribute("login_id").toString();
            getMstPermission();
            getMstTeam();
        }
        catch(Exception e)
        {
            e.printStackTrace();
        }
    }

    public void viewDeletedFiles()
        throws Exception
    {
        i = 0;
        String sql_del = (new StringBuilder("SELECT * FROM `file_details` where org_id='")).append(orgid).append("' and fileview='Deleted'").toString();
        System.out.println((new StringBuilder("The Delete Value query is")).append(sql_del).toString());
        for(ResultSet rs_del = db.selectQuery(sql_del); rs_del.next();)
        {
            del_fileid.add(i, rs_del.getString(1));
            del_filename.add(i, rs_del.getString(5));
            i++;
        }

    }

    public void viewOrganizationEmployee()
        throws Exception
    {
        i = 0;
        String sql_sltorgid = (new StringBuilder("SELECT org_id FROM `emp_details` where emp_id='")).append(emp_id).append("'").toString();
        CloudDB db = new CloudDB();
        ResultSet rs_orgid = db.selectQuery(sql_sltorgid);
        if(rs_orgid.next())
            org_id = rs_orgid.getString(1);
        String sql_emp = (new StringBuilder("SELECT * FROM `emp_details` where org_id='")).append(org_id).append("'").toString();
        for(ResultSet rs_emp = db.selectQuery(sql_emp); rs_emp.next();)
        {
            e_id.add(i, rs_emp.getString(1));
            emp_teamid.add(i, rs_emp.getString(3));
            emp_name.add(i, rs_emp.getString(4));
            emp_des.add(i, rs_emp.getString(5));
            i++;
        }

        System.out.println((new StringBuilder("The Emp_id")).append(emp_name).toString());
    }

    public void getOrganizationStatus()
        throws Exception
    {
        i = 0;
        String sql_orgstat = "SELECT `cloudcomputing`.`login_details`.`emp_id`, `cloudcomputing`.`login_details`.`r_id`,`cloudcomputing`.`emp_details`.`emp_id`, `cloudcomputing`.`emp_details`.`org_id`,`cloudcomputing`.`org_details`.`org_id`, `cloudcomputing`.`org_details`.`org_name`,`cloudcomputing`.`login_details`.`adminstatus` FROM `cloudcomputing`.`login_details` JOIN `cloudcomputing`.`emp_details` ON `cloudcomputing`.`login_details`.`emp_id` = `cloudcomputing`.`emp_details`.`emp_id` JOIN `cloudcomputing`.`org_details` ON `cloudcomputing`.`emp_details`.`org_id` = `cloudcomputing`.`org_details`.`org_id` where `cloudcomputing`.`login_details`.`r_id` = 2 AND `cloudcomputing`.`login_details`.`adminstatus` = 'Access' OR `cloudcomputing`.`login_details`.`adminstatus` = 'Blocked'";
        for(ResultSet rs_orgstat = db.selectQuery(sql_orgstat); rs_orgstat.next();)
        {
            stat_empid.add(i, rs_orgstat.getString(1));
            stat_orgid.add(i, rs_orgstat.getString(5));
            stat_orgnam.add(i, rs_orgstat.getString(6));
            stat_orgstat.add(i, rs_orgstat.getString(7));
            i++;
        }

        System.out.println((new StringBuilder("The Add in Array list****")).append(stat_empid).toString());
    }

    public void getOrganizationDetails()
        throws Exception
    {
        String sql_orglist = "SELECT org_id,org_name FROM `org_details`";
        System.out.println((new StringBuilder("The Organixation sql is")).append(sql_orglist).toString());
        for(ResultSet rs_org = db.selectQuery(sql_orglist); rs_org.next();)
        {
            organ_id.add(i, rs_org.getString(1));
            organ_name.add(i, rs_org.getString(2));
            i++;
        }

    }

    public String getMstTeam()
        throws Exception
    {
        strHTML = "";
        sql = (new StringBuilder("SELECT * FROM `team_details` where org_id='")).append(orgid).append("'").toString();
        rs = db.selectQuery(sql);
        for(strHTML = "<option value=0>Select Team</option>"; rs.next(); strHTML = (new StringBuilder(String.valueOf(strHTML))).append("<option value=").append(rs.getString(1)).append(">").append(rs.getString(3)).append("</option>").toString());
        return strHTML;
    }

    public String getMstPermission()
        throws Exception
    {
        strHTML = "";
        sql = "SELECT * FROM `mst_permissions`";
        rs = db.selectQuery(sql);
        for(strHTML = "<option value=0>Select Permissions</option>"; rs.next(); strHTML = (new StringBuilder(String.valueOf(strHTML))).append("<option value=").append(rs.getString(1)).append(">").append(rs.getString(2)).append("</option>").toString());
        return strHTML;
    }

    public String getOrgName()
        throws Exception
    {
        strHTML = "";
        sql = (new StringBuilder("SELECT o.org_name FROM `login_details` as l,`emp_details` as e,`org_details` as o where l.login_id='")).append(login_id).append("' and e.emp_id=l.emp_id and o.org_id=e.org_id").toString();
        rs = db.selectQuery(sql);
        if(rs.next())
            strHTML = rs.getString(1);
        return strHTML;
    }

    public String getTeamName()
        throws Exception
    {
        strHTML = "";
        sql = (new StringBuilder("SELECT t.team_name FROM `login_details` as l,`emp_details` as e,`team_details` as t where l.login_id='")).append(login_id).append("' and e.emp_id=l.emp_id and t.team_id=e.team_id").toString();
        rs = db.selectQuery(sql);
        if(rs.next())
            strHTML = rs.getString(1);
        db.closeConnection();
        return strHTML;
    }

    public String getEmpID()
        throws Exception
    {
        strHTML = "";
        sql = (new StringBuilder("SELECT emp_id FROM `login_details` where login_id='")).append(login_id).append("'").toString();
        rs = db.selectQuery(sql);
        if(rs.next())
            strHTML = rs.getString(1);
        db.closeConnection();
        return strHTML;
    }

    public String getOrgID()
        throws Exception
    {
        strHTML = "";
        sql = (new StringBuilder("SELECT e.org_id FROM `login_details` as l,`emp_details` as e where l.login_id='")).append(login_id).append("' and e.emp_id=l.emp_id;").toString();
        rs = db.selectQuery(sql);
        if(rs.next())
            strHTML = rs.getString(1);
        db.closeConnection();
        return strHTML;
    }

    public String getTeamID()
        throws Exception
    {
        strHTML = "";
        sql = (new StringBuilder("SELECT e.team_id FROM `login_details` as l,`emp_details` as e where l.login_id='")).append(login_id).append("' and e.emp_id=l.emp_id;").toString();
        rs = db.selectQuery(sql);
        if(rs.next())
            strHTML = rs.getString(1);
        db.closeConnection();
        return strHTML;
    }

    public String getPermissionLevel()
        throws Exception
    {
        strHTML = "";
        sql = (new StringBuilder("SELECT e.p_id FROM `login_details` as l,`emp_details` as e where l.login_id='")).append(login_id).append("' and e.emp_id=l.emp_id;").toString();
        rs = db.selectQuery(sql);
        if(rs.next())
            strHTML = rs.getString(1);
        db.closeConnection();
        return strHTML;
    }

    public String getTypeID(String type)
        throws Exception
    {
        strHTML = "";
        sql = (new StringBuilder("SELECT file_tid FROM `mst_file_type` where type_name='")).append(type).append("'").toString();
        rs = db.selectQuery(sql);
        if(rs.next())
            strHTML = rs.getString(1);
        db.closeConnection();
        return strHTML;
    }

    public void getBrowseFiles()
        throws Exception
    {
        String permit = getPermissionLevel();
        int permited = Integer.parseInt(permit);
        String teamid = getTeamID();
        String orgid = getOrgID();
        String empid = getEmpID();
        sql = (new StringBuilder("SELECT f.f_id, f.file_name, f.date_upload,ft.type_name FROM `file_details` as f,`mst_file_type` as ft where org_id=")).append(orgid).toString();
        String sql2 = (new StringBuilder(" and emp_id=")).append(empid).toString();
        if(permited == 2 || permited == 4)
            sql2 = (new StringBuilder(" and team_id=")).append(teamid).toString();
        if(permited == 3 || permited == 5)
            sql2 = "";
        if(permited == 4 || permited == 5)
            delpermit = true;
        else
            delpermit = false;
        if(permited == 1)
            downpermit = false;
        else
            downpermit = true;
        sql = (new StringBuilder(String.valueOf(sql))).append(sql2).append(" and fileview !='Deleted' and f.file_tid=ft.file_tid").toString();
        for(rs = db.selectQuery(sql); rs.next(); filetype.add(rs.getString(4)))
        {
            fileID.add(rs.getString(1));
            fileName.add(rs.getString(2));
            dateUpload.add(rs.getString(3));
        }

        db.closeConnection();
    }

    public String getFileUrl(String fID)
        throws Exception
    {
        sql = (new StringBuilder("SELECT  location FROM `file_details` where f_id=")).append(fID).toString();
        rs = db.selectQuery(sql);
        if(rs.next())
            strHTML = rs.getString(1);
        db.closeConnection();
        return strHTML;
    }

    public void getFileDetails(String fid)
        throws Exception
    {
        sql = (new StringBuilder("SELECT f.f_id, f.file_name, f.date_upload,ft.type_name,f.emp_id,e.emp_name,f.location FROM `file_details` as f,`mst_file_type` as ft, `emp_details` as e where f.f_id=")).append(fid).append(" and f.file_tid=ft.file_tid and ").append("f.emp_id=e.emp_id").toString();
        System.out.println(sql);
        rs = db.selectQuery(sql);
        if(rs.next())
        {
            System.err.println(0x1d9e0);
            fileID1 = rs.getString(1);
            fileName1 = rs.getString(2);
            dateUpload1 = rs.getString(3);
            filetype1 = rs.getString(4);
            empID1 = rs.getString(5);
            empName1 = rs.getString(6);
            location1 = rs.getString(7);
        }
        db.closeConnection();
    }

    public void doGet(HttpServletRequest request, HttpServletResponse response)
    {
        doPost(request, response);
    }

    public String org_id;
    public int i;
    public String emp_id;
    public String id;
    public ArrayList e_id;
    public ArrayList organ_id;
    public ArrayList organ_name;
    public ArrayList stat_orgid;
    public ArrayList stat_orgnam;
    public ArrayList stat_orgstat;
    public ArrayList stat_empid;
    public ArrayList emp_teamid;
    public ArrayList emp_name;
    public ArrayList emp_des;
    public String strHTML;
    public String orgid;
    ResultSet rs_slt;
    String sql;
    HttpSession session;
    ResultSet rs;
    CloudDB db;
    String login_id;
    public ArrayList fileID;
    public ArrayList fileName;
    public ArrayList dateUpload;
    public ArrayList filetype;
    public ArrayList del_fileid;
    public ArrayList del_filename;
    public boolean delpermit;
    public boolean downpermit;
    public String fileID1;
    public String fileName1;
    public String dateUpload1;
    public String filetype1;
    public String empID1;
    public String empName1;
    public String location1;
}
