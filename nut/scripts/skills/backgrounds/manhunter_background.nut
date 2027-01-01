this.manhunter_background <- this.inherit("scripts/skills/backgrounds/character_background", {
	m = {},
	function create()
	{
		this.character_background.create();
		this.m.ID = "background.manhunter";
		this.m.Name = "猎奴者";
		this.m.Icon = "ui/backgrounds/background_62.png";
		this.m.BackgroundDescription = "猎奴者习惯在南方的恶劣环境中捕猎人口。";
		this.m.GoodEnding = "在你离开%companyname%后，猎奴者%name%还在战团里待了很长一段时间。你对他的近况了解不多，只知道他当佣兵远比追捕负债者赚钱。";
		this.m.BadEnding = "猎奴者%name%不满自己在%companyname%的际遇，擅自离队，回到了南方。很难说他后来怎么样了，但追猎人类本就伴随着无数的风险。你听到的只有些跟他那行当沾边的消息。负债者接连起义，许多猎奴者被人活埋，还有的被拿去喂了沙漠里各式各样的生物。";
		this.m.HiringCost = 120;
		this.m.DailyCost = 10;
		this.m.Excluded = [
			"trait.bleeder",
			"trait.bright",
			"trait.clumsy",
			"trait.fainthearted",
			"trait.iron_lungs",
			"trait.tiny",
			"trait.optimist",
			"trait.dastard",
			"trait.asthmatic",
			"trait.craven",
			"trait.insecure",
			"trait.short_sighted"
		];
		this.m.Titles = [
			"猎奴者",
			"猎人者",
			"猎人",
			"无情者",
			"赏金猎人",
			"凶残者",
			"毒手",
			"无慈悲者",
			"无情者",
			"追踪者",
			"捕手",
			"无心者",
			"猪猡",
			"奴隶贩子"
		];
		this.m.Faces = this.Const.Faces.SouthernMale;
		this.m.Hairs = this.Const.Hair.SouthernMale;
		this.m.HairColors = this.Const.HairColors.Southern;
		this.m.Beards = this.Const.Beards.Southern;
		this.m.BeardChance = 90;
		this.m.Bodies = this.Const.Bodies.SouthernThick;
		this.m.Ethnicity = 1;
		this.m.Names = this.Const.Strings.SouthernNames;
		this.m.LastNames = this.Const.Strings.SouthernNamesLast;
		this.m.IsLowborn = true;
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
		return "{南方有大批奴隶、囚犯、罪犯和负债为仆的人，催生了一门有买家、有卖家的生意。鉴于这种“货物”动不动就逃跑，自然还有猎奴者。 | 南方城邦发展沙漠经济离不开巨量的劳动力储备。许多人生来就为维齐尔不倦地工作，另一些人却是被迫终身为奴。 | 沙漠的自然资源相当稀少，往往靠大量罪犯和负债者来支撑经济。而捕猎这些劳动力的业务也非常繁荣。 | 所谓防患于未然，鉴于南方的维齐尔对叛乱极度恐惧，猎奴者市场应运而生。}{%name%当上猎奴者是为了复仇。他全家都在一场奴隶起义中惨遭杀害。 | %name%曾经是一名普通的商队护卫，后来改行追捕那些屡屡企图伏击他所护送商队的游牧民。而鉴于买卖人口更加赚钱，他就一直干了下去。 | 猎奴者%name%善于追踪罪犯、逃兵和战俘。你时常怀疑他是否能闻到恐惧的汗味。 | %name%原本专猎大型野兽，后来渐渐爱上了追猎最了不得的猎物——人。他是追踪的专家，能嗅出绝望的气息。}{对%name%来说，给战团干活可比等哪个服苦役的罪犯戴腻了镣铐想逃跑来得稳定。 | %name%是个粗野、阴暗的人，说不定和他以前追捕的人一样，随时都会开溜。 | 像%name%这样的猎人都有些能在战团里派上用场的本事，但对一些人来说，他们的过去是种污点。并非所有猎奴者都有好名声。 | 对很多人来说，抓人来干活不是什么好事，把追求自由的人抓回来同样招人反感。像%name%这样的猎奴者当然有些本事，但可能会让一些人感到不快。 | 毫不奇怪，许多人觉得%name%这样的家伙就是些投机取巧的蛀虫。如果他能在战团中取得成就，也许能渐渐改变一些人对他的看法。}";
	}

	function onChangeAttributes()
	{
		local c = {
			Hitpoints = [
				2,
				3
			],
			Bravery = [
				7,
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
				0,
				0
			],
			MeleeDefense = [
				2,
				2
			],
			RangedDefense = [
				-1,
				-1
			],
			Initiative = [
				3,
				5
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
			items.equip(this.new("scripts/items/weapons/battle_whip"));
		}
		else if (r == 1)
		{
			items.equip(this.new("scripts/items/weapons/wooden_stick"));
		}
		else if (r == 2)
		{
			items.equip(this.new("scripts/items/weapons/bludgeon"));
		}
		else if (r == 3)
		{
			items.equip(this.new("scripts/items/weapons/oriental/saif"));
		}

		items.equip(this.new("scripts/items/tools/throwing_net"));
		r = this.Math.rand(0, 1);

		if (r == 0)
		{
			items.equip(this.new("scripts/items/armor/oriental/nomad_robe"));
		}
		else if (r == 1)
		{
			items.equip(this.new("scripts/items/armor/oriental/thick_nomad_robe"));
		}

		r = this.Math.rand(0, 1);

		if (r == 0)
		{
			items.equip(this.new("scripts/items/helmets/oriental/southern_head_wrap"));
		}
	}

});
