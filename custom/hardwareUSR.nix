{ config,  pkgs, lib, ...} :{
  hardware.enableRedistributableFirmware = true;
  hardware.graphics = {
    enable = true;
    enable32Bit = true;
  };
 boot.kernelPackages = pkgs.linuxPackages_latest;
 boot.kernelParams = ["amdgpu.ppfeaturemask=0xfffd7fff" "pcie_aspm=off"];
 boot.kernelModules = [
 "amdgpu"
];  
 boot.kernel.sysctl = {
	"net.ipv4.ip_foward" = 1;
	"vm.swappiness" = 30;
}; 
#pkgs.linuxPackages_xanmod_latest - BASE

#
}
