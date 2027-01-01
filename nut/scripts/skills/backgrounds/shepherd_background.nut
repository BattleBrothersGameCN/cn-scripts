this.shepherd_background <- this.inherit("scripts/skills/backgrounds/character_background", {
	m = {},
	function create()
	{
		this.character_background.create();
		this.m.ID = "background.shepherd";
		this.m.Name = "牧羊人";
		this.m.Icon = "ui/backgrounds/background_44.png";
		this.m.BackgroundDescription = "牧羊人习惯于体力劳动，并以用投石索击退偶尔出现的狼出名。";
		this.m.GoodEnding = "像%name%这样加入佣兵战团的牧羊人是十分不寻常的，但他证明了自己是一个出色的战士。随着伤病不断增多，他最终选择退役，拄着手杖回到牧场放羊，直到最后的平静日子。";
		this.m.BadEnding = "你认为一个牧羊人在雇佣军的队伍中会格格不入，而最终%name%也认同了这一点。你离开%companyname%后不久，他也走了，据你最后听到的消息，他又回到了放羊的生活中。虽然大多数人在离开战团时情绪低落，但%name%身上的伤却没妨碍他安稳度日，整天看着一群白绒绒的小家伙，顶多跟一场噩梦一样危险。";
		this.m.HiringCost = 60;
		this.m.DailyCost = 6;
		this.m.Excluded = [
			"trait.hate_undead",
			"trait.impatient",
			"trait.iron_jaw",
			"trait.athletic",
			"trait.deathwish",
			"trait.sure_footing",
			"trait.disloyal",
			"trait.greedy",
			"trait.drunkard",
			"trait.fearless",
			"trait.brave",
			"trait.iron_lungs",
			"trait.strong",
			"trait.tough",
			"trait.cocky",
			"trait.brute",
			"trait.bloodthirsty"
		];
		this.m.Titles = [
			"牧羊人",
			"谦卑者",
			"平和者",
			"山羊人",
			"蹄心",
			"羊"
		];
		this.m.Faces = this.Const.Faces.AllMale;
		this.m.Hairs = this.Const.Hair.CommonMale;
		this.m.HairColors = this.Const.HairColors.All;
		this.m.Beards = this.Const.Beards.All;
		this.m.Bodies = this.Const.Bodies.Skinny;
		this.m.IsOffendedByViolence = true;
		this.m.IsLowborn = true;
	}

	function onBuildDescription()
	{
		return "{%name%只是个普通小镇来的普通牧羊人，多年来一直在照看羊群。 | 像%townname%这样可爱的地方配得上%name%这样可爱的牧羊人。 | %name%在埋葬父亲的那天继承了他的羊群。 | 小时候，%name%偶然发现了一个死去的牧羊人和他身边无精打采的羊群。男孩拿起牧羊人的手杖，接替了他的工作，干了许多年。 | %name%辨色还不如狗，最喜欢跟不挑颜色的绵羊待在一块儿。 | 当%name%从塔上坠落时，一群绵羊托住了他。他发誓要当这片土地上最能护羊周全的牧羊人，来报答它们的牺牲。 | %name%把绵羊从一个镇带到另一个镇，把它们的毛卖给裁缝，皮卖给制革匠，从中获利。 | 放羊是%name%能找到的最容易的工作。 | %name%和他照看的绵羊一样无害，通过放羊在残酷的世界中寻找宁静。 | %name%从来没有在人类中找到过好伙伴，他更喜欢绵羊的忧郁智慧。 | 从小被霸凌的%name%在放羊的过程中找到了安宁。 | %name%生活中顽皮而温顺的绵羊让他在原本艰苦的成长环境中得到了平静和安宁。 | %name%曾经被误认为是{先知 | 新的救世主}，他躲去当了牧羊人，这才摆脱了{成群的信徒 | 愤怒的审判官}。 | 整天看着{绵羊 | 白色的羊毛团}吃草听起来就无聊，但对%name%来说却是一种极乐。 | %name%被一场放羊比赛吸引住了，把放羊当成一项竞争激烈的职业。 | %name%一直是一个温柔善良的男孩，对于他这样的人而言，放羊还挺合适的。 | 在逃离虐待他的{母亲 | 父亲 | 姐妹 | 兄弟 | 叔叔 | 阿姨}后，%name%通过当牧羊人得到了宁静。}{他卷入了诸神信徒和邪教徒之间的纷争。双方既要找替罪羊，又要找祭品，结果倒霉的是他的羊群。 | 有一次他用手杖击退了{强盗 | 狼群}，牧羊人想知道，他的身体是不是比他想象的更有力。 | 随着时间的推移，这个人觉得{自己似乎已经不适合这行了。 | 好像他的心思不在这上面了。}{他伤心地告别了这行， | 他挂起牧杖，}去找别的工作。 | 他觉得自己仿佛看到了世界的美丽，却没有完全体会到，于是他决定放弃牧羊。 | 当庞大、毛茸茸的野兽屠杀他的羊群时，牧羊人只能寻求复仇。 | 不幸的是，这个人唯一的同伴，一只牧羊犬，被{强盗 | 兽人 | 狼群}杀死了，使得这个平和的人寻求复仇。 | 中了放高利贷者的圈套后，牧羊人突然急需一大笔钱，哪怕卖光羊群也远远不够。 | 然而，生活的孤独最终让这个牧羊人难以承受。 | 日日夜夜的长期独处逐渐耗损着牧羊人，对任何人来说都一样。 | 但他无法摆脱父亲对他男子气概的期许，有一天他放下手杖，去寻找一份更有男子气概的职业。 | 但有一天，他一边织毛衣一边放羊，结果领着羊群走到了崖边，害得羊一只不剩全跌了下去。 | 但是在一个雨天下午，又一声“咩”让他彻底受够了：他必须做点什么，而不是整天盯着羊看。 | 一天早晨，他醒来时满身是羊血、羊内脏和满是羊内脏的血淋淋的羊毛。狼群在远处欢快地嚎叫着。看来，那晚他数羊数过了头，一不小心就睡着了。 | 不幸的是，关于他在他的羊群中私下做的事情的谣言太令人尴尬了，他不得不另寻一片水草更丰美、人也更宽容的牧场。 | 不幸的是，沉溺于暴力的强盗偶然发现了他的羊群。贝茜、小艾达，甚至刚出生的山羊戈特齐格都遭到了惨绝人寰的屠戮。}{在进城思索事情时，%name%偶然看到了一份招募雇佣军的通告。既然没有什么好失去的，他准备签约。 | 这片土地容不下一个平和的牧羊人。是时候开始新的生活了。 | %name%颈下挂着一只被血锈蚀的小铃铛。它是往日生活的遗物，或许也预示着新生活的开始。 | 他发誓还能听到羊群的咩咩叫。出于某种原因，这话实在让你对他的身手没什么信心。 | 他性子再平和，没了羊群也会不知所措。 | 虽然他算不上战士，但他知道如何保持队形紧凑。 | %name%对星星的认识出奇地好，他能在黑暗中定位声音，就像盲犬嗅出食物一样。 | 长途跋涉使%name%拥有了结实的腿，但他战斗经验最多也就是用用棍子。 | 世界通常不会需要牧羊人来拯救，但当前这个世界实在太需要帮助了。 | 看着牧羊人，你不禁会想：到底是多糟糕的事，才会让这样的人都站在了这里。 | %name%把几乎所有武器都当成拐杖来用，还有个敲别人腿催他们快走的坏习惯。 | 见惯了那些一心喊打喊杀的佣兵，%name%的谦逊倒让人松了口气。 | %name%看起来连一只苍蝇都不会伤害，可只要你好好操练他，他能伤到的就远不止苍蝇了。 | %name%不像其他佣兵那样有杀人的信念，但他和其他人一样，可以被训练成为一个优秀的战士。 | %companyname%的有些人比绵羊也强不了多少。也许%name%还是在这里有一席之地的。}";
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
				5
			],
			MeleeSkill = [
				0,
				0
			],
			RangedSkill = [
				5,
				7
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

		if (this.Const.DLC.Wildmen)
		{
			if (this.Math.rand(1, 100) <= 66)
			{
				items.equip(this.new("scripts/items/weapons/staff_sling"));
			}
		}

		r = this.Math.rand(0, 2);

		if (r == 0)
		{
			local item = this.new("scripts/items/armor/linen_tunic");
			item.setVariant(this.Math.rand(6, 7));
			items.equip(item);
		}
		else if (r == 1)
		{
			items.equip(this.new("scripts/items/armor/sackcloth"));
		}
		else if (r == 2)
		{
			items.equip(this.new("scripts/items/armor/leather_tunic"));
		}

		r = this.Math.rand(0, 0);

		if (r == 0)
		{
			items.equip(this.new("scripts/items/helmets/straw_hat"));
		}
	}

});
