this.hedge_knight_background <- this.inherit("scripts/skills/backgrounds/character_background", {
	m = {},
	function create()
	{
		this.character_background.create();
		this.m.ID = "background.hedge_knight";
		this.m.Name = "流浪骑士";
		this.m.Icon = "ui/backgrounds/background_33.png";
		this.m.BackgroundDescription = "流浪骑士争强好胜，擅长凭借蛮力和重甲与人单打独斗，但不太擅长与人配合，动作也不够敏捷。";
		this.m.GoodEnding = "%name%这样的人从不缺少出路。这位流浪骑士最终，或者说不可避免地，离开了战团，独自一人行动。与其他许多兄弟不同，他并没有把克朗花在买地或混进贵族圈子上。他买来最好的战马，又花重金请来技艺高超的甲匠。这位巨人般的男子骑马从一场马上骑枪比武赶往下一场，轻松赢得了所有比赛。他至今还坚持如此，你觉得他这辈子会一直比到死。这位流浪骑士压根儿不知道还有什么别的活法。";
		this.m.BadEnding = "流浪骑士%name%最终离开了战团。他游历各地，又玩起了最喜欢的马上骑枪比武，但这其实只是个幌子，他喜欢的是沐浴在把人挑下马的荣耀和飞溅的骑枪碎片里。有一次，他对上了一个可怜的瘦高个王子，当地贵族命令他“放水”，给那王子赢取些声望。然而，这个流浪骑士却用骑枪直接刺穿了那人的脑袋。愤怒之下，那里的领主下令杀死这个流浪骑士。据说赶去他家的一百多名士兵里，只有一半活着回来。";
		this.m.HiringCost = 100;
		this.m.DailyCost = 35;
		this.m.Excluded = [
			"trait.weasel",
			"trait.teamplayer",
			"trait.fear_undead",
			"trait.fear_beasts",
			"trait.fear_greenskins",
			"trait.ailing",
			"trait.swift",
			"trait.clubfooted",
			"trait.irrational",
			"trait.hesitant",
			"trait.loyal",
			"trait.tiny",
			"trait.fragile",
			"trait.clumsy",
			"trait.fainthearted",
			"trait.craven",
			"trait.bleeder",
			"trait.dastard",
			"trait.insecure",
			"trait.asthmatic"
		];
		this.m.ExcludedTalents = [
			this.Const.Attributes.Initiative,
			this.Const.Attributes.RangedSkill
		];
		this.m.Titles = [
			"独狼",
			"狼",
			"猎犬",
			"执钢者",
			"杀手",
			"比武骑士",
			"巨人",
			"大山",
			"强面",
			"亵渎者",
			"骑士杀手",
			"流浪骑士"
		];
		this.m.Faces = this.Const.Faces.AllMale;
		this.m.Hairs = this.Const.Hair.AllMale;
		this.m.HairColors = this.Const.HairColors.Young;
		this.m.Beards = this.Const.Beards.All;
		this.m.Bodies = this.Const.Bodies.Muscular;
		this.m.Level = this.Math.rand(2, 5);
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
		return "{有些人生来就令人畏惧。%name%身高远超六英尺，光是他的身材就足以让人望而生畏。 | %name%的影子足以罩住矮小的人。而当他走过时，只会让他们更显渺小。 | %name%站在人群中就像一只穿着铠甲的熊，惹得许多人忍不住回头再看一眼。 | 多年来，%name%与同样魁梧的兄弟们残酷厮打，落得浑身伤疤，模样骇人。}{这名流浪骑士骑着心爱的马，参加了好几个赛季的马上骑枪比武。不幸的是，一杆长柄武器给他的马开了瓢，令他失去了他的坐骑。 | 这名流浪骑士是个独来独往的佣兵，常年四处漂泊，为那些出价最高的人而战。 | 这名流浪骑士一击砍翻了五个人，其中三个还是自己人。从那以后，各地的军队都不肯再收他。 | 为了杀死一名领主的敌人，这个流浪骑士踢开了一户人家的门，并徒手将他们全部屠杀了。领主拒绝付钱，%name%就把他也杀了。 | 这名流浪骑士有多少个夜晚在清冷的月光下安睡，就有多少个白天在耀眼的阳光下无情杀戮。}{他总是想赚更多的钱，与佣兵为伍正合适。 | 他太过骇人以至于没有人敢长期雇佣他，%name%寻找的是那些在他拿起武器时不会尿裤子的队员。 | 杀腻了比武骑士、领主，还有妇女儿童，%name%觉得干点佣兵的活儿权当度假。 | 战争显然阻碍了%name%的马上骑枪比武生涯。他打算解决这个麻烦。}";
	}

	function onSetAppearance()
	{
		local actor = this.getContainer().getActor();
		local tattoo_body = actor.getSprite("tattoo_body");
		local tattoo_head = actor.getSprite("tattoo_head");

		if (this.Math.rand(1, 100) <= 25)
		{
			local body = actor.getSprite("body");
			tattoo_body.setBrush("scar_02_" + body.getBrush().Name);
			tattoo_body.Visible = true;
		}

		if (this.Math.rand(1, 100) <= 25)
		{
			tattoo_head.setBrush("scar_02_head");
			tattoo_head.Visible = true;
		}
	}

	function updateAppearance()
	{
		local actor = this.getContainer().getActor();
		local tattoo_body = actor.getSprite("tattoo_body");

		if (tattoo_body.HasBrush)
		{
			local body = actor.getSprite("body");
			tattoo_body.setBrush("scar_02_" + body.getBrush().Name);
		}
	}

	function onChangeAttributes()
	{
		local c = {
			Hitpoints = [
				12,
				13
			],
			Bravery = [
				9,
				4
			],
			Stamina = [
				15,
				10
			],
			MeleeSkill = [
				11,
				10
			],
			RangedSkill = [
				0,
				0
			],
			MeleeDefense = [
				6,
				5
			],
			RangedDefense = [
				0,
				0
			],
			Initiative = [
				-14,
				-7
			]
		};
		return c;
	}

	function onAdded()
	{
		this.character_background.onAdded();

		if (this.Math.rand(0, 2) == 2)
		{
			local actor = this.getContainer().getActor();
			actor.setTitle(this.Const.Strings.HedgeKnightTitles[this.Math.rand(0, this.Const.Strings.HedgeKnightTitles.len() - 1)]);
		}
	}

	function onAddEquipment()
	{
		local items = this.getContainer().getActor().getItems();
		local r;

		if (this.Const.DLC.Unhold)
		{
			r = this.Math.rand(0, 2);

			if (r == 0)
			{
				items.equip(this.new("scripts/items/weapons/greataxe"));
			}
			else if (r == 1)
			{
				items.equip(this.new("scripts/items/weapons/greatsword"));
			}
			else if (r == 2)
			{
				items.equip(this.new("scripts/items/weapons/two_handed_flanged_mace"));
			}
		}
		else
		{
			r = this.Math.rand(0, 1);

			if (r == 0)
			{
				items.equip(this.new("scripts/items/weapons/greataxe"));
			}
			else if (r == 1)
			{
				items.equip(this.new("scripts/items/weapons/greatsword"));
			}
		}

		r = this.Math.rand(0, 4);

		if (r == 0)
		{
			items.equip(this.new("scripts/items/armor/mail_hauberk"));
		}
		else if (r == 1)
		{
			items.equip(this.new("scripts/items/armor/basic_mail_shirt"));
		}
		else if (r == 2)
		{
			items.equip(this.new("scripts/items/armor/scale_armor"));
		}
		else if (r == 3)
		{
			items.equip(this.new("scripts/items/armor/reinforced_mail_hauberk"));
		}
		else if (r == 4)
		{
			items.equip(this.new("scripts/items/armor/worn_mail_shirt"));
		}

		r = this.Math.rand(0, 4);

		if (r == 0)
		{
			items.equip(this.new("scripts/items/helmets/nasal_helmet"));
		}
		else if (r == 1)
		{
			items.equip(this.new("scripts/items/helmets/nasal_helmet_with_mail"));
		}
		else if (r == 2)
		{
			items.equip(this.new("scripts/items/helmets/mail_coif"));
		}
		else if (r == 3)
		{
			items.equip(this.new("scripts/items/helmets/bascinet_with_mail"));
		}
		else if (r == 4)
		{
			items.equip(this.new("scripts/items/helmets/closed_flat_top_helmet"));
		}
	}

});
