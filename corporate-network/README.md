# Corporate Company Network

A segmented network for HR, Finance, Sales and IT that connects two sites, built in Cisco Packet Tracer. University project, evaluated Excellent.

![Network topology](images/topology.png)

- Four department VLANs with router-on-a-stick, and static routing between two routers.
- DHCP and DNS services.
- WPA2 Wi-Fi, access control lists and port security.

Open `corporate-network.pkt` in Cisco Packet Tracer 9.0 or later to explore the network.

## Tests

Devices in different departments can reach each other:

![Successful pings](images/connectivity-test.png)

Restricted access to HR is blocked, while the company website stays reachable:

![Blocked HR access](images/access-test.png)
