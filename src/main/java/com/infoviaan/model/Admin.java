package com.infoviaan.model;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@AllArgsConstructor
@NoArgsConstructor
public class Admin {

	private int adminId;
	private String username;
	private String password;
	private String email;
	private String fullName;
	
}
