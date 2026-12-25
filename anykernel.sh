### AnyKernel3 Ramdisk Mod Script
## osm0sis @ xda-developers
## canisMajor-perf customization by joris


### AnyKernel setup
# global properties
properties() { '
kernel.string=canisMajor-perf by joris
do.devicecheck=1
do.modules=0
do.systemless=1
do.cleanup=1
do.cleanuponabort=0
device.name1=merlin
device.name2=merlinx
device.name3=
device.name4=
device.name5=
supported.versions=
supported.patchlevels=
supported.vendorpatchlevels=
'; } # end properties


### AnyKernel install
## boot files attributes
boot_attributes() {
set_perm_recursive 0 0 755 644 $RAMDISK/*;
set_perm_recursive 0 0 750 750 $RAMDISK/init* $RAMDISK/sbin;
} # end attributes

# boot shell variables
BLOCK=boot;
IS_SLOT_DEVICE=0;
RAMDISK_COMPRESSION=auto;
PATCH_VBMETA_FLAG=auto;

# import functions/variables and setup patching - see for reference (DO NOT REMOVE)
. tools/ak3-core.sh;

# canisMajor-perf installer banner
ui_print '##+##############-.#####################';
ui_print '#################-+#####################';
ui_print '################++######################';
ui_print '###############+#+######################';
ui_print '############# .##+######################';
ui_print '###############++-+##   -###############';
ui_print '################+.+##- .++++++++--######';
ui_print '####################++##########-.######';
ui_print '###################++###################';
ui_print '##################++#..#################';
ui_print '#################++##.-+################';
ui_print '################++######################';
ui_print '###############++#######################';
ui_print '##############++########################';
ui_print '##############-#########################';
ui_print '############+-##########################';
ui_print '##########+- .##########################';
ui_print '########++++##++########################';
ui_print '######++++#####+  -++###################';
ui_print '####+  +#######+++++++++++++----- +#####';
ui_print '#####++#######################+++-+#####';
ui_print '++++++++++++++++++++++++++++++++++++++++';
ui_print '++++++++++++++++++++ .++++++++++++++++++';
ui_print '----------------------------------------';
ui_print '   c a n i s M a j o r - p e r f';
ui_print '   by joris';
ui_print '   Anykernel3 by osm0sis @xda-developer';
ui_print ' ';

# boot install
# Kernel Image replacement only: keep the existing ramdisk and dtb untouched.
# split_boot skips ramdisk unpack and flash_boot skips ramdisk repack, so the
# boot image is rebuilt with the new kernel (Image from the zip root) while
# preserving the stock ramdisk, dtb and cmdline.
split_boot;
flash_boot;
## end boot install
