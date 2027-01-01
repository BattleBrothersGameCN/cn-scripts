this.beggar_southern_background <- this.inherit("scripts/skills/backgrounds/beggar_background", {
	m = {},
	function create()
	{
		this.beggar_background.create();
		this.m.Faces = this.Const.Faces.SouthernMale;
		this.m.Hairs = this.Const.Hair.UntidyMale;
		this.m.HairColors = this.Const.HairColors.Southern;
		this.m.Beards = this.Const.Beards.SouthernUntidy;
		this.m.Bodies = this.Const.Bodies.SouthernSkinny;
		this.m.BeardChance = 90;
		this.m.Ethnicity = 1;
		this.m.Names = this.Const.Strings.SouthernNames;
	}

	function onBuildDescription()
	{
		return "{一场大火夺走了一切 | 沉迷赌博不能自拔 | 遭人栽赃，只得把全部家当都交给治安官才免了牢狱之灾 | 村庄被烧成白地，成了难民 | 跟兄弟大打出手后被逐出家门 | 既没才能又没野心 | 在地牢里被铁链锁在墙上不知多少年，终于获释 | 为了所谓的灵魂救赎把财产全数交给了邪教 | 强盗敲坏了他的聪明头脑}，{回过神来，%name%已然流落街头， | %name%被迫流落街头，}{为填饱肚子沿街乞讨 | 靠别人的善意苟且偷生 | 时常挨打并开始听天由命 | 把仅有的一点钱用来借酒消愁 | 躲避治安官的驱逐和追捕，在垃圾堆里刨食 | 讨钱的同时还得躲避流氓}。{看起来他是真心想当佣兵，但街头的日子无疑消磨了%name%最好的年华。 | 这么多年过去，到今天他的健康已经受损。 | 像%name%这样的人，别说几年，哪怕只在街上熬几天，连当佣兵这么危险的活计看起来也像是天大的美差。 | 只有诸神知道%name%为了活命都干过些什么。如今站在你面前的只是个瘦弱的人。 | 他一看到你就张开双臂走了过来，说你是他多次一起冒险过的老熟人，不过他这会儿还想不起你的名字。}";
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
			local item = this.new("scripts/items/helmets/oriental/nomad_head_wrap");
			item.setVariant(16);
			items.equip(item);
		}
	}

});
