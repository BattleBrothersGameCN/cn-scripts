this.miller_background <- this.inherit("scripts/skills/backgrounds/character_background", {
	m = {},
	function create()
	{
		this.character_background.create();
		this.m.ID = "background.miller";
		this.m.Name = "碾磨工";
		this.m.Icon = "ui/backgrounds/background_05.png";
		this.m.BackgroundDescription = "碾磨工习惯于体力劳动。";
		this.m.GoodEnding = "%name%这个曾经的碾磨工在%companyname%待了一段时间，攒够了克朗开了自己的面包店。你最后听到的消息是他的剑形甜点在贵族中很受欢迎，他卖甜点赚的钱比他在战团赚的钱还多。";
		this.m.BadEnding = "随着%companyname%陷入困境，碾磨工%name%觉得还是趁自己两条腿能走路时赶紧离开为妙。他帮助一位贵族测试了一种利用骡子和水车联动磨粮的新方法。不幸的是，“帮忙”的结果是他掉进了装置里，被残酷地压死了。";
		this.m.HiringCost = 65;
		this.m.DailyCost = 7;
		this.m.Excluded = [
			"trait.fear_undead",
			"trait.hate_undead",
			"trait.bright",
			"trait.cocky",
			"trait.quick",
			"trait.fragile",
			"trait.greedy",
			"trait.sure_footing",
			"trait.deathwish",
			"trait.dexterous",
			"trait.bloodthirsty"
		];
		this.m.Titles = [
			"碾磨工"
		];
		this.m.Faces = this.Const.Faces.AllMale;
		this.m.Hairs = this.Const.Hair.CommonMale;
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
		return "{%name%总觉得当碾磨工的日子缺了点什么，可繁重的活计让他无暇作长远打算。 | 延续家族传统，%name%从父亲那里学到了碾磨的手艺。 | 虽然只是一个普通的碾磨工，%name%却总是梦想着走出去，到外面的世界去，带着故事和装满克朗的口袋回家。 | 作为一个单纯的人，%name%不介意每天在磨坊里辛苦工作。 | %name%总是比别人更有野心。虽然他的兄弟满足于经营家族的磨坊，但他无法摆脱他注定投身更大事业的感觉。}{一天晚上他被一声响雷惊醒。冲到屋外，%name%意识到他的磨坊被雷击点燃了。 | 当他抓到他的未婚妻和另一个男人上床时，他勃然大怒，狠狠地揍了他们两个。他的拳头打得淤青，周围的人冲着他大喊大叫，他却只觉得心口空落落的。他如在梦中，匆匆收拾了行李就此离去，一去不返。 | 人们在树林里发现了他年轻可爱的妻子，早已被野兽撕成了碎片。他一句话也没说。他默默地收拾好自己的东西，动身去外面的世界闯荡，去遥远的地方开始新的生活。 | 在%townname%的酒馆里听了一个流浪骑士的荒诞故事后，他浮想联翩，想象着外面的世界有多少种可能在等着他。 | 一场旱灾让磨坊的生意冷清了下来。当%name%无力偿还债务时，他的生命受到了无情讨债人的威胁。他必须消失。}{想起堂兄%randomname%当佣兵混得不错，%name%决定也去试试。 | 寻找出路时，他遇到了一名替战团招兵的人，对方向他许诺，入伙便能名利双收。 | 虽然%name%对战斗一无所知，但他被冒险的承诺深深吸引，渴望加入一支佣兵战团。 | 不知是因为别无选择还是出于自愿，%name%现在站在你们面前，准备宣誓效忠。}";
	}

	function onChangeAttributes()
	{
		local c = {
			Hitpoints = [
				3,
				0
			],
			Bravery = [
				0,
				0
			],
			Stamina = [
				8,
				5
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

		r = this.Math.rand(0, 0);

		if (r == 0)
		{
			local item = this.new("scripts/items/armor/linen_tunic");
			item.setVariant(this.Math.rand(6, 7));
			items.equip(item);
		}
	}

});
