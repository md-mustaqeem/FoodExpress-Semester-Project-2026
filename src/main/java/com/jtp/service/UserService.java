package com.jtp.service;

import com.jtp.entity.User;

public interface UserService  {

	public boolean register(User user);
	
    User login(String email, String password);
      
}
