this.servant_southern_background <- this.inherit("scripts/skills/backgrounds/servant_background", {
	m = {},
	function create()
	{
		this.servant_background.create();
		this.m.Bodies = this.Const.Bodies.SouthernThick;
		this.m.Faces = this.Const.Faces.SouthernMale;
		this.m.Hairs = this.Const.Hair.SouthernMale;
		this.m.HairColors = this.Const.HairColors.Southern;
		this.m.Beards = this.Const.Beards.Southern;
		this.m.Ethnicity = 1;
		this.m.Excluded = [
			"trait.superstitious",
			"trait.huge",
			"trait.hate_undead",
			"trait.hate_greenskins",
			"trait.hate_beasts",
			"trait.impatient",
			"trait.iron_jaw",
			"trait.brute",
			"trait.athletic",
			"trait.strong",
			"trait.disloyal",
			"trait.fat",
			"trait.brave",
			"trait.fearless",
			"trait.optimist",
			"trait.cocky",
			"trait.bright",
			"trait.determined",
			"trait.greedy",
			"trait.sure_footing",
			"trait.bloodthirsty"
		];
		this.m.Names = this.Const.Strings.SouthernNames;
		this.m.LastNames = this.Const.Strings.SouthernNamesLast;
	}

	function onBuildDescription()
	{
		return "{生活何其艰辛。而有些人尤其艰辛。 | 一些人可以从高位坠落。而另一些人则无处可坠，他们生来就处于底层。 | 如果投胎就像掷骰子，那么有些人可能是傻瓜，选择做人而不是做老鼠。}%name%{曾是一个颓废维齐尔的仆人。 | 曾在一户虐待仆人的人家干活，那家的孩子还爱玩火。 | 被游牧民绑架，被迫满足他们的每一项要求。一项。都不能少。 | 没日没夜地给一群看星星看昏了头的疯子干活。}他很少看错自己在这世上的地位。然而，有一天，他的主人{将他殴打至昏迷。他醒来时，发现自己躺在一位好心医生的床上。医生不肯把他交还给那些“雇主”，让%name%自由离去，又告诉他的主人们，说他已经死了。 | 二话没说就放他自由了。%name%顾不上那些繁文缛节，赶紧走人。 | 邀请他参加一个聚会。他以为自己是客人，所以穿上了他最好的衣服 —— 一件袖口缝了边的衬衫和一条宽松的灯笼裤，藏住了他的瘦骨嶙峋。不幸的是，他只是聚会中的一个节目 —— 他们给了他一面木盾和一把剑，把他和一头鬣狗扔进一个竞技场，一边看着这场惨烈的厮杀，一边下注打赌。他勉强活过了这场“庆典”。}{%name%从此发誓再也不“侍奉”任何人。 | 这个人，虽然已经摆脱了杂役工作，却仍然承受漫长的苦日子带来的巨大羞辱和痛苦。}";
	}

	function onAddEquipment()
	{
		local items = this.getContainer().getActor().getItems();
		local r;
		r = this.Math.rand(0, 1);

		if (r == 0)
		{
			items.equip(this.new("scripts/items/armor/sackcloth"));
		}
		else if (r == 1)
		{
			items.equip(this.new("scripts/items/armor/oriental/cloth_sash"));
		}
	}

});
