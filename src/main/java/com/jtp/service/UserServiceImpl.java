package com.jtp.service;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.jtp.entity.User;
import com.jtp.repository.UserRepository;

@Service
public class UserServiceImpl implements UserService {
	
	    @Autowired
	    private UserRepository userRepo;

//	@Override
//	public void register(User user) {
//	     userRepo.save(user);
//		
//	}
	    
		@Override
		public boolean register(User user) {
			// Check if email already exists
	        if(userRepo.findByEmail(user.getEmail()) != null) {
	            return false; // Registration failed, email exists
	        }

	        // Save new user
	        userRepo.save(user);
	        return true; // Registration successful
		}

	   @Override
	   public User login(String email, String password) {
		
		  return userRepo.findByEmailAndPassword(email, password);
		
	   }


}
