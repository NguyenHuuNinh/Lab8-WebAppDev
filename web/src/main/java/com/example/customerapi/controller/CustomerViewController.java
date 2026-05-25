package com.example.customerapi.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;

import com.example.customerapi.service.CustomerService;

@Controller
public class CustomerViewController {

    @Autowired
    private CustomerService customerService;

    @GetMapping("/customers")
    public String customers(Model model) {

        model.addAttribute(
                "customers",
                customerService
                        .getAllCustomers(0, 10, "id", "asc")
                        .getContent()
        );

        return "customers";
    }
}