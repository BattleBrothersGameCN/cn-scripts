this.warbrand <- this.inherit("scripts/items/weapons/weapon", {
	m = {},
	function create()
	{
		this.weapon.create();
		this.m.ID = "weapon.warbrand";
		this.m.Name = "大战剑";
		this.m.Description = "一把式样别致的双手剑。剑身长而薄，单面开刃，没有十字护手。既可用于快速挥斩，也可用于横扫打击。";
		this.m.Categories = "剑，双手持";
		this.m.IconLarge = "weapons/melee/warbrand_01.png";
		this.m.Icon = "weapons/melee/warbrand_01_70x70.png";
		this.m.SlotType = this.Const.ItemSlot.Mainhand;
		this.m.BlockedSlotType = this.Const.ItemSlot.Offhand;
		this.m.ItemType = this.Const.Items.ItemType.Weapon | this.Const.Items.ItemType.MeleeWeapon | this.Const.Items.ItemType.TwoHanded;
		this.m.IsAgainstShields = false;
		this.m.IsAoE = true;
		this.m.AddGenericSkill = true;
		this.m.ShowQuiver = false;
		this.m.ShowArmamentIcon = true;
		this.m.ArmamentIcon = "icon_scythe_01";
		this.m.Value = 1600;
		this.m.ShieldDamage = 0;
		this.m.Condition = 64.0;
		this.m.ConditionMax = 64.0;
		this.m.StaminaModifier = -10;
		this.m.RegularDamage = 50;
		this.m.RegularDamageMax = 75;
		this.m.ArmorDamageMult = 0.75;
		this.m.DirectDamageMult = 0.2;
		this.m.ChanceToHitHead = 5;
	}

	function onEquip()
	{
		this.weapon.onEquip();
		local slash = this.new("scripts/skills/actives/slash");
		slash.m.FatigueCost = 13;
		this.addSkill(slash);
		local split = this.new("scripts/skills/actives/split");
		split.m.ActionPointCost = 5;
		this.addSkill(split);
		local swing = this.new("scripts/skills/actives/swing");
		swing.m.ActionPointCost = 5;
		this.addSkill(swing);
	}

});
