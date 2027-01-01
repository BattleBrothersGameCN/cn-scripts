this.thief_background <- this.inherit("scripts/skills/backgrounds/character_background", {
	m = {},
	function create()
	{
		this.character_background.create();
		this.m.ID = "background.thief";
		this.m.Name = "盗贼";
		this.m.Icon = "ui/backgrounds/background_11.png";
		this.m.BackgroundDescription = "一个厉害的盗贼反应迅速，能躲避任何抓捕者。";
		this.m.GoodEnding = "盗贼%name%金盆洗手，不再打仗，随后便销声匿迹了。从那以后你再没听过他的消息，倒是有传言说，一位贵族的一座金库被人洗劫一空，整桩劫案干得天衣无缝。";
		this.m.BadEnding = "盗贼%name%嗅出了征兆，趁还来得及的时候退出了%companyname%。他带着积攒的钱财纠集了一伙盗贼和强盗。最后你听说他们完成了一场完美的大劫案，只可惜其中一位同伴却从背后捅了他一刀，卷走了所有赃物。";
		this.m.HiringCost = 95;
		this.m.DailyCost = 10;
		this.m.Excluded = [
			"trait.huge",
			"trait.teamplayer",
			"trait.hate_undead",
			"trait.hate_greenskins",
			"trait.hate_beasts",
			"trait.paranoid",
			"trait.night_blind",
			"trait.clubfooted",
			"trait.brute",
			"trait.dumb",
			"trait.loyal",
			"trait.clumsy",
			"trait.fat",
			"trait.strong",
			"trait.hesitant",
			"trait.insecure",
			"trait.clubfooted",
			"trait.short_sighted",
			"trait.brute",
			"trait.strong",
			"trait.bloodthirsty"
		];
		this.m.Titles = [
			"影子",
			"掏包儿",
			"蛇",
			"·渡鸦",
			"恶贼",
			"抢掠者",
			"黑猫",
			"王子",
			"快指",
			"盗贼"
		];
		this.m.Faces = this.Const.Faces.AllMale;
		this.m.Hairs = this.Const.Hair.CommonMale;
		this.m.HairColors = this.Const.HairColors.Young;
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
			}
		];
	}

	function onBuildDescription()
	{
		return "{被盗贼用蜂蜜牛奶和偷来的金子抚养长大，%name%的人生一开始就走错了路。 | 父亲酗酒，母亲生病，这样的家庭把%name%推向了偷盗生涯。 | 降生为贫困家庭的老六，初出茅庐的盗贼%name%从偷走晚餐的最后一点开始学习这门手艺。 | %name%一家都在富有的贵族家里当仆人。后来当了贼的他，从小看了许多年的王室奢华，也从中顺走了不少好东西。 | 被当地一家孤儿院收养后没多久，%name%开始遭受那些卑劣孤儿的虐待。为活下去，他只好靠偷窃糊口。 | 失去双亲的%name%成长为一个街头顽童，他的日子被割包掏兜所占据。 | %name%虽不怎么缺钱，却总是眼馋别人的好东西，就这样干起了偷窃的勾当。 | 富人在穷人堆中的铺张挥霍让%name%不爽很久了。所以他从两头偷东西给自己。 | %name%的父亲对盗窃知识做到了言传身教，不幸的是，连背后捅刀子的本事也一并教了。 | 教堂靠银盘子偷东西。领主靠收税员偷东西。所以%name%想，为什么不自己动手呢？ | 成长中的贫乏迫使%name%偷面包。吃饱后没多久，他就开始偷钱了。}{多年成功偷窃后的一次失误把%name%送进了地牢。所幸他偷了这么多年，也撬了这么多年的锁，没在里面待多久。 | 但他因试图偷窃神殿的圣餐杯被抓住，而与一位牧师的谈话让%name%看到了其他出路的可能。 | 不幸的是，当地一家商店的打砸抢中%name%被抓了个现行。他很快就出现在了各处通告上，使得他的作案难度变大了。 | 由于胆敢割开一个胖商人的钱包，%name%很快开始护理他那少了几根手指的手。他还挺喜欢那些手指的。 | %name%的偷窃行动最终使他成为整个行会的首领。但在躲过十二次暗杀后，这个盗贼意识到在他的行当里没有人可以信任。 | 和一个美女搭档，%name%成功偷遍了所有人。可惜的是，最后，他被那个女人偷了。 | 一次销赃时，他信任的收赃人竟成了告密者，把他卖了。盗贼受尽枷刑示众的屈辱，随后又被逐出了%randomtown%。 | 这是一次完美的抢劫。能说的就这么多。现在，%name%只需要保持低调。 | 在一个敌对帮派的折磨下，他失去了很多牙齿和指甲，也失去了重新偷窃的任何动力。 | 他在番茄上市的季节落网，戴枷示众整整五天，从此再没当过贼。 | 自然，没过多久他就进了监狱。他没有谈到他在那里的日子，但很明显他不想再回去了。 | 可有一天他明白了，同样是拿刀挣钱，还有比小偷小摸强得多的法子。 | 但他有个异父或异母的兄弟被当地的一个帮派抓获，迫使这个盗贼寻找新的方法来支付巨额赎金。 | 但是做贼的生活并不容易。因为吃了一只不属于自己的鸡而被捕的他，被剁掉两根手指，也失去了继续偷窃的意愿。 | 一次劫案失手后，这个男人为了自保，指认了以前的所有同伙。现在他再也不能回去偷东西了。}{说不定%name%只是想躲在佣兵身后避避风头。不管究竟是为什么，他还是得自己动手赚取酬劳。 | 你在几张通缉告示上见过%name%。好吧，能逍遥法外这么久，总该有点本事。 | %name%一手用指尖转刀，一手掏走了你的钱包。真行。现在还我。 | 多年的偷窃使%name%善于避开麻烦。 | %name%有做一个好佣兵的本事，但在他身边一定要小心自己的钱包。 | 像%name%这样的人不可信，不过这年头不可信的人多了去了。 | 据说，曾经有人向%name%射了一箭。没射中，但这个小贼却抓下了箭羽。 | 但愿%name%想加入战团，打的不是偷你金库的主意。 | 通缉海报上说%name%被认为是“持械且危险的”。非常好。 | 有很多执法者在找%name%。也许你能把他们也拉入伙。}";
	}

	function onChangeAttributes()
	{
		local c = {
			Hitpoints = [
				0,
				0
			],
			Bravery = [
				5,
				0
			],
			Stamina = [
				0,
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
				5,
				8
			],
			RangedDefense = [
				5,
				8
			],
			Initiative = [
				12,
				10
			]
		};
		return c;
	}

	function onAddEquipment()
	{
		local items = this.getContainer().getActor().getItems();
		local r;
		r = this.Math.rand(0, 1);

		if (r == 0)
		{
			items.equip(this.new("scripts/items/weapons/knife"));
		}
		else if (r == 1)
		{
			items.equip(this.new("scripts/items/weapons/dagger"));
		}

		r = this.Math.rand(0, 2);

		if (r == 0)
		{
			items.equip(this.new("scripts/items/armor/sackcloth"));
		}
		else if (r == 1)
		{
			items.equip(this.new("scripts/items/armor/leather_tunic"));
		}
		else if (r == 2)
		{
			items.equip(this.new("scripts/items/armor/linen_tunic"));
		}

		r = this.Math.rand(0, 1);

		if (r == 0)
		{
			items.equip(this.new("scripts/items/helmets/hood"));
		}
		else if (r == 1)
		{
			items.equip(this.new("scripts/items/helmets/headscarf"));
		}
	}

});
