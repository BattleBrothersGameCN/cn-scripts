this.hunter_background <- this.inherit("scripts/skills/backgrounds/character_background", {
	m = {},
	function create()
	{
		this.character_background.create();
		this.m.ID = "background.hunter";
		this.m.Name = "猎人";
		this.m.Icon = "ui/backgrounds/background_22.png";
		this.m.BackgroundDescription = "猎人们惯于独自一人穿越树林，凭借高超的箭术猎杀动物。";
		this.m.GoodEnding = "尽管%companyname%持续取得巨大成功，猎人%name%还是决定把这一切都抛在身后。他回到树林和田野，狩猎鹿和小型动物。猎杀活人的残酷经历在他脸上很少显露出来，不过你猜他大概只是不想再干下去了。据你所知，他现在生活还不错。他买了一块地，还收取高价给出门狩猎的贵族当向导。";
		this.m.BadEnding = "%companyname%的衰落已是明摆着的事。猎人%name%离开了战团，重操旧业，回去打猎了。不幸的是，有一回他陪一位贵族打猎，一头野猪的獠牙竟贯穿了那位大人的两颊。猎人觉得这笔账准会算在自己头上，便飞快地从贵族和侍卫身旁蹿过，独自逃进了林子。从此再没人见过他。";
		this.m.HiringCost = 120;
		this.m.DailyCost = 20;
		this.m.Excluded = [
			"trait.weasel",
			"trait.fear_undead",
			"trait.fear_beasts",
			"trait.hate_beasts",
			"trait.night_blind",
			"trait.clubfooted",
			"trait.brute",
			"trait.short_sighted",
			"trait.fat",
			"trait.clumsy",
			"trait.gluttonous",
			"trait.asthmatic",
			"trait.craven",
			"trait.dastard",
			"trait.drunkard"
		];
		this.m.Titles = [
			"猎鹿人",
			"林间行者",
			"林中人",
			"猎人",
			"箭发直中",
			"一击中的",
			"鹰眼"
		];
		this.m.Faces = this.Const.Faces.AllMale;
		this.m.Hairs = this.Const.Hair.UntidyMale;
		this.m.HairColors = this.Const.HairColors.Young;
		this.m.Beards = this.Const.Beards.Untidy;
		this.m.Bodies = this.Const.Bodies.Muscular;
		this.m.Level = this.Math.rand(1, 2);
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
		return "{父亲不在身边，%name%的母亲教会他怎么射箭养家。 | 出生在%randomtown%的穷乡僻壤，%name%大部分时间都在树林里追踪野兽。 | %name%打赌他能射下猪头上的苹果，他射歪了。肚子里塞满猪肉，他决心再也不射歪了，能得到更多猪肉的情况除外。 | 早年间，%name%喜欢在树林里闲逛。疯狐狸袭击过他，他才学会随身带弓。又让一只恶鹰抓伤了脸，他才学会怎么射箭。} {他曾为当地贵族效力。一次狩猎野猪时出了大岔子，一位男爵被野猪獠牙刺伤，%name%落得满手鲜血，还得担下全部责任。 | 这位猎人心底藏着一个念头，许久以来他都在琢磨，猎杀人这种终极猎物会是什么滋味。 | 可惜一场玩砸了的“农民轮盘赌”迫使他换个法子谋生。 | 可惜他烧鹿肉的手艺远不及射鹿的本事，一顿没煮熟的肉让他全家都中了毒。难怪他想重新开始。 | 为了到城里卖猎来的皮和肉，他历尽艰辛。之后他便响应了佣兵生涯的召唤。 | 战争把猎物赶出了树林，也就把%name%赶出了打猎的营生。现在他得找点别的活计干了。 | 他的妻子病了，打来的肉又不能治病。为了赚克朗给她治病，他决定当一名雇佣剑客——不过在他这儿，还是叫雇佣弓手更贴切。} {任何战团都需要一个这样的神射手。 | 虽然称不上完美，但%name%是个不折不扣的专业弓箭手。 | %name%当场露了一手，先朝天射一箭，再用另一支箭把它击落。妙。 | %name%看起来很想证明自己——可得让他隔远点儿动手。头一回给他一把剑，他就一把攥住了不该攥的那头。没错，就是那一头。 | 这位猎人可谓人弓合一，射出的箭就像传教士嘴里的说辞一样连绵不绝。}";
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
				5
			],
			Stamina = [
				7,
				5
			],
			MeleeSkill = [
				0,
				0
			],
			RangedSkill = [
				20,
				17
			],
			MeleeDefense = [
				0,
				0
			],
			RangedDefense = [
				0,
				3
			],
			Initiative = [
				0,
				5
			]
		};
		return c;
	}

	function onAddEquipment()
	{
		local items = this.getContainer().getActor().getItems();
		local r;
		items.equip(this.new("scripts/items/weapons/hunting_bow"));
		items.equip(this.new("scripts/items/ammo/quiver_of_arrows"));
		r = this.Math.rand(0, 1);

		if (r == 0)
		{
			items.addToBag(this.new("scripts/items/weapons/knife"));
		}

		r = this.Math.rand(0, 2);

		if (r == 0)
		{
			items.equip(this.new("scripts/items/armor/ragged_surcoat"));
		}
		else if (r == 1)
		{
			items.equip(this.new("scripts/items/armor/thick_tunic"));
		}
		else
		{
			items.equip(this.new("scripts/items/armor/leather_tunic"));
		}

		r = this.Math.rand(0, 1);

		if (r == 0)
		{
			items.equip(this.new("scripts/items/helmets/hood"));
		}
		else
		{
			items.equip(this.new("scripts/items/helmets/hunters_hat"));
		}
	}

});
