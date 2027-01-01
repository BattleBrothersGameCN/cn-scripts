this.bastard_background <- this.inherit("scripts/skills/backgrounds/character_background", {
	m = {},
	function create()
	{
		this.character_background.create();
		this.m.ID = "background.bastard";
		this.m.Name = "私生子";
		this.m.Icon = "ui/backgrounds/background_37.png";
		this.m.BackgroundDescription = "私生子往往从格斗训练中受益良多";
		this.m.GoodEnding = "{%name%是个不顾家的贵族的私生子。他离开了%companyname%，试图自立门户。据你最近听到的消息，他已经成功地获得了一块好土地，并在上面建起了一座简陋的石头城堡。虽然他取得了成功，但是他仍然对他的家庭心怀怨恨。 | 作为贵族的私生子，%name%总有一种自己并不属于这个世界的感觉。但%companyname%赋予了他可以称之为家庭的兄弟情谊。据你所知，他至今仍然在为这个战团战斗着。}";
		this.m.BadEnding = "像%name%这样的私生子通常在这个世界上走不远。身处贵族圈子，他们备受厌恶。平民也恨他们，因为平民不懂贵族间的权力斗争，没看出私生子的处境其实比任何贵族都更接近自己。在你离开战团后不久，你听说%name%去世了。据说，一位年轻而残酷的领主接管了他的家族，并将这名私生子视为他王位的威胁。尽管这名私生子不再想跟那种生活有任何牵连，但事情还是找上了他。他在一张旅店的床上被刺杀，在睡梦中被割开了喉咙。";
		this.m.HiringCost = 110;
		this.m.DailyCost = 14;
		this.m.Excluded = [
			"trait.teamplayer",
			"trait.ailing",
			"trait.clumsy",
			"trait.fat",
			"trait.tiny",
			"trait.hesitant",
			"trait.bleeder",
			"trait.dastard",
			"trait.asthmatic"
		];
		this.m.Faces = this.Const.Faces.AllMale;
		this.m.Hairs = this.Const.Hair.TidyMale;
		this.m.HairColors = this.Const.HairColors.Young;
		this.m.Beards = this.Const.Beards.Tidy;
		this.m.Bodies = this.Const.Bodies.Muscular;
		this.m.Level = this.Math.rand(1, 3);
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
		return "{%name%出生时战事正酣，出生地远离父亲的家乡。 | %name%的母亲来自%randomtown%的一家酒馆。这太奇怪了，因为他的父亲是%townname%的一位已婚的王室成员。 | 由于妻子被女巫诅咒，%name%的父亲把自己交给了另一个女人来“延续”血脉。 | 国王离开太久，身为王后的母亲实在难抵当地一个仆人的诱惑，于是有了%name%。 | %name%是在劫匪洗劫他父母的城堡九个月后出生的。}{私生子的生活并不容易：他总被那些心怀嫉妒、与他同父或同母的兄弟纠缠。 | 就像某些得了麻风病的贵族一样，这个私生子被隔离在公众视线之外。 | 谢天谢地，%name%一生中大部分时间都不知道自己是个私生子。 | %name%一出生就饱受争议，直到当地一位神谕祭司的预言才使他免于被遗弃。 | 作为贵族私生子，只要他保持低调，淡化他不被欢迎的身份，生活就还能过得相当不错。 | 陌生人和家人的仇视磨砺了这个私生子，使他有勇气面对日后离开王室庇护的艰辛。}{%name%不甘心自己的命运，竟发动政变想夺取王位。政变很快就失败了，如今境内所有宫廷都将他拒之门外。 | 一个跟他同父或同母的兄弟拿石头砸他，%name%便一剑把对方捅了个对穿，事后也没怎么后悔。他把责任推给了一个仆人，但很快就离开了他的王室住所。 | %name%的父亲试图给他伪造出合法子嗣的身份，但是一次贵族联姻的失败以及不当行为的丑闻使得这一计划难以为继。现在这个私生子已经自由地漫游于这片土地上，摆脱了争议的束缚。 | 作为长子，%name%成为了婚生弟弟们的攻击目标。离开那种充斥着政治和暗箭伤人的生活是自然的选择。 | 自从被人撞见与同父或同母的姐妹同床共枕，%name%背负的丑闻就多得让他再也无法留在宫廷之中。 | 厌倦了王室出行的繁文缛节后，%name%只希望加入一群不在意血统和合法性的人。 | 当一个刺客在他父亲的酒里下毒后，%name%很快就被认为是谋杀的罪魁祸首。逃离愤怒的暴民只是一段更刺激的全新生活的开始。 | 虽然%name%的父亲非常爱他，但他知道宫廷里并不安全。他把儿子送走，让他自己去闯出一片天地。}";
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
				-5
			],
			Stamina = [
				0,
				0
			],
			MeleeSkill = [
				5,
				10
			],
			RangedSkill = [
				0,
				0
			],
			MeleeDefense = [
				-5,
				5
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

	function onAdded()
	{
		this.character_background.onAdded();

		if (this.Math.rand(0, 4) == 4)
		{
			local actor = this.getContainer().getActor();
			actor.setTitle(this.Const.Strings.BastardTitles[this.Math.rand(0, this.Const.Strings.BastardTitles.len() - 1)]);
		}
	}

	function onAddEquipment()
	{
		local items = this.getContainer().getActor().getItems();
		local r;
		r = this.Math.rand(0, 2);

		if (r == 0)
		{
			items.equip(this.new("scripts/items/weapons/falchion"));
		}
		else if (r == 1)
		{
			items.equip(this.new("scripts/items/weapons/shortsword"));
		}
		else if (r == 2)
		{
			items.equip(this.new("scripts/items/weapons/hand_axe"));
		}

		r = this.Math.rand(0, 1);

		if (r == 0)
		{
			items.equip(this.new("scripts/items/shields/wooden_shield"));
		}

		r = this.Math.rand(0, 3);

		if (r == 0)
		{
			items.equip(this.new("scripts/items/armor/padded_leather"));
		}
		else if (r == 1)
		{
			items.equip(this.new("scripts/items/armor/ragged_surcoat"));
		}
		else if (r == 2)
		{
			items.equip(this.new("scripts/items/armor/basic_mail_shirt"));
		}
		else if (r == 3)
		{
			items.equip(this.new("scripts/items/armor/padded_surcoat"));
		}

		r = this.Math.rand(0, 3);

		if (r == 0)
		{
			items.equip(this.new("scripts/items/helmets/nasal_helmet"));
		}
		else if (r == 1)
		{
			items.equip(this.new("scripts/items/helmets/padded_nasal_helmet"));
		}
		else if (r == 2)
		{
			items.equip(this.new("scripts/items/helmets/hood"));
		}
	}

});
