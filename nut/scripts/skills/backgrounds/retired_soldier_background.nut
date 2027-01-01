this.retired_soldier_background <- this.inherit("scripts/skills/backgrounds/character_background", {
	m = {},
	function create()
	{
		this.character_background.create();
		this.m.ID = "background.retired_soldier";
		this.m.Name = "退役士兵";
		this.m.Icon = "ui/backgrounds/background_24.png";
		this.m.BackgroundDescription = "退役士兵往往战斗经验丰富，决心不易动摇。不过，年岁渐长可能已经削弱了他们的体能。";
		this.m.GoodEnding = "%name%再次退役了，这次是离开佣兵生涯而非士兵生涯。他从%companyname%离开，在树林里搭建了一间小屋，享受着和平与宁静，尽可能远离所有的战斗。";
		this.m.BadEnding = "厌倦了打打杀杀，%name%离开了急剧衰落的%companyname%，并在树林里给自己建了一间小屋。不幸的是，流浪汉们袭击了他。听说人们发现他时，他正倒在地板上，血流不止。周围躺着六具尸体，唯一还站着的是个吓破了胆的男孩，正颤抖着朝垂死的老人挥剑。";
		this.m.HiringCost = 140;
		this.m.DailyCost = 15;
		this.m.Excluded = [
			"trait.weasel",
			"trait.swift",
			"trait.clubfooted",
			"trait.irrational",
			"trait.gluttonous",
			"trait.disloyal",
			"trait.clumsy",
			"trait.tiny",
			"trait.insecure",
			"trait.fainthearted",
			"trait.craven",
			"trait.bleeder",
			"trait.dastard",
			"trait.hesitant",
			"trait.fragile",
			"trait.iron_lungs",
			"trait.tough",
			"trait.strong",
			"trait.bloodthirsty"
		];
		this.m.Titles = [
			"老卫兵",
			"老家伙",
			"军士",
			"老兵",
			"士兵"
		];
		this.m.Faces = this.Const.Faces.AllMale;
		this.m.Hairs = this.Const.Hair.CommonMale;
		this.m.HairColors = this.Const.HairColors.Old;
		this.m.Beards = this.Const.Beards.All;
		this.m.Bodies = this.Const.Bodies.Muscular;
		this.m.Level = this.Math.rand(2, 3);
		this.m.IsCombatBackground = true;
	}

	function getTooltip()
	{
		return [
			{
				id = 1,
				type = "title",
				text = this.getName()
			},
			{
				id = 2,
				type = "description",
				text = this.getDescription()
			}
		];
	}

	function onBuildDescription()
	{
		return "曾是当地领主麾下{一位军士 | 一位皇家卫兵 | 一位忠诚的士兵 | 一位可敬的军人 | 一名前锋 | 一名士兵 | 一名步兵}的%fullname%{在膝盖中了一箭后退役了 | 被一个有抱负的年轻人接替了 | 因在值勤时睡着被开除了 | 服役多年，表现出色，如今已经退役 | 因在战斗中受伤被迫退休 | 厌倦了战争和杀戮，在战争摧毁他的心智之前正式结束了他的服役 | 曾与凶猛的兽人大军交战，一场场恶战最终迫使他退役}。{他把装备连同军旅生涯的回忆一起锁进箱子，打算再也不碰 | 他把剑和盾牌都放在书房里，仅作为自己过去从军经历的纪念品 | 他把武器挂在烟囱上，作为一个无声的提醒，提醒自己曾经是一个什么样的人 | 但是，他的人生新篇章正在等待着他，在那里他不再需要执剑继续他的生活 | 在他服役多年之后，他终于可以得到一些安宁了 | 没了操练时吼声震天的口令，他的生活从未如此安静过}。{多年来，他与心爱的妻子过着幸福的生活，直到她因年老离世。此后，他别无所依。 | 直到得知从前的战友在一次伏击中惨遭杀害， | 直到他听说敌军即将大举入侵，家园危在旦夕， | 他试着做了一段时间的农夫，但每天他都怀念手握好剑身处盾墙的时光。最后， | 但事实证明，军队以外的生活并不适合他，因为他觉得自己无所事事，毫无用处。最后， | 有一段时间，他感到很自在。但随着这片土地被战争吞噬， | 远离战争的时间是短暂的，因为战争很快就来到了他身边。没过多久， | 农场生活让%name%闷得发慌。终于，}他再次拿起了武器。尽管{他的黄金岁月已经过去很久了 | 身体状况不如从前 | 他的体质已比不上年轻人 | 他不再是以前那个鲁莽的年轻战士了 | 离开部队的日子削弱了他的技能}，{他的剑术仍然足以打败任何一个吹牛的年轻人 | 他仍然知道如何在战场上战斗 | 他的经验是首屈一指的 | 他可以依靠一生的战斗经验 | 他渴望和兄弟们站在一起 | 他渴望再次寻求战斗 | 他有多渴望战斗，就有多能打 | 他还是知晓如何保持盾墙}。";
	}

	function onChangeAttributes()
	{
		local c = {
			Hitpoints = [
				-10,
				-15
			],
			Bravery = [
				13,
				10
			],
			Stamina = [
				-10,
				-10
			],
			MeleeSkill = [
				13,
				10
			],
			RangedSkill = [
				5,
				0
			],
			MeleeDefense = [
				5,
				8
			],
			RangedDefense = [
				5,
				8
			],
			Initiative = [
				-5,
				-10
			]
		};
		return c;
	}

	function onAddEquipment()
	{
		local items = this.getContainer().getActor().getItems();
		local r;
		r = this.Math.rand(0, 3);

		if (r == 0)
		{
			items.equip(this.new("scripts/items/weapons/shortsword"));
		}
		else if (r == 1)
		{
			items.equip(this.new("scripts/items/weapons/hand_axe"));
		}
		else if (r == 2)
		{
			items.equip(this.new("scripts/items/weapons/boar_spear"));
		}
		else if (r == 3)
		{
			items.equip(this.new("scripts/items/weapons/falchion"));
		}

		r = this.Math.rand(0, 0);

		if (r == 0)
		{
			items.equip(this.new("scripts/items/shields/wooden_shield"));
		}

		r = this.Math.rand(0, 3);

		if (r == 0)
		{
			items.equip(this.new("scripts/items/armor/basic_mail_shirt"));
		}
		else if (r == 1)
		{
			items.equip(this.new("scripts/items/armor/padded_leather"));
		}
		else if (r == 2)
		{
			items.equip(this.new("scripts/items/armor/patched_mail_shirt"));
		}
		else if (r == 3)
		{
			items.equip(this.new("scripts/items/armor/worn_mail_shirt"));
		}

		r = this.Math.rand(0, 8);

		if (r == 0)
		{
			items.equip(this.new("scripts/items/helmets/nasal_helmet"));
		}
		else if (r == 1)
		{
			items.equip(this.new("scripts/items/helmets/padded_nasal_helmet"));
		}
		else if (r == 2)
		{
			items.equip(this.new("scripts/items/helmets/mail_coif"));
		}
		else if (r == 3)
		{
			items.equip(this.new("scripts/items/helmets/rusty_mail_coif"));
		}
		else if (r == 4)
		{
			items.equip(this.new("scripts/items/helmets/aketon_cap"));
		}
		else if (r == 5)
		{
			items.equip(this.new("scripts/items/helmets/full_aketon_cap"));
		}
	}

});
