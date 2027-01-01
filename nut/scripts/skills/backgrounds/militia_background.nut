this.militia_background <- this.inherit("scripts/skills/backgrounds/character_background", {
	m = {},
	function create()
	{
		this.character_background.create();
		this.m.ID = "background.militia";
		this.m.Name = "民兵";
		this.m.Icon = "ui/backgrounds/background_35.png";
		this.m.BackgroundDescription = "任何参加过民兵组织的人都至少接受过一些基本的战斗训练。";
		this.m.GoodEnding = "像%name%这样的前民兵最终离开了%companyname%。他游历各地，拜访村庄并帮助他们建立可靠的民兵组织以保卫自己。在这个越来越危险的世界中取得了成功后，%name%最终成为一个知名人物，被称作某种“修补师”专门去确保那些村子们的安全。你最后听到的消息是，他已经购买了一块土地，并远离了世界的纷乱，组建了家庭。";
		this.m.BadEnding = "%name%离开了崩溃中的战团并回到了他的村庄。回到民兵队伍后，不久就开始遭受{绿皮 | 掠袭者}的攻击，他被召唤出战。据说他挺身而出，在击杀无数敌人后鼓舞了防线，直到伤重不支。当你访问那个村庄时，你发现孩子们在一个以民兵形象为样本的雕像下打闹。";
		this.m.HiringCost = 100;
		this.m.DailyCost = 10;
		this.m.Excluded = [
			"trait.hate_undead",
			"trait.clubfooted",
			"trait.fat",
			"trait.insecure",
			"trait.dastard",
			"trait.craven",
			"trait.asthmatic"
		];
		this.m.Faces = this.Const.Faces.AllMale;
		this.m.Hairs = this.Const.Hair.CommonMale;
		this.m.HairColors = this.Const.HairColors.Young;
		this.m.Beards = this.Const.Beards.All;
		this.m.Bodies = this.Const.Bodies.Skinny;
		this.m.Level = this.Math.rand(1, 2);
		this.m.IsCombatBackground = true;
		this.m.IsLowborn = true;
	}

	function onBuildDescription()
	{
		return "{像%name%这样的民兵只有在需要时才会被征召。 | 身无分文，没有工作，%name%加入了当地的民兵组织。 | %name%偷苹果被抓住了，作为惩罚，他被迫加入民兵组织。 | 虽然%name%是农民，但他一直愿意加入民兵组织，保护自己的家园。 | 战争是一头饥饿的野兽 —— 像%name%这样应征入伍的民兵就是它的食粮。}{虽说他接受了正规训练，这些“二流士兵”却很少能吃饱饭。 | 尽管他打起仗来和职业军人一样拼命，却发现怎么也换不来半点尊重。 | 作为最底层的士兵，他很快意识到这意味着他的生命是可以牺牲的。 | 他手里的武器锈迹斑斑，盔甲则是压根就没有。不幸的是，敌人的装备并不那么差劲。}{身着劣质的装备四处游荡了一年之后，他决定换个更合心意的行当，去做佣兵。 | 有一次，领主派整支民兵队去送死，%name%明白自己要想活下去，就得另谋出路。他靠那点本事干起了佣兵的营生。 | 在一支连身边的战友都靠不住的队伍里待了好些年，%name%决定另谋出路。他并不是你见过的最好的士兵，但他很真诚。 | 当他所在的民兵队解散后，他回到家乡，发现整个城镇已经被烧成了废墟。在军旅这行他已经算是一只脚迈进了门，加入四处游荡的众多战团中的一支，也就顺理成章了。 | %name%朴素的军事装束掩盖了他经历过相当多训练和战斗的事实。}";
	}

	function onChangeAttributes()
	{
		local c = {
			Hitpoints = [
				0,
				0
			],
			Bravery = [
				3,
				5
			],
			Stamina = [
				3,
				5
			],
			MeleeSkill = [
				5,
				5
			],
			RangedSkill = [
				6,
				5
			],
			MeleeDefense = [
				2,
				2
			],
			RangedDefense = [
				2,
				2
			],
			Initiative = [
				0,
				0
			]
		};
		return c;
	}

	function onAdded()
	{
		this.character_background.onAdded();

		if (this.Math.rand(0, 4) == 4)
		{
			local actor = this.getContainer().getActor();
			actor.setTitle(this.Const.Strings.MilitiaTitles[this.Math.rand(0, this.Const.Strings.MilitiaTitles.len() - 1)]);
		}
	}

	function onAddEquipment()
	{
		local items = this.getContainer().getActor().getItems();
		local r;
		local weapons = [
			"weapons/hooked_blade",
			"weapons/bludgeon",
			"weapons/hand_axe",
			"weapons/militia_spear",
			"weapons/shortsword"
		];

		if (this.Const.DLC.Wildmen)
		{
			weapons.extend([
				"weapons/warfork"
			]);
		}

		items.equip(this.new("scripts/items/" + weapons[this.Math.rand(0, weapons.len() - 1)]));

		if (items.getItemAtSlot(this.Const.ItemSlot.Offhand) == null && this.Math.rand(1, 100) <= 50)
		{
			items.equip(this.new("scripts/items/shields/buckler_shield"));
		}

		r = this.Math.rand(0, 4);

		if (r == 0)
		{
			items.equip(this.new("scripts/items/armor/leather_tunic"));
		}
		else if (r == 1)
		{
			items.equip(this.new("scripts/items/armor/leather_lamellar"));
		}
		else if (r == 2)
		{
			items.equip(this.new("scripts/items/armor/padded_surcoat"));
		}
		else if (r == 3)
		{
			items.equip(this.new("scripts/items/armor/gambeson"));
		}
		else if (r == 4)
		{
			items.equip(this.new("scripts/items/armor/linen_tunic"));
		}

		r = this.Math.rand(0, 6);

		if (r == 0)
		{
			items.equip(this.new("scripts/items/helmets/aketon_cap"));
		}
		else if (r == 1)
		{
			items.equip(this.new("scripts/items/helmets/full_aketon_cap"));
		}
		else if (r == 2)
		{
			items.equip(this.new("scripts/items/helmets/open_leather_cap"));
		}
		else if (r == 3)
		{
			items.equip(this.new("scripts/items/helmets/full_leather_cap"));
		}
		else if (r == 4)
		{
			items.equip(this.new("scripts/items/helmets/straw_hat"));
		}
	}

});
