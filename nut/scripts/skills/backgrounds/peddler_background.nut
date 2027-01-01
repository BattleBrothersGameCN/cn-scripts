this.peddler_background <- this.inherit("scripts/skills/backgrounds/character_background", {
	m = {},
	function create()
	{
		this.character_background.create();
		this.m.ID = "background.peddler";
		this.m.Name = "小贩";
		this.m.Icon = "ui/backgrounds/background_19.png";
		this.m.BackgroundDescription = "小贩不习惯艰苦的体力劳动或战争，但他们确实擅长讨价还价。";
		this.m.GoodEnding = "作为一个买卖人，小贩%name%没办法长时间参加战斗。他最终离开了%companyname%，开始自己的生意。最近，你听说他在卖印有战团标志的小饰品。你明确告诉过他，他干什么都行，唯独这样不行，但显然你的警告只是助长了他心中的这种想法。当你去叫他停下来的时候，他猛然将装了许多克朗的挎包扔在他那相当华丽的桌子上，并表示这是你的“分成”。他至今仍在出售那些小饰品。";
		this.m.BadEnding = "由于%companyname%遭遇困境，许多兄弟们打算回归他们以前的生活。小贩%name%也不例外。你最后听说，他想把一批“从车上掉下来”的赃物卖给一个商人，偏巧人家就是失主，他挨了顿痛打。";
		this.m.HiringCost = 60;
		this.m.DailyCost = 6;
		this.m.Excluded = [
			"trait.huge",
			"trait.fear_undead",
			"trait.hate_undead",
			"trait.hate_beasts",
			"trait.iron_jaw",
			"trait.clubfooted",
			"trait.brute",
			"trait.athletic",
			"trait.iron_lungs",
			"trait.strong",
			"trait.tough",
			"trait.cocky",
			"trait.dexterous",
			"trait.dumb",
			"trait.deathwish",
			"trait.bloodthirsty"
		];
		this.m.Faces = this.Const.Faces.AllMale;
		this.m.Hairs = this.Const.Hair.TidyMale;
		this.m.HairColors = this.Const.HairColors.All;
		this.m.Beards = this.Const.Beards.Tidy;
		this.m.Bodies = this.Const.Bodies.Thick;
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
		return "{走街串巷，挨家挨户推销， | 曾经是一个骄傲的商人，而现在 | 没完没了令人生厌， | 世道艰难，人人都得想法子糊口，所以 | 不事生产，专做买卖，}%name%是个再平常不过的小贩。{他会跳舞，他会唱歌，他会吹嘘，他会扮演一个国王，不择手段只为做成一笔生意。 | 他推销起东西来死缠烂打，那股韧劲倒也叫人佩服。 | 他会试图将一只生锈的桶当作国王戴过的头盔来卖。这个人无所不卖。 | 这个男人会让你渴望你从没觉得想要的东西。不过，概不退货。 | 他以前靠卖{二手推车 | 锅碗瓢盆}过上了体面的生活，直到激烈的竞争把他赶出了这个行业 —— 弄断了他的胳膊。}{这瘦弱的家伙最擅长推销自己，尽管没什么人会相信他“剑术精湛、勇敢无畏”。 | 据说他为他的服务发放“优惠券”，谁知道那是什么玩意儿。不过他倒挺好斗，这年头哪个战团不缺个活人凑数，无论他究竟能派上多大用场。 | 他承诺，如果被录用，他可以便宜卖给你一种增强男子气概的药剂。 | 那人压低声音告诉你，他手上有一批生锈的箭头，能给你个特价，只给你一人。见你不感兴趣，他显得很失望。 | 这人认识一个人，那人又认识另一个人，那人还认识第三个人。这三个未曾谋面的人搞不好都比他擅长打架。 | 遗憾的是如今人不能用嘴巴干架，否则%name%将无人可挡。}";
	}

	function onChangeAttributes()
	{
		local c = {
			Hitpoints = [
				0,
				0
			],
			Bravery = [
				0,
				0
			],
			Stamina = [
				0,
				0
			],
			MeleeSkill = [
				-10,
				-9
			],
			RangedSkill = [
				0,
				0
			],
			MeleeDefense = [
				2,
				7
			],
			RangedDefense = [
				2,
				7
			],
			Initiative = [
				0,
				7
			]
		};
		return c;
	}

	function onAdded()
	{
		this.character_background.onAdded();

		if (this.Math.rand(0, 3) == 3)
		{
			local actor = this.getContainer().getActor();
			actor.setTitle(this.Const.Strings.PeddlerTitles[this.Math.rand(0, this.Const.Strings.PeddlerTitles.len() - 1)]);
		}
	}

	function onAddEquipment()
	{
		local items = this.getContainer().getActor().getItems();
		local r;
		r = this.Math.rand(0, 2);

		if (r == 0)
		{
			items.equip(this.new("scripts/items/weapons/knife"));
		}
		else if (r == 1)
		{
			items.equip(this.new("scripts/items/weapons/dagger"));
		}

		r = this.Math.rand(0, 0);

		if (r == 0)
		{
			items.equip(this.new("scripts/items/armor/linen_tunic"));
		}

		r = this.Math.rand(0, 3);

		if (r == 0)
		{
			items.equip(this.new("scripts/items/helmets/feathered_hat"));
		}
	}

});
