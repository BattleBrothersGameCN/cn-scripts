this.peddler_southern_background <- this.inherit("scripts/skills/backgrounds/peddler_background", {
	m = {},
	function create()
	{
		this.peddler_background.create();
		this.m.Bodies = this.Const.Bodies.SouthernMale;
		this.m.Faces = this.Const.Faces.SouthernMale;
		this.m.Hairs = this.Const.Hair.SouthernMale;
		this.m.HairColors = this.Const.HairColors.Southern;
		this.m.Beards = this.Const.Beards.Southern;
		this.m.BeardChance = 90;
		this.m.Ethnicity = 1;
		this.m.Excluded = [
			"trait.superstitious",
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
		this.m.Names = this.Const.Strings.SouthernNames;
		this.m.LastNames = this.Const.Strings.SouthernNamesLast;
	}

	function onBuildDescription()
	{
		return "{走街串巷，挨家挨户推销， | 曾经是一个骄傲的商人，而现在 | 没完没了令人生厌， | 世道艰难，人人都得想法子糊口，所以 | 不事生产，专做买卖，}%name%是个再平常不过的小贩。{他会跳舞，他会唱歌，他会吹嘘，他会扮演一个国王，不择手段只为做成一笔生意。 | 他推销起东西来死缠烂打，那股韧劲倒也叫人佩服。 | 他会试图将一只生锈的桶当作国王戴过的头盔来卖。这个人无所不卖。 | 这个男人会让你渴望你从没觉得想要的东西。不过，概不退货。 | 他以前靠卖{二手推车 | 锅碗瓢盆}过上了体面的生活，直到激烈的竞争把他赶出了这个行业 —— 弄断了他的胳膊。}{这瘦弱的家伙最擅长推销自己，尽管没什么人会相信他“剑术精湛、勇敢无畏”。 | 据说他为他的服务发放“优惠券”，谁知道那是什么玩意儿。不过他倒挺好斗，这年头哪个战团不缺个活人凑数，无论他究竟能派上多大用场。 | 他承诺，如果被录用，他可以便宜卖给你一种增强男子气概的药剂。 | 那人压低声音告诉你，他手上有一批生锈的箭头，能给你个特价，只给你一人。见你不感兴趣，他显得很失望。 | 这人认识一个人，那人又认识另一个人，那人还认识第三个人。这三个未曾谋面的人搞不好都比他擅长打架。 | 遗憾的是如今人不能用嘴巴干架，否则%name%将无人可挡。}";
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
			items.equip(this.new("scripts/items/armor/oriental/cloth_sash"));
		}

		r = this.Math.rand(0, 3);

		if (r == 0)
		{
			items.equip(this.new("scripts/items/helmets/oriental/southern_head_wrap"));
		}
	}

});
