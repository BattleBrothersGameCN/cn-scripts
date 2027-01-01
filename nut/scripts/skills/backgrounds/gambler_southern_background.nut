this.gambler_southern_background <- this.inherit("scripts/skills/backgrounds/gambler_background", {
	m = {},
	function create()
	{
		this.gambler_background.create();
		this.m.Bodies = this.Const.Bodies.SouthernThick;
		this.m.Faces = this.Const.Faces.SouthernMale;
		this.m.Hairs = this.Const.Hair.SouthernMale;
		this.m.HairColors = this.Const.HairColors.Southern;
		this.m.Beards = this.Const.Beards.Southern;
		this.m.Ethnicity = 1;
		this.m.BeardChance = 90;
		this.m.Excluded = [
			"trait.superstitious",
			"trait.huge",
			"trait.fear_undead",
			"trait.hate_undead",
			"trait.hate_beasts",
			"trait.paranoid",
			"trait.brute",
			"trait.athletic",
			"trait.dumb",
			"trait.clumsy",
			"trait.loyal",
			"trait.craven",
			"trait.dastard",
			"trait.deathwish",
			"trait.short_sighted",
			"trait.spartan",
			"trait.insecure",
			"trait.hesitant",
			"trait.strong",
			"trait.tough",
			"trait.bloodthirsty"
		];
		this.m.Names = this.Const.Strings.SouthernNames;
		this.m.LastNames = this.Const.Strings.SouthernNamesLast;
	}

	function onBuildDescription()
	{
		return "{人们说运气是魔鬼，那%name%这样的赌徒又能与魔鬼共舞多久？ | 人都有赌的时候，所以%name%心想，何不赌点钱呢？ | 骰子，卡牌，弹珠 —— 赢人钱的方法数不胜数，%name%都有涉猎。 | %name%有一双沙漠响尾蛇的眼睛，他做牌时纸牌沙沙作响，就像响尾蛇摇尾巴。 | 在生死存亡的世界里，铤而走险就是%name%的生存方式。 | %name%这样的人能预见未来，尤其是牌堆里的下一张牌。} {他走南闯北，靠打牌谋生。每到一座镇子，非得把当地人的钱赢个精光才肯走。 | 不过一个人究竟是怎么下定决心要靠打牌过日子的，倒是个谜。 | 来来往往的雇佣兵是赢钱的好目标 —— 直到有输不起的人提着手半剑把他赶了出来。 | 他一出生就成了孤儿，一直靠跟人赌博勉强糊口。 | 他还是个孩子的时候，一个骗子的杯子游戏让他明白了千术的价值。 | 他的父亲赌债缠身，他认定最好的还债办法就是让自己的千术比父亲更高明。 | 各地的镇民被%name%赢光了克朗，便借着所谓“宗教复兴”的风潮，禁止他再来出老千。} {如今这位赌徒想把骰子掷向风里，也掷进泥里。哪个战团肯给钱，他就跟着哪个战团干。 | 一个打牌的人怎么不打牌了，真让人想不明白。不过话说回来，他觉得押宝在你的战团上是笔划算的买卖，这没准是个好兆头。 | 也许是骗了佣兵这么多年，让他觉得自己当起佣兵来也一样轻松。 | 这位老千头脑灵活，靠的就是凡事抢先一步。这世上还有什么比这更管用的本事呢？ | 讽刺的是，错误的押注让他欠下一位男爵巨额债务。现在他只能另寻方法还债了。 | 战事一起，他牌桌上的冤大头大半都上了战场。他觉得与其干等，不如跟着他们走。}";
	}

	function onAddEquipment()
	{
		local items = this.getContainer().getActor().getItems();
		local r;
		r = this.Math.rand(0, 4);

		if (r == 0)
		{
			items.equip(this.new("scripts/items/armor/noble_tunic"));
		}
		else
		{
			items.equip(this.new("scripts/items/armor/oriental/cloth_sash"));
		}
	}

});
