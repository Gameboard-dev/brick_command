const TYPE = require("../shared/types")

const PERMISSIONS: { [TYPE.PermissionName]: Permission } = { 
	PlaceBricks = "BR.Permission.Building.Placer.PlaceBricks" 
}

return table.freeze(PERMISSIONS)
