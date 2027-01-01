this.beggar_background <- this.inherit("scripts/skills/backgrounds/character_background", {
	m = {},
	function create()
	{
		this.character_background.create();
		this.m.ID = "background.beggar";
		this.m.Name = "乞丐";
		this.m.Icon = "ui/backgrounds/background_18.png";
		this.m.BackgroundDescription = "乞丐可说不上有什么决心，流落街头也损害了他们的健康。";
		this.m.GoodEnding = "厌倦了打打杀杀，曾经的乞丐%name%从%companyname%退休了。据你所知，他在战团里赚了不少钱，可是前几天，你又看到他在乞讨。你问他是不是把钱挥霍光了，他大笑起来，说自己买了块地，过得好极了。然后他拿出他的小罐子，讨要一枚克朗。你给了他两枚。";
		this.m.BadEnding = "战斗生活充满艰辛，曾经的乞丐%name%趁它还没变得要命，选择了退役。可怜他只能靠乞讨过活。据说有位贵族要清理城里的闲杂人等，竟不顾正值冬天，硬把他们往北赶。饥寒交迫的%name%死在路边，手指上还冻着他的小钱罐儿。";
		this.m.HiringCost = 30;
		this.m.DailyCost = 3;
		this.m.Excluded = [
			"trait.iron_jaw",
			"trait.tough",
			"trait.strong",
			"trait.cocky",
			"trait.fat",
			"trait.bright",
			"trait.fearless",
			"trait.brave",
			"trait.determined",
			"trait.deathwish",
			"trait.greedy",
			"trait.athletic"
		];
		this.m.ExcludedTalents = [
			this.Const.Attributes.Hitpoints,
			this.Const.Attributes.Bravery
		];
		this.m.Titles = [
			"脏兮兮",
			"穷光蛋",
			"破衣烂衫",
			"病秧子",
			"骗子",
			"无业游民",
			"懒汉",
			"白吃饱",
			"要饭的",
			"黄鼠狼",
			"臭鼬",
			"懒蛋",
			"流民"
		];
		this.m.Faces = this.Const.Faces.AllMale;
		this.m.Hairs = this.Const.Hair.UntidyMale;
		this.m.HairColors = this.Const.HairColors.All;
		this.m.Beards = this.Const.Beards.Untidy;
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
		return "{一场大火夺走了一切 | 沉迷赌博不能自拔 | 遭人栽赃，只得把全部家当都交给治安官才免了牢狱之灾 | 村庄被烧成白地，成了难民 | 跟兄弟大打出手后被逐出家门 | 既没才能又没野心 | 在领主的地牢里被铁链锁在墙上不知多少年，终于获释 | 为了所谓的灵魂救赎把财产全数交给了邪教 | 强盗敲坏了他的聪明头脑}，{回过神来，%name%已然流落街头， | %name%被迫流落街头，}{为填饱肚子沿街乞讨 | 靠别人的善意苟且偷生 | 时常挨打并开始听天由命 | 把仅有的一点钱用来借酒消愁 | 躲避治安官的驱逐和追捕，在垃圾堆里刨食 | 讨钱的同时还得躲避流氓}。{看起来他是真心想当佣兵，但街头的日子无疑消磨了%name%最好的年华。 | 这么多年过去，到今天他的健康已经受损。 | 像%name%这样的人，别说几年，哪怕只在街上熬几天，连当佣兵这么危险的活计看起来也像是天大的美差。 | 只有诸神知道%name%为了活命都干过些什么。如今站在你面前的只是个瘦弱的人。 | 他一看到你就张开双臂走了过来，说你是他多次一起冒险过的老熟人，不过他这会儿还想不起你的名字。}";
	}

	function onChangeAttributes()
	{
		local c = {
			Hitpoints = [
				-10,
				-10
			],
			Bravery = [
				-10,
				-5
			],
			Stamina = [
				-10,
				-10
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
				0
			],
			RangedDefense = [
				0,
				0
			],
			Initiative = [
				0,
				0
			]
		};
		return c;
	}

	function onSetAppearance()
	{
		local actor = this.getContainer().getActor();
		local dirt = actor.getSprite("dirt");
		dirt.Visible = true;
	}

	function onAddEquipment()
	{
		local items = this.getContainer().getActor().getItems();
		local r;
		r = this.Math.rand(0, 4);

		if (r == 0)
		{
			items.equip(this.new("scripts/items/weapons/knife"));
		}
		else if (r == 1)
		{
			items.equip(this.new("scripts/items/weapons/wooden_stick"));
		}

		r = this.Math.rand(0, 1);

		if (r == 0)
		{
			items.equip(this.new("scripts/items/armor/tattered_sackcloth"));
		}

		if (r == 1)
		{
			items.equip(this.new("scripts/items/armor/leather_wraps"));
		}

		r = this.Math.rand(0, 4);

		if (r == 0)
		{
			local item = this.new("scripts/items/helmets/hood");
			item.setVariant(38);
			items.equip(item);
		}
	}

});
