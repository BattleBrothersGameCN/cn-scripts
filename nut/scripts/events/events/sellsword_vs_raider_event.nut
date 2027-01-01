this.sellsword_vs_raider_event <- this.inherit("scripts/events/event", {
	m = {
		Sellsword = null,
		Raider = null
	},
	function create()
	{
		this.m.ID = "event.sellsword_vs_raider";
		this.m.Title = "露营时……";
		this.m.Cooldown = 45.0 * this.World.getTime().SecondsPerDay;
		this.m.Screens.push({
			ID = "A",
			Text = "[img]gfx/ui/events/event_82.png[/img]掠夺者 %raider% 正在篝火旁磨刀。他讲起从前劫掠海岸、满载而归的日子，磨得雪亮的刀刃映出他歪嘴的笑容。佣兵 %sellsword% 听了一会儿，笑着站起身来。%SPEECH_ON%噢，小伙子，你讲的故事真不错。 听听我的吧。我靠杀人糊口，不管是在他们家里还是在战场上，杀的好歹都是成年男人。你们呢，坐着船四处游荡，等男人们一走就蹿上海滩，踢小男孩，强奸姑娘，从老修士那里偷东西。 你没什么好吹嘘的，掠夺者。%SPEECH_OFF%%raider% 放下他的利刃。%SPEECH_ON%我们岛上人对自己人至少还讲点义气，而你为了多赚一个克朗，就能在 %companyname% 背后捅刀。 再讲我过去的坏话，佣兵，我就让你的嘴巴啃泥土。%SPEECH_OFF%两人互呛了几句，真就打了起来。刀光一闪，鲜血四溅。趁事态还没闹大，战团其他人赶紧上前把他们拉开。",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "老子才不管你们是什么出身，都给我住手！",
					function getResult( _event )
					{
						return 0;
					}

				}
			],
			function start( _event )
			{
				this.Characters.push(_event.m.Sellsword.getImagePath());
				this.Characters.push(_event.m.Raider.getImagePath());

				if (this.Math.rand(1, 100) <= 50)
				{
					local injury1 = _event.m.Sellsword.addInjury(this.Const.Injury.Brawl);
					this.List.push({
						id = 10,
						icon = injury1.getIcon(),
						text = _event.m.Sellsword.getName() + " 遭受 " + injury1.getNameOnly()
					});
				}
				else
				{
					_event.m.Sellsword.addLightInjury();
					this.List.push({
						id = 10,
						icon = "ui/icons/days_wounded.png",
						text = _event.m.Sellsword.getName() + "受到了轻微伤"
					});
				}

				_event.m.Sellsword.worsenMood(0.5, "打了一架，对手是" + _event.m.Raider.getName());
				this.List.push({
					id = 10,
					icon = this.Const.MoodStateIcon[_event.m.Sellsword.getMoodState()],
					text = _event.m.Sellsword.getName() + this.Const.MoodStateEvent[_event.m.Sellsword.getMoodState()]
				});

				if (this.Math.rand(1, 100) <= 50)
				{
					local injury2 = _event.m.Raider.addInjury(this.Const.Injury.Brawl);
					this.List.push({
						id = 10,
						icon = injury2.getIcon(),
						text = _event.m.Raider.getName() + " 遭受 " + injury2.getNameOnly()
					});
				}
				else
				{
					_event.m.Raider.addLightInjury();
					this.List.push({
						id = 10,
						icon = "ui/icons/days_wounded.png",
						text = _event.m.Raider.getName() + "受到了轻微伤"
					});
				}

				_event.m.Raider.worsenMood(0.5, "打了一架，对手是" + _event.m.Sellsword.getName());
				this.List.push({
					id = 10,
					icon = this.Const.MoodStateIcon[_event.m.Raider.getMoodState()],
					text = _event.m.Raider.getName() + this.Const.MoodStateEvent[_event.m.Raider.getMoodState()]
				});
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

		local sellsword_candidates = [];

		foreach( bro in brothers )
		{
			if (bro.getLevel() <= 6 && bro.getBackground().getID() == "background.sellsword")
			{
				sellsword_candidates.push(bro);
				break;
			}
		}

		if (sellsword_candidates.len() == 0)
		{
			return;
		}

		local raider_candidates = [];

		foreach( bro in brothers )
		{
			if (bro.getLevel() <= 6 && bro.getBackground().getID() == "background.raider")
			{
				raider_candidates.push(bro);
			}
		}

		if (raider_candidates.len() == 0)
		{
			return;
		}

		this.m.Sellsword = sellsword_candidates[this.Math.rand(0, sellsword_candidates.len() - 1)];
		this.m.Raider = raider_candidates[this.Math.rand(0, raider_candidates.len() - 1)];
		this.m.Score = (sellsword_candidates.len() + raider_candidates.len()) * 3;
	}

	function onPrepare()
	{
	}

	function onPrepareVariables( _vars )
	{
		_vars.push([
			"sellsword",
			this.m.Sellsword.getName()
		]);
		_vars.push([
			"raider",
			this.m.Raider.getName()
		]);
	}

	function onClear()
	{
		this.m.Sellsword = null;
		this.m.Raider = null;
	}

});
