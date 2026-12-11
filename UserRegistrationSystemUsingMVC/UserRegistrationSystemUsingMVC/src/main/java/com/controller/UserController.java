package com.controller;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.ResponseBody;

import com.model.User;
import com.service.UserService;

@Controller
public class UserController {

    @Autowired
    UserService service;

    @RequestMapping(path = "/registerData", method = RequestMethod.POST)
    public String getRegisterData(@ModelAttribute User user, Model model) {

        service.registerData(user);

        model.addAttribute("msg",
                user.getName() + " Register Successfully");

        return "registerSuccess";
    }

    @RequestMapping(path = "/userList", method = RequestMethod.GET)
    @ResponseBody
    public List<String> getUsersName() {

        return service.getAllUser();
    }

    @RequestMapping(path = "/userDetails", method = RequestMethod.GET)
    @ResponseBody
    public User getUser(@RequestParam String username) {

        return service.getUser(username);
    }
}