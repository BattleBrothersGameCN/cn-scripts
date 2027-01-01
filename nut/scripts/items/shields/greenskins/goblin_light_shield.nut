this.goblin_light_shield <- this.inherit("scripts/items/shields/shield", {
	m = {},
	function create()
	{
		this.shield.create();
		this.m.ID = "shield.goblin_light_shield";
		this.m.Name = "木制散兵盾";
		this.m.Description = "一面地精制作的木盾。盾身轻巧，可惜尺寸太小，人类用起来防护有限。";
		this.m.AddGenericSkill = true;
		this.m.ShowOnCharacter = true;
		this.m.Variant = this.Math.rand(1, 2);
		this.updateVariant();
		this.m.Value = 45;
		this.m.MeleeDefense = 10;
		this.m.RangedDefense = 10;
		this.m.StaminaModifier = -4;
		this.m.Condition = 12;
		this.m.ConditionMax = 12;
	}

	function updateVariant()
	{
		this.m.Sprite = "shield_goblin_01_0" + this.m.Variant;
		this.m.SpriteDamaged = "shield_goblin_01_0" + this.m.Variant + "_damaged";
		this.m.ShieldDecal = "shield_goblin_01_0" + this.m.Variant + "_destroyed";
		this.m.IconLarge = "shields/inventory_goblin_shield_01_0" + this.m.Variant + ".png";
		this.m.Icon = "shields/icon_goblin_shield_01_0" + this.m.Variant + ".png";
	}

	function onEquip()
	{
		this.shield.onEquip();
		this.addSkill(this.new("scripts/skills/actives/shieldwall"));
	}

});
