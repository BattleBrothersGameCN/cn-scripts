this.wound_gets_infected_event <- this.inherit("scripts/events/event", {
	m = {
		Injured = null,
		Other = null,
		WoundName = ""
	},
	function create()
	{
		this.m.ID = "event.wound_gets_infected";
		this.m.Title = "露营时……";
		this.m.Cooldown = 21.0 * this.World.getTime().SecondsPerDay;
		this.m.Screens.push({
			ID = "A",
			Text = "[img]gfx/ui/events/event_34.png[/img]{你发现 %woundedbrother% 昏倒在草地上，身旁却没有能把人灌倒的蜂蜜酒或麦酒。 你蹲下来，看见他两眼无神，对你的问话毫无反应。 他的胸口起伏不定，呼吸不匀。 你揭开他 %wound% 处的敷料，露出病恹恹的绿色皮肉。 | %woundedbrother% 正和其他人说笑，忽然两眼一翻，倒了下去。 其余的人看见了，都去帮他急救。%SPEECH_ON%先生，他的伤口在溃烂。%SPEECH_OFF%他 %wound% 周围的肉已烂成一团，盖满死皮，感染的部位泛着一跳一跳的翠绿色，眼看就要脱落。 | %woundedbrother% 的 %wound% 感染了。伤口周围的肉已经发黑，还有颜色的地方也泛着绿色，都是非常糟糕的迹象。 | 感染已经侵入 %woundedbrother% 的 %wound%。谁也说不准他能不能活下来，但无论如何，他都会有一段时间状态不佳。 | 你发现 %woundedbrother% 靠在一棵树上。他在发抖，口水从嘴边流出来。%SPEECH_ON%我很好，先生。我的 %wound% 只是…有点感染。给我时间，我会好起来的。%SPEECH_OFF%你抿了抿嘴唇。也许他自己就会好起来，可要是没人照料，他恐怕很难再上阵。 | %woundedbrother% 已经不适合上阵了。 他的伤口被感染了。 如果不立即治疗，他可能需要一段时间才能恢复战斗状态。 | %woundedbrother% 踉踉跄跄地走进你的帐篷。他朝臂弯咳嗽了几声，嘴唇和臂弯之间牵出一丝唾液。%SPEECH_ON%啊，糟糕，对不起，先生。 我，呃，我想我有点不舒服。%SPEECH_OFF%瞄他一眼，你就知道他的伤口已经感染了。 他也许还能战斗，但你不该冒险，应该等他好起来。 | 当队伍围着篝火吃饭的时候，%woundedbrother% 突然呕吐了起来。 你看他的额头上全是汗，眼睛有点茫然。%otherbrother% 摇了摇头。%SPEECH_ON%先生，他的伤口被感染了。%SPEECH_OFF%受伤的兄弟向后倒进草丛，手臂在空中挥舞。%SPEECH_ON%我没事，你们这帮蠢货。 我一个挑你们一群。%SPEECH_OFF%他握紧双拳来回挥了几下，便沉沉睡去。看来，他有好一阵子上不了战场了。 | 上战场总得付出代价。有时受了伤当场没死，伤势却会回头来索命。%woundedbrother% 就是如此，伤口的感染已经扩散至全身。他病得很重，不到万不得已，别让他上阵。 | 每次战斗，都会面临死亡的危险。 每次受伤，都有感染的危险。%woundedbrother% 的伤口已经感染了，没准很快就会要了他的命。 他的伤口已经发黑，没发黑的地方也泛着绿色。 他能走路，但在他康复之前，不该靠近前线。 | 一个人可能在可怕的创伤中幸存，但这只会引发另一场与感染的战斗。%woundedbrother% 的伤势越来越严重，可能需要时间才能痊愈。 除非绝对必要，否则他不应出现在前线。 | %woundedbrother% 的伤势越来越严重，可能感染了。一些人建议用蛆帮助清除感染，而另一些人暗示截肢等更激进的措施。在你看来，只需要给它一点时间。不过，在他康复之前，最好别让这名雇佣兵上阵。}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "{希望你能挺过来。 | 你的伤口看上去不太妙啊。 | 你还是去休息一下吧，%woundedbrothershort%。}",
					function getResult( _event )
					{
						return 0;
					}

				}
			],
			function start( _event )
			{
				this.Characters.push(_event.m.Injured.getImagePath());
				local injury = _event.m.Injured.addInjury([
					{
						ID = "injury.infection",
						Threshold = 0.25,
						Script = "injury/infected_wound_injury"
					}
				]);
				this.List = [
					{
						id = 10,
						icon = injury.getIcon(),
						text = _event.m.Injured.getName() + " 遭受 " + injury.getNameOnly()
					}
				];
			}

		});
	}

	function onUpdateScore()
	{
		local brothers = this.World.getPlayerRoster().getAll();

		if (brothers.len() < 2)
		{
			return;
		}

		local candidates = [];

		foreach( bro in brothers )
		{
			local injuries = bro.getSkills().query(this.Const.SkillType.TemporaryInjury);
			local next = false;

			foreach( inj in injuries )
			{
				if (inj.getID() == "injury.infection")
				{
					next = true;
					break;
				}
			}

			if (next)
			{
				continue;
			}

			foreach( inj in injuries )
			{
				if (!inj.isTreated() && inj.getInfectionChance() != 0)
				{
					candidates.push(bro);
				}
			}
		}

		if (candidates.len() == 0)
		{
			return;
		}

		this.m.Injured = candidates[this.Math.rand(0, candidates.len() - 1)];

		do
		{
			this.m.Other = brothers[this.Math.rand(0, brothers.len() - 1)];
		}
		while (this.m.Other.getID() == this.m.Injured.getID());

		this.m.Score = candidates.len() * 7;
	}

	function onPrepare()
	{
		local injuries = this.m.Injured.getSkills().query(this.Const.SkillType.TemporaryInjury);
		local wound;
		local highest = -1.0;

		foreach( inj in injuries )
		{
			if (!inj.isTreated() && inj.getInfectionChance() > highest)
			{
				wound = inj;
				highest = inj.getInfectionChance();
			}
		}

		this.m.WoundName = wound.getNameOnly().tolower();
	}

	function onPrepareVariables( _vars )
	{
		_vars.push([
			"wound",
			this.m.WoundName
		]);
		_vars.push([
			"woundedbrother",
			this.m.Injured.getName()
		]);
		_vars.push([
			"woundedbrothershort",
			this.m.Injured.getNameOnly()
		]);
		_vars.push([
			"otherbrother",
			this.m.Other.getName()
		]);
	}

	function onClear()
	{
		this.m.Injured = null;
		this.m.Other = null;
		this.m.WoundName = "";
	}

});
