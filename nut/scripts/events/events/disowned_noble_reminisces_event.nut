this.disowned_noble_reminisces_event <- this.inherit("scripts/events/event", {
	m = {
		Disowned = null
	},
	function create()
	{
		this.m.ID = "event.disowned_noble_reminisces";
		this.m.Title = "露营时……";
		this.m.Cooldown = 50.0 * this.World.getTime().SecondsPerDay;
		this.m.Screens.push({
			ID = "A",
			Text = "[img]gfx/ui/events/event_26.png[/img]你发现 %disowned% 独自坐在营地外。 当营火周围的人在你身后发出叽叽喳喳的嘲笑和欢呼时，你走近那个人，问他在生气什么。他耸耸肩。%SPEECH_ON%我不是在生闷气，先生，我只是在思考。 尽管我认为其中一个很容易被误认为另一个。%SPEECH_OFF%轻声笑着，他提供了一点酒，你接过去了。 在他身边坐下，你问他在“想”什么。 那个废嗣贵族又耸耸肩。%SPEECH_ON%啊，其实没什么。只是想家。 我现在离家很远，我记得的最后一次也不是最好的，但我仍然觉得自己时不时地想去那里。 我得了思乡病，故乡的人却拿我这贵族当瘟神，真是怪事。%SPEECH_OFF%你把酒还给他，因为他可能比你更需要。 趁你头脑还清醒，你试着说出你的想法…",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "去他妈的老家，你现在是和我们在一起。",
					function getResult( _event )
					{
						return "B";
					}

				},
				{
					Text = "偶尔想家也没啥大不了的。",
					function getResult( _event )
					{
						return "C";
					}

				}
			],
			function start( _event )
			{
				this.Characters.push(_event.m.Disowned.getImagePath());
				_event.m.Disowned.getFlags().set("disowned_noble_reminisces", true);
			}

		});
		this.m.Screens.push({
			ID = "B",
			Text = "[img]gfx/ui/events/event_26.png[/img]你说。%SPEECH_ON%你离开的地方是一所房子，不是一个家。 你怀念的是另一个时候、另一个地方，可此时此刻，你就在这里。%companyname% 照应你，你也照应战团，只有齐心协力，我们才能坚持下去。%SPEECH_OFF%这个男人盯着酒杯看了一会儿。 他低声笑着，抿着酒，擦去了嘴边的泡沫。%SPEECH_ON%是的，我想这也是一种看法。谢谢你，队长。%SPEECH_OFF%",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "随时可以。",
					function getResult( _event )
					{
						return 0;
					}

				}
			],
			function start( _event )
			{
				this.Characters.push(_event.m.Disowned.getImagePath());
				local resolve = this.Math.rand(1, 3);
				_event.m.Disowned.getBaseProperties().Bravery += resolve;
				this.List.push({
					id = 16,
					icon = "ui/icons/bravery.png",
					text = _event.m.Disowned.getName() + " 获得了 [color=" + this.Const.UI.Color.PositiveEventValue + "]+" + resolve + "[/color] 决心"
				});
				_event.m.Disowned.improveMood(1.0, "和你谈得很愉快");

				if (_event.m.Disowned.getMoodState() >= this.Const.MoodState.Neutral)
				{
					this.List.push({
						id = 10,
						icon = this.Const.MoodStateIcon[_event.m.Disowned.getMoodState()],
						text = _event.m.Disowned.getName() + this.Const.MoodStateEvent[_event.m.Disowned.getMoodState()]
					});
				}
			}

		});
		this.m.Screens.push({
			ID = "C",
			Text = "[img]gfx/ui/events/event_26.png[/img]你拍拍他的肩膀说。%SPEECH_ON%嘿，思念过去对灵魂是有好处的，即使它是通过一堆狗屎，残忍，邪恶和其他让人夜不能寐的东西。 但这只是暂时的。 你回顾过去，承认它，然后继续前进。 你必须确保只回顾过去，而不是停留在过去。 这里的每个人都有自己的过去，%disowned%，在这方面，你永远不会孤单。%SPEECH_OFF%这个废嗣贵族盯着地面看了一会儿。 他慢慢地开始点头。%SPEECH_ON%是的，是的，没错。 我想我的一部分担心是我真的想回到那里。 我想象着炉火烧得很旺，烟囱冒着烟，窗前是柔和的烛光，我的家人在那儿等着我。 我不去理会那扇锁着的门，门外蹲着的看门狗，还有我爱的人说过的那些话。他们叫我永远别回来，除非是躺在棺材里回来下葬。与其说我是在回忆往事，倒不如说是在做梦。队长，是你帮我明白了这一点。 谢谢你。我知道，总有一天，我不必靠做梦来怀念 %companyname%，因为我会清清楚楚地记得它的好。%SPEECH_OFF%",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "战团感激你的心意。",
					function getResult( _event )
					{
						return 0;
					}

				}
			],
			function start( _event )
			{
				this.Characters.push(_event.m.Disowned.getImagePath());
				local resolve = this.Math.rand(1, 3);
				_event.m.Disowned.getBaseProperties().Bravery += resolve;
				this.List.push({
					id = 16,
					icon = "ui/icons/bravery.png",
					text = _event.m.Disowned.getName() + " 获得了 [color=" + this.Const.UI.Color.PositiveEventValue + "]+" + resolve + "[/color] 决心"
				});
				_event.m.Disowned.improveMood(1.0, "和你谈得很愉快");

				if (_event.m.Disowned.getMoodState() >= this.Const.MoodState.Neutral)
				{
					this.List.push({
						id = 10,
						icon = this.Const.MoodStateIcon[_event.m.Disowned.getMoodState()],
						text = _event.m.Disowned.getName() + this.Const.MoodStateEvent[_event.m.Disowned.getMoodState()]
					});
				}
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
			if (bro.getLevel() >= 5 && bro.getBackground().getID() == "background.disowned_noble" && !bro.getFlags().get("disowned_noble_reminisces"))
			{
				candidates.push(bro);
			}
		}

		if (candidates.len() == 0)
		{
			return;
		}

		this.m.Disowned = candidates[this.Math.rand(0, candidates.len() - 1)];
		this.m.Score = candidates.len() * 5;
	}

	function onPrepare()
	{
	}

	function onPrepareVariables( _vars )
	{
		_vars.push([
			"disowned",
			this.m.Disowned.getNameOnly()
		]);
	}

	function onClear()
	{
		this.m.Disowned = null;
	}

});
