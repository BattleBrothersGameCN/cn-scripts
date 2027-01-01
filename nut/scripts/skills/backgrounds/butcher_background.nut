this.butcher_background <- this.inherit("scripts/skills/backgrounds/character_background", {
	m = {},
	function create()
	{
		this.character_background.create();
		this.m.ID = "background.butcher";
		this.m.Name = "屠夫";
		this.m.Icon = "ui/backgrounds/background_43.png";
		this.m.BackgroundDescription = "屠夫习惯于流血杀戮。";
		this.m.GoodEnding = "佣兵的工作充满了鲜血，正是如此，%name%这样的屠夫如鱼得水。虽然他是个出色的战士，可你听说他还是跟战团里的战犬过不去，好几次想把它们宰了，都被当场逮住。最终，战团的兄弟用尽了办法，给了他一只可爱的小狗，让他自己养大。据你所知，小家伙眼睛里泛着天真无邪的光，把这个讨厌狗的人变成了爱狗之人。现在每当有战犬受到伤害，他就会杀红了眼，怎么也停不下来，而他的小杂种狗已经成长为战团中最凶猛的野兽！";
		this.m.BadEnding = "屠夫%name%最终离开了每况愈下的战团。他加入了另一支队伍，却在杀他们的战犬时被逮了个正着。显然，他一直在把那些“失踪”狗的狗肉拿给那些佣兵吃。他们没有选择忍让，而是剥去了屠夫的衣服，把他喂给了野兽。";
		this.m.HiringCost = 80;
		this.m.DailyCost = 7;
		this.m.Excluded = [
			"trait.weasel",
			"trait.fear_undead",
			"trait.hate_undead",
			"trait.swift",
			"trait.bleeder",
			"trait.bright",
			"trait.clumsy",
			"trait.fainthearted",
			"trait.spartan",
			"trait.iron_lungs",
			"trait.tiny",
			"trait.optimist"
		];
		this.m.ExcludedTalents = [
			this.Const.Attributes.RangedSkill
		];
		this.m.Titles = [
			"屠夫",
			"剁肉者",
			"血红",
			"红肉",
			"血眼"
		];
		this.m.Faces = this.Const.Faces.AllMale;
		this.m.Hairs = this.Const.Hair.AllMale;
		this.m.HairColors = this.Const.HairColors.All;
		this.m.Beards = this.Const.Beards.All;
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
		return "{在他父亲去世后，%name%接手了%randomtown%的家族肉店。 | 在贫穷中长大，%name%很快就学会了宰杀和剥皮，最终办了一家肉店。 | 由于干旱毁坏了农田，%name%在%randomtown%的肉店开始兴旺起来。 | %name%从小就不同寻常，他从事屠宰不仅是为了赚钱，也是为了取乐。 | 肉店开张、订的第一批生猪运到那天，%name%笑得合不拢嘴，他这辈子从没这么开心过。 | 当屠夫这些年，%name%没少挤出死兔子的内脏，剁下鱼头。至于那些鱼，偶尔倒也有死透了的。}{但虐待动物的传言最终迫使这个靠刀吃饭的人关了肉店。 | 有关黑魔法的流言传得沸沸扬扬，没过多久，人们开始质疑他卖的肉从哪儿来，把他赶出了这个行业。 | 但由于这样或那样的原因，杀戮动物不再让他感到兴奋。他在寻找新的东西。 | 有人在他卖的一包鹿肉里发现了一根人的手指，他只好关门。 | 有人说，他最怀念那些兽人入侵期间，为士兵宰肉的日子，并希望再次体验那段时光。 | 不幸的是，战争席卷过他的商店，留下了许多他不敢下手的尸体。 | 城市被围攻期间，他为饥饿的人提供肉食。肉的来源被发现以后，他被交给了围攻者，围攻者稀里糊涂地放了他。 | 对偷猎者的友善最终变成了麻烦，迫使他在当地领主的追捕下落荒而逃。 | 他宰了头小猪，不料竟是位贵族的宠物，这下可闹出了丑闻。为了不任人宰割，他只得落荒而逃。}{血腥和内脏之类的对%name%来说恰到好处。那么，欢迎来到战场。 | 在%name%眼里，什么东西都是能拿来卖的肉，只是外头那层包装还会呼吸、会动。 | 仅仅是%name%和他那双圆睁的眼睛就足以让许多人感到不安。 | %name%是出了名的爱咬舌头，品尝鲜血。 | 每当有猪叫唤时，%name%的耳朵就会竖起来。有人尖叫时也是一样。有趣。 | %name%是个屠夫，但明显不是为做饭来的。}";
	}

	function onChangeAttributes()
	{
		local c = {
			Hitpoints = [
				0,
				4
			],
			Bravery = [
				7,
				5
			],
			Stamina = [
				0,
				4
			],
			MeleeSkill = [
				3,
				2
			],
			RangedSkill = [
				-3,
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

	function onAddEquipment()
	{
		local items = this.getContainer().getActor().getItems();
		local r;
		r = this.Math.rand(0, 2);

		if (r <= 1)
		{
			items.equip(this.new("scripts/items/weapons/butchers_cleaver"));
		}
		else if (r == 2)
		{
			items.equip(this.new("scripts/items/weapons/knife"));
		}

		r = this.Math.rand(0, 0);

		if (r == 0)
		{
			items.equip(this.new("scripts/items/armor/butcher_apron"));
		}
	}

});
