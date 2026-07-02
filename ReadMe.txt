This entire project is dedicated to the simulation of a lander based on different assumptions and constraints.

Author: Tawsif Zarif
Date: 24/02/2026

Version 1:
This assumes constant thrust and mass. This thrust can be varied by the function ThrustControl

Version 2:
This assumes the differential equation of the form df/dt = -B * |Th| to be true. This means that the fuel mass can vary and
so slightly different results are obtained.

Version 3:
This now brings drag into the mix, with an equation of the form -kv|v| which drastically changes results. Throughout all the versions,
it is assumed that the thrust is constant until the fuel mass runs out when it then becomes 0. 