this.sickness_event <- this.inherit("scripts/events/event", {
	m = {
		SomeGuy = null
	},
	function create()
	{
		this.m.ID = "event.sickness";
		this.m.Title = "在途中……";
		this.m.Cooldown = 21.0 * this.World.getTime().SecondsPerDay;
		this.m.Screens.push({
			ID = "A",
			Text = "[img]gfx/ui/events/event_09.png[/img] {沼泽紧紧拖住你的每一步，如此希望你停留在这。 当你的靴子陷入泥潭时，%someguy% 转过身来，突然呕吐起来，把他的早餐吐进了泥潭。 你转过身去，看见远处的另一个兄弟弯着腰，从他嘴里吐出一大团东西，看得你也一阵反胃，好不容易才忍住。越来越多人开始干呕，%companyname% 上下叫苦不迭。 这确实不是人待的地方。 | 沼泽里明明到处都是恶心的活物，闻着却满是熏人的死臭。疑似有毒的雾气从一潭死水上翻腾而起，熏得你眼睛和喉咙火辣辣的，连食物都染上了怪味。 有什么肮脏的东西敢住在这里？ 你看到蟾蜍，蛇和小动物，它们在出生的时候显然被魔鬼碰过。 %companyname% 的队员纷纷病倒了。恐怕只有最强壮的人肠胃才受得住，其他人早就吐个不停，眼前甚至出现了幻觉。}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "该死的地方！",
					function getResult( _event )
					{
						return 0;
					}

				}
			],
			function start( _event )
			{
				this.List = _event.giveSicknessEffect();
			}

		});
		this.m.Screens.push({
			ID = "B",
			Text = "[img]gfx/ui/events/event_08.png[/img] 你呼出的气在眼前凝成一团团灰雾。这份苦头是慢慢找上门来的。先是零星的雪花，再是从古老冰川吹来的寒风。你一脚深陷进松软的白雪里，然后你就知道接下来的旅程将是对耐力的考验。\n\n你想知道生活在这些地方的古代人是怎么做到的。 他们围坐在营火旁，天地万物都与他们为敌。坐在黑暗中，任冰雪纷飞。坐在与世隔绝的孤寂中。他们生在这里，诀窍一定就在这儿。无知便足以取暖。只有没见过更好日子的人，才能在这种地方活下去。\n\n%companyname% 的人踉踉跄跄地跌倒了，再也不能像以前那样迅速爬起来。 一些人开始咳嗽，还有一些人看起来已经要筋疲力尽了。 只有最强壮的人才能毫无困难地坚持下去。 这些人肯定与这片可怕土地的祖先有关系。",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "该死的地方！",
					function getResult( _event )
					{
						return 0;
					}

				}
			],
			function start( _event )
			{
				this.List = _event.giveSicknessEffect();
			}

		});
	}

	function giveSicknessEffect()
	{
		local brothers = this.World.getPlayerRoster().getAll();
		local result = [];
		local lowestChance = 9000;
		local lowestBro;
		local applied = false;

		foreach( bro in brothers )
		{
			if (bro.getSkills().hasSkill("effects.sickness"))
			{
				continue;
			}

			local chance = bro.getHitpoints() + 20;

			if (bro.getSkills().hasSkill("trait.strong"))
			{
				chance = chance + 20;
			}

			if (bro.getSkills().hasSkill("trait.tough"))
			{
				chance = chance + 20;
			}

			if (bro.getSkills().hasSkill("trait.lucky"))
			{
				chance = chance + 20;
			}

			if (this.m.SomeGuy.getID() != bro.getID() && this.Math.rand(1, 100) < chance)
			{
				if (chance < lowestChance)
				{
					lowestChance = chance;
					lowestBro = bro;
				}

				continue;
			}

			applied = true;
			local effect = this.new("scripts/skills/injury/sickness_injury");
			bro.getSkills().add(effect);
			result.push({
				id = 10,
				icon = effect.getIcon(),
				text = bro.getName() + "生病了"
			});
		}

		if (!applied && lowestBro != null)
		{
			local effect = this.new("scripts/skills/injury/sickness_injury");
			lowestBro.getSkills().add(effect);
			result.push({
				id = 10,
				icon = effect.getIcon(),
				text = lowestBro.getName() + "生病了"
			});
		}

		return result;
	}

	function onUpdateScore()
	{
		if (this.World.Retinue.hasFollower("follower.scout"))
		{
			return;
		}

		local currentTile = this.World.State.getPlayer().getTile();

		if (currentTile.Type != this.Const.World.TerrainType.Swamp && currentTile.Type != this.Const.World.TerrainType.Snow && currentTile.Type != this.Const.World.TerrainType.SnowyForest)
		{
			return;
		}

		local towns = this.World.EntityManager.getSettlements();
		local playerTile = this.World.State.getPlayer().getTile();

		foreach( t in towns )
		{
			if (t.getTile().getDistanceTo(playerTile) <= 4)
			{
				return;
			}
		}

		local brothers = this.World.getPlayerRoster().getAll();
		this.m.SomeGuy = brothers[this.Math.rand(0, brothers.len() - 1)];
		this.m.Score = 10;
	}

	function onPrepare()
	{
	}

	function onPrepareVariables( _vars )
	{
		_vars.push([
			"someguy",
			this.m.SomeGuy.getName()
		]);
	}

	function onDetermineStartScreen()
	{
		local currentTile = this.World.State.getPlayer().getTile();

		if (currentTile.Type == this.Const.World.TerrainType.Swamp)
		{
			return "A";
		}
		else if (currentTile.Type == this.Const.World.TerrainType.Snow || currentTile.Type == this.Const.World.TerrainType.SnowyForest)
		{
			return "B";
		}
	}

	function onClear()
	{
		this.m.SomeGuy = null;
	}

});
