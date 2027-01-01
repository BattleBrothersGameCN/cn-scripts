this.houndmaster_background <- this.inherit("scripts/skills/backgrounds/character_background", {
	m = {},
	function create()
	{
		this.character_background.create();
		this.m.ID = "background.houndmaster";
		this.m.Name = "驯犬师";
		this.m.Icon = "ui/backgrounds/background_50.png";
		this.m.BackgroundDescription = "驯犬师习惯于驯养战犬。";
		this.m.GoodEnding = "虽然%name%的头衔是“驯犬师”，但对他来说，狗不仅仅是训练的对象，它们是他生命中最忠实的朋友。在离开了战团后，他想出了一个巧妙的法子，专按贵族的喜好培育犬种。想要条凶猛的狗看家护院？行。想给孩子们找只娇小可爱、能抱在怀里的宠物？也没问题。如今这位前佣兵干着自己最爱的活儿，整天和狗打交道，赚的钱多得惊人。";
		this.m.BadEnding = "对某些人而言，狗就是狗，但对%name%来说，狗是忠诚的伙伴。在离开战团后，这位驯犬师去为贵族工作。不幸的是，由于他拒绝为短暂的战术优势，把几百只狗投入先锋部队送死，他以“心怀不忠”的罪名被绞死。";
		this.m.HiringCost = 80;
		this.m.DailyCost = 7;
		this.m.Excluded = [
			"trait.weasel",
			"trait.fear_beasts",
			"trait.hate_beasts",
			"trait.hate_undead",
			"trait.bleeder",
			"trait.bright",
			"trait.asthmatic",
			"trait.fainthearted",
			"trait.tiny"
		];
		this.m.Titles = [
			"驯犬师",
			"养犬师",
			"看狗人"
		];
		this.m.Faces = this.Const.Faces.AllMale;
		this.m.Hairs = this.Const.Hair.AllMale;
		this.m.HairColors = this.Const.HairColors.All;
		this.m.Beards = this.Const.Beards.All;
		this.m.Bodies = this.Const.Bodies.Skinny;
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
			},
			{
				id = 14,
				type = "text",
				icon = "ui/icons/bravery.png",
				text = "由该角色释放的战犬将以自信的士气开始战斗"
			}
		];
	}

	function onBuildDescription()
	{
		return "{%name%对犬类的喜爱始于他父亲从射箭比赛中赢来的小狗。 | 一条狗从熊爪下救了%name%一命，从此他便把一生都献给了犬类。 | 目睹劫犯被狗逼退，%name%对犬类的喜爱只增不减。 | 年轻时，%name%打鸟没多久就见识到了猎犬的高尚、忠诚和干活的本事。 | 被野狗咬过的%name%通过学习训狗克服了对犬类的恐惧。} {多年来，这位驯犬师一直为当地领主工作，直到他的主子为取乐杀死了一条狗。 | 这位驯犬师训狗很快，把狗带去各地展销赚钱。 | 他在斗犬巡回赛中赚了很多钱，而他的狗也以听话又凶猛打出了名气。 | 受治安官雇佣，他和他嗅觉敏锐的狗抓捕了大量犯罪分子。 | 当地领主征用了驯犬师的许多狗，把它们送上了战场。 | 多年来，这位驯犬师用他的狗帮助许多孤儿和残疾人重振了精神。} {不过现在，%name%想要换份工作。 | 鉴于有关佣兵收入的传闻，%name%决定试着当一名佣兵。 | 见有佣兵来找他买狗，%name%对当佣兵提起了兴趣。 | 教狗干这干那教腻了，%name%想训练自己去……嗯，干这干那。 | 这人倒是个有意思的人选。你只盼%name%和他以前指挥的狗一样忠诚。}";
	}

	function onChangeAttributes()
	{
		local c = {
			Hitpoints = [
				5,
				0
			],
			Bravery = [
				5,
				5
			],
			Stamina = [
				5,
				0
			],
			MeleeSkill = [
				0,
				0
			],
			RangedSkill = [
				0,
				0
			],
			MeleeDefense = [
				3,
				3
			],
			RangedDefense = [
				0,
				0
			],
			Initiative = [
				5,
				0
			]
		};
		return c;
	}

	function onAddEquipment()
	{
		local items = this.getContainer().getActor().getItems();
		local r;

		if (this.Math.rand(1, 100) >= 50)
		{
			items.equip(this.new("scripts/items/tools/throwing_net"));
		}

		r = this.Math.rand(0, 0);

		if (r == 0)
		{
			items.equip(this.new("scripts/items/armor/ragged_surcoat"));
		}

		r = this.Math.rand(0, 1);

		if (r == 0)
		{
			items.equip(this.new("scripts/items/helmets/open_leather_cap"));
		}
	}

});
