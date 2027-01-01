this.named_sellswords_armor <- this.inherit("scripts/items/armor/named/named_armor", {
	m = {},
	function create()
	{
		this.named_armor.create();
		this.m.ID = "armor.body.named_sellswords_armor";
		this.m.Description = "这件多层护甲曾属于一位著名的雇佣兵。这身甲坚韧而灵活，做工堪称一绝。它甚至还带着额外的口袋！";
		this.m.NameList = [
			"佣兵外套",
			"佣兵皮甲",
			"复层装甲",
			"板甲衣"
		];
		local variants = [
			101,
			101,
			127
		];
		this.m.Variant = variants[this.Math.rand(0, variants.len() - 1)];
		this.updateVariant();
		this.m.ImpactSound = this.Const.Sound.ArmorChainmailImpact;
		this.m.InventorySound = this.Const.Sound.ArmorChainmailImpact;
		this.m.Value = 10000;
		this.m.Condition = 260;
		this.m.ConditionMax = 260;
		this.m.StaminaModifier = -32;
		this.randomizeValues();
	}

});
