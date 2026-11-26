#include "mib.h"
#include "dboids.h"

#include "framework/parmenu.h"
#include "framework/snmpmap.h"

/** Table of SNMP OIDS for all devices */
NamedOid snmpOids[] =
{
//   { OID_SOFTWARE_REV,     "software rev" },
//   { OID_PRODUCT_NAME,     "product name" },
//   { OID_SUPPLIER,         "supplier name" },
//   { OID_HEADROOM,         "CPU headroom" },
//   { OID_STACK_MARGIN,     "stack margin" },
//   { OID_VOLTAGE,          "voltage" },
//   { OID_CURRENT,          "current" },

   //{ OID_SDI_STATUS,     "1.2.1.2" }, //Ali-Add
   { OID_DTS_MM_IN_SOURCE,     "1.2.1.7" }, //Ali-Add

/*Ali-Rem Start
   { OID_BOARD_REV,        "1.2.1.1" },
   { OID_SIGNALSTATUS,     "1.2.1.2" },
   { OID_REAR_MODULE,      "1.2.1.3" },
   { OID_EEBANK,           "1.2.1.4" },
   { OID_CARDNAME,         "1.2.1.5" },
   { OID_RESET_ALL,        "1.2.1.6" },
   { OID_EDIT_PERMISSION,  "1.2.1.19" },
   { OID_FLOAT_HSLIDER,    "1.2.1.20" },
   
   // Group 3 - table 2
   // audio channel parameters
   { OID_ARRAY_DELAY,      "1.3.2.1.2"},
   //{ OID_ARRAY_GAIN,       "1.3.2.1.3"},
   // Group 3 - table 3
   //{ OID_ARRAY_GAIN,       "1.3.3.1.1"},
   // Group 5 - table 2
   { OID_ARRAY_SOURCE,       "1.5.2.1.2"},
   { OID_ARRAY_CHAN_STR_HOR, "1.5.2.1.3"},
   { OID_INT_ADDRESS_ARRAY,  "1.5.2.1.4"}, //Ali-Rem End */
};

/** Table of SNMP traps for all devices */
NamedOid snmpTraps[] =
{
   { OID_DTS_MM_IN_SOURCE,     "0.1" }, 
   //{ OID_SDI_STATUS,     "0.2" }, 
};

#define OIDCOUNT(table) (sizeof(table) / sizeof(NamedOid))

/**
 *  initialize the SNMP tables on startup
 */
void initMib(void)
{
   initSnmpMap(snmpOids,  OIDCOUNT(snmpOids),
               snmpTraps, OIDCOUNT(snmpTraps));
}

