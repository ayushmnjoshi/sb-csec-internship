*Q1 - Create 2 VMs (NAT + Host-Only) & Test Connectivity*

1. IP of both VMs :
    IP address of VM-1 (NAT) = 
        ![alt text](<Screenshot 2026-12-16 143820.png>)
    IP address of VM-2 (Host-Only)= 
        ![alt text](image.png)
2. Checking Ping between both VMs
    Ping VM-2 from VM-1 = 
        ![alt text](image-1.png)
    Ping VM-1 from VM-2 = 
        ![alt text](image-2.png)
3. Explain whether NAT ↔ Host-Only communication works. Why/why not?

    Our VMs are configured differently, One is in NAT and second one is in Host-Only and they both have different subnet configured. However the NAT VM can communicate with the Host-Only VM as through NAT the VM can connect to any machine that the base machine can connect to. 

*Q2 - Create 2 VMs in NAT Mode & Test Connectivity*

1. Check both IP addresses
    VM-1 → NAT = 
        ![alt text](image-14.png)
    VM-2 → NAT =
        ![alt text](image-15.png)
2. Ping results
    Ping VM-2 from VM-1 = 
        ![alt text](image-16.png)
    Ping VM-1 from VM-2 = 
        ![alt text](image-17.png)
3. Do NAT VMs communicate inside the virtual network?
    Yes, NAT VMs can easily communicate with each othe in the virtual network as they have access to the same private network as the base machine so communication happens smoothly as seen in the screenshots.

*Q3 - Create 2 VMs in Host-Only Mode*

1. Check IPs
    VM-1 → Host-Only = 
        ![alt text](image-18.png)
    VM-2 → Host-Only = 
        ![alt text](image-19.png)
2. Ping results
    Ping VM-1 → VM-2 =
        ![alt text](image-21.png)
    Ping VM-1 → Base Machine =
        ![alt text](image-23.png)
    Ping VM-2 → VM-1 =
        ![alt text](image-20.png)
    Ping VM-2 → Base Machine
        ![alt text](image-22.png)
3. Host-Only VMs are configure on subnet mask only which is a different network than our base machine's which is 1.

*Q4 - Internet Connectivity Test (Different Modes)*

1. NAT Mode = 
    ![alt text](image-3.png)
2. Host-Only Mode = 
    ![alt text](image-4.png)
3. Internet can be connected in the NAT mode but not in Host-Only Mode because NAT allows usage of internet in a private network like our home or office wifi but not possible in the Host-Only as it is made to communicate with the host itself and other VMs present on it.

*Q5 - Install Basic Utility Packages*

1. Update package lists 
    ![alt text](image-5.png)
2. Install the following packages:
    curl = 
        ![alt text](image-7.png)
    tree = 
        ![alt text](image-6.png)
3. Verify installation
    ![alt text](image-8.png)

*Q6 - Install a Package*

1. Install package htop
    ![alt text](image-9.png)
2. Launch it
    ![alt text](image-10.png)

*Q7 - Install Net-tools & Compare with ip Command*

1. Installation
    ![alt text](image-11.png)
2. ifconfig
    ![alt text](image-12.png)
3. ipa
    ![alt text](image-13.png)
4. Difference 
    ifconfig : -provide packet error information
               -through Net-tools package
               -shows inet, subnet mask and broadcast

    ip a : -does'nt provide any packet error info
           -default package
           -shows only inet and brd (broaadcast)