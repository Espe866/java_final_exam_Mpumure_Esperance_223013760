
package com.form;

import java.awt.BorderLayout;

import javax.swing.*;

public class EPS extends JFrame{
	JTabbedPane tabs = new JTabbedPane();
	
	public EPS(String role, int userid){
		setTitle("Energy platform system");
		setSize(900,600);
		setLayout(new BorderLayout());
		
		if(role.equalsIgnoreCase("admin")){
			tabs.add("User",new userPanel());
			tabs.add("Customers",new CustomersPanel());
			tabs.add("Energy Source",new EnergySource());
			tabs.add("Meter",new meterPanel());
			tabs.add("Energy Record",new EnergyRecordPanel());
			
					
		}else if(role.equalsIgnoreCase("employee")){
			tabs.add("Customers",new CustomersPanel());
			tabs.add("Energy Source",new EnergySource());
			tabs.add("Meter",new meterPanel());
			tabs.add("Energy Record",new EnergyRecordPanel());
			
		}else if(role.equalsIgnoreCase("student")){
			//tabs.add("Students",new StudentPanel());
		}
		add(tabs,BorderLayout.CENTER);
		setVisible(true);
		setDefaultCloseOperation(EXIT_ON_CLOSE);
	}
}
