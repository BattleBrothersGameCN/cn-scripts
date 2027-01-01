this.lose_addiction_event <- this.inherit("scripts/events/event", {
	m = {
		Addict = null,
		Other = null
	},
	function create()
	{
		this.m.ID = "event.lose_addiction";
		this.m.Title = "露营时……";
		this.m.Cooldown = 25.0 * this.World.getTime().SecondsPerDay;
		this.m.Screens.push({
			ID = "A",
			Text = "[img]gfx/ui/events/event_05.png[/img]{%addict%以一种尊敬的姿态，双手放在背后，进入你的帐篷。他问你是否有时间。你点点头，他说他已经摆脱了颤抖和疾病。你问他是什么意思。他把手举到嘴边，手腕一翻，做了个大灌一口的动作。%SPEECH_ON%是那些药剂，长官。我已经没那么馋它们了。我好了。好得很。真的。我又能像原来的我那样上阵了。%SPEECH_OFF%你不完全明白他的意思。你以为大多数人会沉迷于酒精，但是你对此没有意见。无论是什么，看来他已经挺过来了。 | 你发现%addict%正坐在地上看着他的手掌。他用手指沿着掌纹划动。%SPEECH_ON%我听见您来了，长官。%SPEECH_OFF%你点点头，问他在干什么。他微笑着。%SPEECH_ON%感觉好了。感觉就像不再需要那些药剂来放松自己。我想，我又是我自己了。您一声令下，我就能去杀敌，长官，而且脑子清醒，知道自己在干什么，为什么这么干。%SPEECH_OFF%太好了。你不确定这是什么意思，但祝他好运，希望他能一直保持这种状态。}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "能做回自己，干得好。",
					function getResult( _event )
					{
						return 0;
					}

				}
			],
			function start( _event )
			{
				this.Characters.push(_event.m.Addict.getImagePath());
				local trait = _event.m.Addict.getSkills().getSkillByID("trait.addict");
				this.List.push({
					id = 10,
					icon = trait.getIcon(),
					text = _event.m.Addict.getName() + "不再药物成瘾"
				});
				_event.m.Addict.getSkills().remove(trait);
			}

		});
	}

	function onUpdateScore()
	{
		if (!this.Const.DLC.Unhold)
		{
			return;
		}

		local brothers = this.World.getPlayerRoster().getAll();

		if (brothers.len() < 2)
		{
			return;
		}

		local candidates_addict = [];
		local candidates_other = [];

		foreach( bro in brothers )
		{
			if (bro.getSkills().hasSkill("trait.player"))
			{
				continue;
			}

			if (bro.getFlags().get("PotionLastUsed") >= 14.0 * this.World.getTime().SecondsPerDay && bro.getSkills().hasSkill("trait.addict"))
			{
				candidates_addict.push(bro);
			}
			else
			{
				candidates_other.push(bro);
			}
		}

		if (candidates_addict.len() == 0 || candidates_other.len() == 0)
		{
			return;
		}

		this.m.Addict = candidates_addict[this.Math.rand(0, candidates_addict.len() - 1)];
		this.m.Other = candidates_other[this.Math.rand(0, candidates_other.len() - 1)];
		this.m.Score = 5 + candidates_addict.len();
	}

	function onPrepare()
	{
	}

	function onPrepareVariables( _vars )
	{
		_vars.push([
			"addict",
			this.m.Addict.getName()
		]);
		_vars.push([
			"other",
			this.m.Other.getName()
		]);
	}

	function onClear()
	{
		this.m.Addict = null;
		this.m.Other = null;
	}

});
