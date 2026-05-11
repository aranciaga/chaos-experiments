# Multi-AZ Fault Injection Service Experiment

This project is intended to show the resilience of Multi-AZ architecture.

## Main Goal

We have 3 availability zones with EC2 instances. 

This experiment will terminate all instances in availabity zone A. The goal is to measure the resilience and see if the application is still online even with one availability zone down.