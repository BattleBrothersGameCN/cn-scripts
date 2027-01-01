this.gambler_background <- this.inherit("scripts/skills/backgrounds/character_background", {
	m = {},
	function create()
	{
		this.character_background.create();
		this.m.ID = "background.gambler";
		this.m.Name = "赌徒";
		this.m.Icon = "ui/backgrounds/background_20.png";
		this.m.BackgroundDescription = "赌徒往往比牌桌上的对手反应更迅速、决心更坚定。";
		this.m.GoodEnding = "让%name%这样的赌徒加入队伍本身也是一场豪赌。但现在看来，你显然做出了正确的选择。你上次听到的消息是，他还在战团里，把挣来的钱拿去过赌瘾。有传言说，他靠着赢来的赌金，已经悄悄成了这片土地上最富有的人之一。你认为这是一派胡言，但出人意料的是，竟有那么多镇长突然放松了对赌博的管制……";
		this.m.BadEnding = "赌徒%name%从每况愈下的战团退休，重返赌博生活。没过多久，他就欠下了无法偿还的巨额债务。你看到他在街角乞讨，少了一只手，缺了几颗牙。你往他的罐子里扔了几个克朗，说了几句话，但他没有认出你来。";
		this.m.HiringCost = 60;
		this.m.DailyCost = 6;
		this.m.Excluded = [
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
		this.m.Titles = [
			"二点牌",
			"百搭牌",
			"幸运者",
			"幸运星",
			"牌术大师",
			"赌徒"
		];
		this.m.Faces = this.Const.Faces.AllMale;
		this.m.Hairs = this.Const.Hair.CommonMale;
		this.m.HairColors = this.Const.HairColors.Young;
		this.m.Beards = this.Const.Beards.All;
		this.m.Bodies = this.Const.Bodies.Thick;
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
		return "{人们说运气是魔鬼，那%name%这样的赌徒又能与魔鬼共舞多久？ | 人都有赌的时候，所以%name%心想，何不赌点钱呢？ | 骰子，卡牌，弹珠 —— 赢人钱的方法数不胜数，%name%都有涉猎。 | %name%有一双沙漠响尾蛇的眼睛，他做牌时纸牌沙沙作响，就像响尾蛇摇尾巴。 | 在生死存亡的世界里，铤而走险就是%name%的生存方式。 | %name%这样的人能预见未来，尤其是牌堆里的下一张牌。} {他走南闯北，靠打牌谋生。每到一座镇子，非得把当地人的钱赢个精光才肯走。 | 不过一个人究竟是怎么下定决心要靠打牌过日子的，倒是个谜。 | 来来往往的雇佣兵是赢钱的好目标 —— 直到有输不起的人提着手半剑把他赶了出来。 | 他一出生就成了孤儿，一直靠跟人赌博勉强糊口。 | 他还是个孩子的时候，一个骗子的杯子游戏让他明白了千术的价值。 | 他的父亲赌债缠身，他认定最好的还债办法就是让自己的千术比父亲更高明。 | 各地的镇民被%name%赢光了克朗，便借着所谓“宗教复兴”的风潮，禁止他再来出老千。} {如今这位赌徒想把骰子掷向风里，也掷进泥里。哪个战团肯给钱，他就跟着哪个战团干。 | 一个打牌的人怎么不打牌了，真让人想不明白。不过话说回来，他觉得押宝在你的战团上是笔划算的买卖，这没准是个好兆头。 | 也许是骗了佣兵这么多年，让他觉得自己当起佣兵来也一样轻松。 | 这位老千头脑灵活，靠的就是凡事抢先一步。这世上还有什么比这更管用的本事呢？ | 讽刺的是，错误的押注让他欠下一位男爵巨额债务。现在他只能另寻方法还债了。 | 战事一起，他牌桌上的冤大头大半都上了战场。他觉得与其干等，不如跟着他们走。}";
	}

	function onChangeAttributes()
	{
		local c = {
			Hitpoints = [
				-2,
				-2
			],
			Bravery = [
				12,
				12
			],
			Stamina = [
				-6,
				-5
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
				0,
				2
			],
			RangedDefense = [
				2,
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
		r = this.Math.rand(0, 4);

		if (r == 0)
		{
			items.equip(this.new("scripts/items/armor/noble_tunic"));
		}
		else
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
