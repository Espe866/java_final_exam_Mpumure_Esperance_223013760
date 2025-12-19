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


public class CustomersPanel extends JPanel implements ActionListener{

	
	//components 

	
	JTextField user_idTxt = new JTextField();
	JTextField nameTxt = new JTextField();
	JTextField phoneTxt = new JTextField();
	JTextField emailTxt = new JTextField();
	JTextField addressTxt= new JTextField();

	
	JButton addBtn = new JButton ("Add"),
			updateBtn = new JButton ("Update"),
			deleteBtn = new JButton ("Delete"),
			loadBtn = new JButton ("Load");
	
	JTable table;
	DefaultTableModel model;
	
	//constructor
	
	public CustomersPanel(){
		
		setLayout(null);
		String [] labels = {"ID","UserName","Phone","Email","addressTxt"};
		String [] cols = {"UserId","userName","phone","email","address"};
		
		model = new DefaultTableModel(labels,0);
		table = new JTable(model);
		
		JScrollPane sp = new JScrollPane(table);
		sp.setBounds(20, 200, 800, 300);
		int y = 20;

		addField("ID",user_idTxt,y);
		y+=30;
		addField("UserName",nameTxt,y);
		y+=30;
		addField("Phone",phoneTxt,y);
		y+=30;
		addField("Email",emailTxt,y);
		y+=30;
		addField("address",addressTxt,y);
		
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
				 sql= "INSERT INTO cusomers (name, email,  phone, address) VALUES(?,?,?,?)";
				PreparedStatement ps = con.prepareStatement(sql);

				ps.setString(1, nameTxt.getText());

				ps.setString(3, phoneTxt.getText());

				ps.setString(2, emailTxt.getText());

				ps.setString(4, addressTxt.getText());
				ps.executeUpdate();
				
			}
			else if(e.getSource()==updateBtn){
				sql = "UPDATE cusomers SET name =?, phone = ?,email = ?,address = ? WHERE user_id = ?"; 
				
				PreparedStatement ps = con.prepareStatement(sql);

				ps.setString(1, nameTxt.getText());

				ps.setString(2, phoneTxt.getText());

				ps.setString(3, emailTxt.getText());

				ps.setString(4, addressTxt.getText());
				

				ps.setInt(5, Integer.parseInt(user_idTxt.getText()));
				
				ps.executeUpdate();
			
			}else if(e.getSource()==deleteBtn){
				sql = "DELETE FROM cusomers WHERE user_id = ?"; 
				
				PreparedStatement ps = con.prepareStatement(sql);
				ps.setInt(1, Integer.parseInt(user_idTxt.getText()));			
				ps.executeUpdate();
			}else if(e.getSource()==loadBtn){
				
				model.setRowCount(0);
				sql = "SELECT *  FROM cusomers "; PreparedStatement ps = con.prepareStatement(sql);
				ResultSet rs = con.createStatement().executeQuery(sql);	
				while(rs.next()){
					model.addRow(new Object[]{
							rs.getInt("user_id"),
							rs.getString("name"),
							rs.getString("phone"),
							rs.getString("email"),
							rs.getString("address"),
							
					});
					
				}
			}
			
			
			
		} catch (Exception ex) {
			// TODO Auto-generated catch block
			ex.printStackTrace();
		}
		
	}

}
