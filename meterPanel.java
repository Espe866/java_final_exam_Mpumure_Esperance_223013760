package com.form;

import java.awt.Component;
import java.awt.event.ActionEvent;
import java.awt.event.ActionListener;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

import javax.swing.*;
import javax.swing.table.DefaultTableModel;

import com.mysql.cj.protocol.Resultset;
import com.util.DB;


public class meterPanel extends JPanel implements ActionListener{

	
	//components 

 
	JTextField meter_idTxt = new JTextField();
	JTextField meter_numberTxt = new JTextField();
	JTextField user_idTxt = new JTextField();
	JTextField source_idTxt = new JTextField();
	JTextField installation_dateTxt= new JTextField();
	JTextField statusTxt= new JTextField();

	JButton addBtn = new JButton ("Add"),
			updateBtn = new JButton ("Update"),
			deleteBtn = new JButton ("Delete"),
			loadBtn = new JButton ("Load");
	
	JTable table;
	DefaultTableModel model;
	
	//constructor
	
	public meterPanel(){
		
		setLayout(null);
		
		String [] labels = {"meter_id","meter_number","user_id","source_id","installation_date","status"};
		String [] cols = {"meter_id","meter_number","user_id","source_id","installation_date","status"};
		
		model = new DefaultTableModel(labels,0);
		table = new JTable(model);
		
		JScrollPane sp = new JScrollPane(table);
		sp.setBounds(20, 200, 800, 300);
		int y = 20;
		
		addField("Meter Id",meter_idTxt,y);
		y+=30;
		addField("Meter Number",meter_numberTxt,y);
		y+=30;
		addField("User Id",user_idTxt,y);
		y+=30;
		addField("Source Id",source_idTxt,y);
		y+=30;
		addField("Installation Date",installation_dateTxt,y);
		y+=30;
		addField("Status",statusTxt,y);
		
		addButtons();
		add(sp);
		
		
	}
	private void addButtons(){
		addBtn.setBounds(300, 20, 100, 30);
		updateBtn.setBounds(300, 60, 100, 30);
		deleteBtn.setBounds(300, 100, 100, 30);
		loadBtn.setBounds(300, 140, 100, 30);

		add(addBtn);
		add(updateBtn);
		add(deleteBtn);
		add(loadBtn);

		addBtn.addActionListener(this);	
		updateBtn.addActionListener(this);	
		deleteBtn.addActionListener(this);	
		loadBtn.addActionListener(this);		
		
		
	}

	


	private void addField(String lbl, JTextField txt, int y) {
		JLabel l = new JLabel (lbl);
		l.setBounds(20, y, 80, 25);
		txt.setBounds(100, y, 150, 25);
		add(l);
		add(txt);
		
	}


	@Override
	public void actionPerformed(ActionEvent e) {
		try(Connection con = DB.getConnection()){
			String sql = null;
			if(e.getSource()==addBtn){
				
				sql= "INSERT INTO Meter (meter_number, user_id, source_id, installation_date, status) VALUES(?,?,?,?,?)";
				PreparedStatement ps = con.prepareStatement(sql);
			
				ps.setString(1, meter_numberTxt.getText());
				
				
				ps.setString(2, user_idTxt.getText());

				ps.setString(3, source_idTxt.getText());

				ps.setString(4, installation_dateTxt.getText());
				
				ps.setString(5, statusTxt.getText());
				ps.executeUpdate();
				
			}
			else if(e.getSource()==updateBtn){
				
				sql = "UPDATE Meter SET meter_number =?, user_id = ?,source_id = ?,installation_date = ?,status = ? WHERE meter_id = ?"; 
				
				PreparedStatement ps = con.prepareStatement(sql);
				
				ps.setString(1, meter_numberTxt.getText());

				ps.setString(2, user_idTxt.getText());
				
				ps.setString(3, source_idTxt.getText());
				
				ps.setString(4, installation_dateTxt.getText());

				ps.setString(5, statusTxt.getText());
				
				ps.setInt(6, Integer.parseInt(meter_idTxt.getText()));
				
				ps.executeUpdate();
			
			}else if(e.getSource()==deleteBtn){
				sql = "DELETE FROM Meter WHERE meter_id = ?"; 
				
				PreparedStatement ps = con.prepareStatement(sql);
				ps.setInt(1, Integer.parseInt(source_idTxt.getText()));			
				ps.executeUpdate();
			}else if(e.getSource()==loadBtn){
				
				model.setRowCount(0);
				sql = "SELECT *  FROM Meter "; PreparedStatement ps = con.prepareStatement(sql);
				ResultSet rs = con.createStatement().executeQuery(sql);	
				while(rs.next()){
					model.addRow(new Object[]{
							rs.getInt("meter_id"),
							rs.getString("meter_number"),
							rs.getString("user_id"),
							rs.getString("source_id"),
							rs.getString("installation_date"),
							rs.getString("status"),
							
					});
					
				}
			}
			
			
			
		} catch (Exception ex) {
			// TODO Auto-generated catch block
			ex.printStackTrace();
		}
			
	}

}
