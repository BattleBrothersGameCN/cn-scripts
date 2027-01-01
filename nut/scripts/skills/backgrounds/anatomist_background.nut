this.anatomist_background <- this.inherit("scripts/skills/backgrounds/character_background", {
	m = {},
	function create()
	{
		this.character_background.create();
		this.m.ID = "background.anatomist";
		this.m.Name = "解剖学家";
		this.m.Icon = "ui/backgrounds/background_70.png";
		this.m.BackgroundDescription = "解剖学家既做研究也动手术，虽不习惯战斗，手稳的本事却很有用。";
		this.m.GoodEnding = "所有你在%companyname%认识的人中，解剖学家%name%或许是最难忘的一个。他那源源不断的来信更让你想忘也忘不了。你略读了这场单方面通信中最新的一封信：“队长！我已经成功地……”略过，略过，“……最伟大的发明！最……”略过，略过，“我将会出名！我的大脑会被研究，它的重量……”没有什么新鲜的，不过你很高兴他仍然健康，尽管身体比精神健康得多。";
		this.m.BadEnding = "逃离%companyname%后，解剖学家%name%在其他地方继续他的研究。他因以如此粗野的方式外出闯荡而饱受同行责难，又发觉自己在智力上并无过人之处。过了几年，在为甲虫研究做出一些微小贡献之后，他立即跳下了海边的悬崖，把自己的大脑捐献给了岩石，身体则归于海洋。";
		this.m.HiringCost = 130;
		this.m.DailyCost = 12;
		this.m.Excluded = [
			"trait.ailing",
			"trait.asthmatic",
			"trait.bleeder",
			"trait.craven",
			"trait.huge",
			"trait.determined",
			"trait.fear_beasts",
			"trait.hate_beasts",
			"trait.fear_greenskins",
			"trait.hate_greenskins",
			"trait.fear_undead",
			"trait.hate_undead",
			"trait.teamplayer",
			"trait.impatient",
			"trait.clumsy",
			"trait.iron_jaw",
			"trait.dumb",
			"trait.athletic",
			"trait.brute",
			"trait.fragile",
			"trait.iron_lungs",
			"trait.irrational",
			"trait.cocky",
			"trait.strong",
			"trait.tough",
			"trait.superstitious"
		];
		this.m.Titles = [
			"秃鹫",
			"乌鸦",
			"判官",
			"殡葬业者",
			"送葬者",
			"阴郁者",
			"解剖学家",
			"好奇者",
			"被污染者"
		];
		this.m.Faces = this.Const.Faces.SmartMale;
		this.m.Hairs = this.Const.Hair.TidyMale;
		this.m.HairColors = this.Const.HairColors.All;
		this.m.Beards = this.Const.Beards.Tidy;
		this.m.Bodies = this.Const.Bodies.Skinny;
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
		return "{%name%是个敏锐的人，长期拿自己做危险的实验，脸都毁了。你希望他往后能把这套手段用在敌人身上，别再折腾自己。 | 关于%name%的传言表明，他试图解开飞行的奥秘。不是用机器，而是长翅膀。他具体怎么打算，实验结果如何，都不得而知。不过，如今他倒很明智地脚踏实地，还不时回头张望。 | 像许多解剖学家一样，%name%独自闯荡世界。当然，他也和许多同行一样，很快就被一帮视科学如无物的贪婪之徒啃得体无完肤。现在，他将和雇佣兵一起战斗，哪怕只为了争取更多的研究时间。 | %name%慨叹世事不公，一些同龄人可以全身心接受教育，他却必须挣钱来支持学业。希望他的愤怒能表现在战场上。 | %name%这样的人更适合在战斗之后出现，而不是实质参与其中。老实说，如果这么聪明独特的人都要当佣兵赚钱，那你在这世上出人头地的希望恐怕比想象中还要渺茫。 | %name%的智商难以言喻。他极其聪明，聪明到了让你怀疑上天为什么要给你脑子的程度。但就佣兵而言，他也只是一名普通战士。希望他的武艺和他的智慧一样高超。 | 你总是搞不清楚，是困难时期迫使%name%成为佣兵，还是他纯粹想用残酷的方式追求科学探究。他整晚都在解剖马车碾死的狗和没有翅膀的蝴蝶，这让你对这位好奇的家伙有很多疑问。 | 好奇心，而不是金钱，驱使%name%当起了佣兵，他热衷于发现世界上的生物，探索它们的内部构造。只要他能把那些东西的肚子剖开，至于他还想拿内脏干什么，你才懒得管。}";
	}

	function onChangeAttributes()
	{
		local c = {
			Hitpoints = [
				-4,
				-4
			],
			Bravery = [
				10,
				10
			],
			Stamina = [
				0,
				-5
			],
			MeleeSkill = [
				7,
				7
			],
			RangedSkill = [
				9,
				9
			],
			MeleeDefense = [
				1,
				0
			],
			RangedDefense = [
				1,
				0
			],
			Initiative = [
				0,
				0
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
			items.equip(this.new("scripts/items/weapons/knife"));
		}
		else if (r <= 2)
		{
			items.equip(this.new("scripts/items/weapons/dagger"));
		}
		else if (r == 3)
		{
			items.equip(this.new("scripts/items/weapons/butchers_cleaver"));
		}

		r = this.Math.rand(0, 5);

		if (r < 3)
		{
			items.equip(this.new("scripts/items/armor/undertaker_apron"));
		}
		else if (r < 5)
		{
			items.equip(this.new("scripts/items/armor/wanderers_coat"));
		}
		else if (r == 5)
		{
			items.equip(this.new("scripts/items/armor/reinforced_leather_tunic"));
		}

		r = this.Math.rand(0, 5);

		if (r < 3)
		{
			items.equip(this.new("scripts/items/helmets/undertaker_hat"));
		}
		else if (r < 5)
		{
			items.equip(this.new("scripts/items/helmets/physician_mask"));
		}
		else if (r == 5)
		{
			items.equip(this.new("scripts/items/helmets/masked_kettle_helmet"));
		}
	}

});
