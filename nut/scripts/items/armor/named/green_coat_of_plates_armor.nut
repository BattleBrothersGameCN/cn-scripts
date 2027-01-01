this.green_coat_of_plates_armor <- this.inherit("scripts/items/armor/named/named_armor", {
	m = {},
	function create()
	{
		this.named_armor.create();
		this.m.ID = "armor.body.green_coat_of_plates";
		this.m.Description = "一件少见的加强有链甲和额外衬垫的板甲衣。一件真正的艺术品！";
		this.m.NameList = [
			"板甲衣",
			"堡垒",
			"甲壳",
			"坚壳",
			"胸板甲",
			"覆板衣",
			"甲胄",
			"守护"
		];
		local variants = [
			43,
			43,
			43,
			43,
			43,
			122,
			123,
			124,
			125,
			126
		];
		this.m.Variant = variants[this.Math.rand(0, variants.len() - 1)];
		this.updateVariant();
		this.m.ImpactSound = this.Const.Sound.ArmorHalfplateImpact;
		this.m.InventorySound = this.Const.Sound.ArmorHalfplateImpact;
		this.m.Value = 15000;
		this.m.Condition = 320;
		this.m.ConditionMax = 320;
		this.m.StaminaModifier = -42;
		this.randomizeValues();
	}

});
