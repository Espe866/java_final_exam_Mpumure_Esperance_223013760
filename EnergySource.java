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


public class EnergySource extends JPanel implements ActionListener{

	
	//components 

	//source_id, name, type, capacity_kw, location, 
	JTextField source_idTxt = new JTextField();
	JTextField nameTxt = new JTextField();
	JTextField typeTxt = new JTextField();
	JTextField capacity_kwTxt = new JTextField();
	JTextField locationTxt= new JTextField();
	JTextField statusTxt= new JTextField();

	JButton addBtn = new JButton ("Add"),
			updateBtn = new JButton ("Update"),
			deleteBtn = new JButton ("Delete"),
			loadBtn = new JButton ("Load");
	
	JTable table;
	DefaultTableModel model;
	
	//constructor
	
	public EnergySource(){
		
		setLayout(null);
		String [] labels = {"source_id","name","type","capacity_kw","location","status"};
		String [] cols = {"source_id","name","type","capacity_kw","location","status"};
		
		model = new DefaultTableModel(labels,0);
		table = new JTable(model);
		
		JScrollPane sp = new JScrollPane(table);
		sp.setBounds(20, 200, 800, 300);
		int y = 20;
	
		addField("Source Id",source_idTxt,y);
		y+=30;
		addField("User Name",nameTxt,y);
		y+=30;
		addField("Type",typeTxt,y);
		y+=30;
		addField("Capacity kw",capacity_kwTxt,y);
		y+=30;
		addField("location",locationTxt,y);
		y+=30;
		addField("status",statusTxt,y);
		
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
				
				sql= "INSERT INTO EnergySource (name,type,capacity_kw,location,status) VALUES(?,?,?,?,?)";
				PreparedStatement ps = con.prepareStatement(sql);

				ps.setString(1, nameTxt.getText());
				
				
				ps.setString(2, typeTxt.getText());

				ps.setString(3, capacity_kwTxt.getText());

				ps.setString(4, locationTxt.getText());
				
				ps.setString(5, statusTxt.getText());
				ps.executeUpdate();
				
			}
			else if(e.getSource()==updateBtn){
		
				sql = "UPDATE EnergySource SET name =?, type = ?,capacity_kw = ?,location = ?,status = ? WHERE source_id = ?"; 
				
				PreparedStatement ps = con.prepareStatement(sql);
				ps.setString(1, nameTxt.getText());
				
				
				ps.setString(2, typeTxt.getText());

				ps.setString(3, capacity_kwTxt.getText());

				ps.setString(4, locationTxt.getText());
				
				ps.setString(5, statusTxt.getText());
				

				ps.setInt(6, Integer.parseInt(source_idTxt.getText()));
				
				ps.executeUpdate();
			
			}else if(e.getSource()==deleteBtn){
				sql = "DELETE FROM EnergySource WHERE source_id = ?"; 
				
				PreparedStatement ps = con.prepareStatement(sql);
				ps.setInt(1, Integer.parseInt(source_idTxt.getText()));			
				ps.executeUpdate();
			}else if(e.getSource()==loadBtn){
				
				model.setRowCount(0);
				sql = "SELECT *  FROM EnergySource "; PreparedStatement ps = con.prepareStatement(sql);
				ResultSet rs = con.createStatement().executeQuery(sql);	
				while(rs.next()){
					
					model.addRow(new Object[]{
							rs.getInt("source_id"),
							rs.getString("name"),
							rs.getString("type"),
							rs.getString("capacity_kw"),
							rs.getString("location"),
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
