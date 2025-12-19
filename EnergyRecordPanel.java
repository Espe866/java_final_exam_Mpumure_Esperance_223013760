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


public class EnergyRecordPanel extends JPanel implements ActionListener{

	
	//components 

	 
	
	JTextField record_idTxt = new JTextField();
	JTextField meter_idTxt = new JTextField();
	JTextField timestampTxt = new JTextField();
	JTextField energy_generatedTxt = new JTextField();
	JTextField energy_consumedTxt= new JTextField();

	JButton addBtn = new JButton ("Add"),
			updateBtn = new JButton ("Update"),
			deleteBtn = new JButton ("Delete"),
			loadBtn = new JButton ("Load");
	
	JTable table;
	DefaultTableModel model;
	
	//constructor
	
	public EnergyRecordPanel(){
		
		setLayout(null);
		
		String [] labels = {"record_id","meter_id","timestamp","energy_generated","energy_consumed"};
		String [] cols = {"record_id","meter_id","timestamp","energy_generated","energy_consumed"};
		
		model = new DefaultTableModel(labels,0);
		table = new JTable(model);
		
		JScrollPane sp = new JScrollPane(table);
		sp.setBounds(20, 200, 800, 300);
		int y = 20;
		
		
		addField("Record Id",record_idTxt,y);
		y+=30;
		addField("Meter Id",meter_idTxt,y);
		y+=30;
		addField("Time Stamp",timestampTxt,y);
		y+=30;
		addField("Generated Energy",energy_generatedTxt,y);
		y+=30;
		addField("Consumed Energy",energy_consumedTxt,y);
		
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
					
				sql= "INSERT INTO EnergyRecord (record_id,meter_id, timestamp, energy_generated, energy_consumed) VALUES(?,?,?,?,?)";
				PreparedStatement ps = con.prepareStatement(sql);
				
				ps.setString(1, record_idTxt.getText());
				
				
				ps.setString(2, meter_idTxt.getText());

				ps.setString(3, timestampTxt.getText());

				ps.setString(4, energy_generatedTxt.getText());
				
				ps.setString(5, energy_consumedTxt.getText());
				ps.executeUpdate();
				
			}
			else if(e.getSource()==updateBtn){
				
				sql = "UPDATE EnergyRecord SET meter_id =?, timestamp = ?,energy_generated = ?,energy_consumed = ? WHERE record_id = ?"; 
				
				PreparedStatement ps = con.prepareStatement(sql);
				
				ps.setString(1, meter_idTxt.getText());

				ps.setString(2, timestampTxt.getText());
				
				ps.setString(3, energy_generatedTxt.getText());
				
				ps.setString(4, energy_consumedTxt.getText());
				
				ps.setInt(5, Integer.parseInt(record_idTxt.getText()));

				
				ps.executeUpdate();
			
			}else if(e.getSource()==deleteBtn){
				sql = "DELETE FROM EnergyRecord WHERE record_id = ?"; 
				
				PreparedStatement ps = con.prepareStatement(sql);
				ps.setInt(1, Integer.parseInt(record_idTxt.getText()));			
				ps.executeUpdate();
			}else if(e.getSource()==loadBtn){
				
				model.setRowCount(0);
				sql = "SELECT *  FROM EnergyRecord "; PreparedStatement ps = con.prepareStatement(sql);
				ResultSet rs = con.createStatement().executeQuery(sql);	
				while(rs.next()){
					model.addRow(new Object[]{
							
							rs.getInt("record_id"),
							rs.getString("meter_id"),
							rs.getString("timestamp"),
							rs.getString("energy_generated"),
							rs.getString("energy_consumed"),
							
					});
					
				}
			}
			
			
			
		} catch (Exception ex) {
			// TODO Auto-generated catch block
			ex.printStackTrace();
		}
			
	}

}
