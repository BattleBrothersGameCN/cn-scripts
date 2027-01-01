this.bowyer_background <- this.inherit("scripts/skills/backgrounds/character_background", {
	m = {},
	function create()
	{
		this.character_background.create();
		this.m.ID = "background.bowyer";
		this.m.Name = "弓匠";
		this.m.Icon = "ui/backgrounds/background_29.png";
		this.m.BackgroundDescription = "弓匠制作过许多远程武器，对其使用也颇有心得。";
		this.m.GoodEnding = "在一场比武上，有个少年用着一把形状古怪、做工却极为精良的弓。他拉弓时手抖得厉害，可箭离弦时却丝毫不晃。等他赢了比赛，你便去打听这把好弓是从哪儿来的。他说，这是一位名叫%name%的弓匠做的。看来这人做的弓闻名于各地！";
		this.m.BadEnding = "你离开%companyname%后，曾寄信询问弓匠%name%的近况。你听说，他发现了一种方法，能做出最棒的弓，他没有把这个方法告诉战团，而是离开战团去开创自己的事业。可他还没走多远就丢了性命：他的毕生所学都和他一起死在了{北 | 南 | 西 | 东}边的一条泥路上，据说身上插了足足十二支箭。真是讽刺。";
		this.m.HiringCost = 80;
		this.m.DailyCost = 8;
		this.m.Excluded = [
			"trait.fear_undead",
			"trait.hate_undead",
			"trait.iron_jaw",
			"trait.athletic",
			"trait.clumsy",
			"trait.short_sighted",
			"trait.fearless",
			"trait.brave",
			"trait.iron_lungs",
			"trait.strong",
			"trait.tough",
			"trait.cocky",
			"trait.dumb",
			"trait.brute",
			"trait.bloodthirsty"
		];
		this.m.ExcludedTalents = [
			this.Const.Attributes.MeleeSkill
		];
		this.m.Titles = [
			"弓匠",
			"制箭匠",
			"制箭人",
			"耐心者"
		];
		this.m.Faces = this.Const.Faces.AllMale;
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
		return "%name%{有着一双结茧的妙手，一对识弦的慧眼， | 明明生在铁匠家庭，但却出人意料地选择了 | 从一代代眼力过人的先祖那里学来了手艺，}以制弓造箭为生。{他曾为王室效力，不料一根弓弦绷断，割断了一位被寄予厚望的皇室继承人的手指，也断送了他的职业生涯。 | 可惜，战火摧毁了他一向用来采集上好木料的森林。 | 不幸的是，他把弓卖给了小孩，引发了一场可怕的涉箭事故。一番争辩过后，镇里人不再欢迎他。 | 多年来，他始终为别人制作武器，如今他开始好奇，除了木头和弓弦，人生还有些什么。}{%name%决定开辟一条新路。既然没法卖弓，或许可以自己用用看。 | 如今%name%加入了战团，和他的老主顾成了同行。 | 这位不再热衷制弓的前弓匠，射箭的本事能跟造箭的本事一样好吗？}";
	}

	function onChangeAttributes()
	{
		local c = {
			Hitpoints = [
				0,
				0
			],
			Bravery = [
				-5,
				0
			],
			Stamina = [
				-5,
				0
			],
			MeleeSkill = [
				0,
				0
			],
			RangedSkill = [
				10,
				10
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
		r = this.Math.rand(0, 1);

		if (r == 0)
		{
			items.equip(this.new("scripts/items/weapons/hunting_bow"));
		}
		else if (r == 1)
		{
			items.equip(this.new("scripts/items/weapons/short_bow"));
		}

		items.equip(this.new("scripts/items/ammo/quiver_of_arrows"));
		r = this.Math.rand(0, 0);

		if (r == 0)
		{
			items.equip(this.new("scripts/items/armor/apron"));
		}

		r = this.Math.rand(0, 2);

		if (r == 0)
		{
			items.equip(this.new("scripts/items/helmets/feathered_hat"));
		}
	}

});
