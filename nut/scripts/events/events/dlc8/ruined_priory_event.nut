this.ruined_priory_event <- this.inherit("scripts/events/event", {
	m = {
		InjuryBro = null
	},
	function create()
	{
		this.m.ID = "event.ruined_priory";
		this.m.Title = "在途中……";
		this.m.Cooldown = 9999.0 * this.World.getTime().SecondsPerDay;
		this.m.Screens.push({
			ID = "A",
			Text = "[img]gfx/ui/events/event_40.png[/img]{你发现一个僧侣站在一个修道院前。修道院的墙壁已经崩裂，大块石板从地基上断裂翘起，小石块在随后的坍塌中被碾成了粉末。他解释说，一场地震把整座修道院都震得移了位，大块的石头纷纷掉落，险些把整座建筑震塌。他叹了口气。%SPEECH_ON%最糟的还不是损失了多少东西，而是这场地震连信徒们的信心也动摇了，削弱了他们忍受日常苦难的毅力。他们至今没回来找我，生怕旧神是因为某个我们尚未察觉的过错，才选中这里降下惩罚。%SPEECH_OFF%}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "我们有黄金。你可以用2500克朗重建吗？",
					function getResult( _event )
					{
						return this.Math.rand(1, 100) <= 80 ? "B" : "C";
					}

				},
				{
					Text = "我们有工具。我想40个就足够了？",
					function getResult( _event )
					{
						return this.Math.rand(1, 100) <= 75 ? "D" : "E";
					}

				},
				{
					Text = "这不是我们的问题。",
					function getResult( _event )
					{
						return "F";
					}

				}
			],
			function start( _event )
			{
			}

		});
		this.m.Screens.push({
			ID = "B",
			Text = "[img]gfx/ui/events/event_40.png[/img]{你付给这个僧侣一些钱来修理修道院。他哭了起来，说他从没想到这个世界上还有这样有道德的人，更不用说亲自来见他了。你们能来到这里，还如此慷慨，必定是旧神并未惩罚他的征兆。%SPEECH_ON%这些克朗不仅可以让我重建，而且这样的慷慨将被当地人视为旧神并没有惩罚我们的证据！来，请收下这个。它勉强在废墟中幸存下来，但也许你在以后能够比我们更好地利用它。%SPEECH_OFF%}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "工作而已。",
					function getResult( _event )
					{
						return 0;
					}

				}
			],
			function start( _event )
			{
				this.World.Assets.addMoralReputation(6);
				this.World.Assets.addMoney(-2500);
				this.List.push({
					id = 10,
					icon = "ui/icons/asset_money.png",
					text = "你失去了[color=" + this.Const.UI.Color.NegativeEventValue + "]2500[/color]克朗"
				});
				local item = this.new("scripts/items/weapons/noble_sword");
				item.setCondition(this.Math.max(1, item.getConditionMax() * this.Math.rand(60, 80) * 0.01));
				this.World.Assets.getStash().add(item);
				this.List.push({
					id = 10,
					icon = "ui/items/" + item.getIcon(),
					text = "你获得了" + item.getName()
				});
				local brothers = this.World.getPlayerRoster().getAll();

				foreach( bro in brothers )
				{
					if (bro.getBackground().getID() == "background.paladin")
					{
						bro.improveMood(0.75, "该战团帮助修复了一个修道院。");
					}
					else if (this.Math.rand(1, 100) <= 50)
					{
						bro.improveMood(0.5, "该战团帮助修复了一个修道院。");
					}

					if (bro.getMoodState() > this.Const.MoodState.Neutral)
					{
						this.List.push({
							id = 11,
							icon = this.Const.MoodStateIcon[bro.getMoodState()],
							text = bro.getName() + this.Const.MoodStateEvent[bro.getMoodState()]
						});
					}
				}
			}

		});
		this.m.Screens.push({
			ID = "C",
			Text = "[img]gfx/ui/events/event_04.png[/img]{你轻轻地在僧侣的肩膀上拍了一下。他回过头，眼眶含泪地看了你一眼，然后瞥了一眼你递过去的那袋克朗。他拿起来，像他一生中从未得到过礼物一样温柔地握着它。%SPEECH_ON%这……这是给修道院的？%SPEECH_OFF%你点了点头，告诉他用来重建这个地方。你还想建议加一个简单的钟楼，但就在你卖弄那点可怜的建筑知识时，一个人沿着路尖叫着跑了过来，一边伸手指着那人，一边迈开大步狂奔。%SPEECH_ON%千万别相信那只老鼠了！他是一个无耻的乞丐！%SPEECH_OFF%当你回头看时，方才站在修道院台阶上的假僧侣已经沿路狂奔而去，一跃穿过荨麻丛，消失在灌木和树林之间，钱还在他的手中，笑声飘荡在空气中。这个人沿着路走了过来，举起双手。%SPEECH_ON%那狡猾的混账装可怜都装了好几个星期了。这地方早就废了，十年前被绿皮毁了以后就再也没住过人。我知道你们只是想做对的事，但这个世界上有很多人专挑你们这样的好心人下手。抱歉你们被骗了，伙计们。%SPEECH_OFF%}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "操蛋。",
					function getResult( _event )
					{
						return 0;
					}

				}
			],
			function start( _event )
			{
				this.World.Assets.addMoney(-2500);
				this.List.push({
					id = 10,
					icon = "ui/icons/asset_money.png",
					text = "你失去了[color=" + this.Const.UI.Color.NegativeEventValue + "]2500[/color]克朗"
				});
				local brothers = this.World.getPlayerRoster().getAll();

				foreach( bro in brothers )
				{
					if (bro.getBackground().getID() == "background.paladin" && this.Math.rand(1, 100) <= 50)
					{
						bro.worsenMood(0.5, "该战团的善良被人利用了。");
					}
					else
					{
						bro.worsenMood(0.75, "战团被一个江湖骗子骗走了一些克朗。");
					}

					if (bro.getMoodState() < this.Const.MoodState.Neutral)
					{
						this.List.push({
							id = 10,
							icon = this.Const.MoodStateIcon[bro.getMoodState()],
							text = bro.getName() + this.Const.MoodStateEvent[bro.getMoodState()]
						});
					}
				}
			}

		});
		this.m.Screens.push({
			ID = "D",
			Text = "[img]gfx/ui/events/event_85.png[/img]{你认为%companyname%有完成任务的工具和人力。你笑着告诉僧侣，你们这就动手，给修道院来一番修整。见你和执誓者们拿起工具开始修缮，僧侣喜不自胜。一忙就是几个钟头，不过这番血汗没有白费。等你们完工时，周围已聚起一大群农民。他们离去时，心里惦记着旧神，嘴上还传颂着%companyname%。接下来几天，肯定会有许多人听说执誓者的事迹！}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "该是这样的。",
					function getResult( _event )
					{
						return 0;
					}

				}
			],
			function start( _event )
			{
				this.World.Assets.addMoralReputation(6);
				this.World.Assets.addBusinessReputation(100);
				this.List.push({
					id = 10,
					icon = "ui/icons/special.png",
					text = "战团获得了名望"
				});
				this.World.Assets.addArmorParts(-40);
				this.List.push({
					id = 11,
					icon = "ui/icons/asset_supplies.png",
					text = "你失去了[color=" + this.Const.UI.Color.NegativeEventValue + "]40[/color]点工具和补给"
				});
				local brothers = this.World.getPlayerRoster().getAll();

				foreach( bro in brothers )
				{
					if (bro.getBackground().getID() == "background.paladin")
					{
						bro.improveMood(1.0, "帮助修复一座受损修道院。");
					}
					else
					{
						bro.improveMood(0.75, "帮助修复一座受损修道院。");
					}

					if (bro.getMoodState() >= this.Const.MoodState.Neutral)
					{
						this.List.push({
							id = 11,
							icon = this.Const.MoodStateIcon[bro.getMoodState()],
							text = bro.getName() + this.Const.MoodStateEvent[bro.getMoodState()]
						});
					}
				}
			}

		});
		this.m.Screens.push({
			ID = "E",
			Text = "[img]gfx/ui/events/event_40.png[/img]{你抓住那个僧侣，将他拉起来。你告诉他%companyname%会修复修道院。他激动地落泪了，尽管警告说这也许已经无法挽救。你微笑着，告诉他没有什么事能难倒执誓者。片刻后，%injurybro%往破墙上一推，墙的下半截向里倒，上半截向外塌，当场把他埋在了瓦砾堆里。弟兄们惊呼着上前搭救，正往外拉人的时候，整座建筑也向内塌了下去，扬起滚滚石粉。%injurybro%被人从废墟里救了出来，伤得不轻。%SPEECH_ON%好吧，我想这么做也算是有心吧。%SPEECH_OFF%僧侣挠了挠后脑勺。%SPEECH_ON%也许旧神当真想惩罚我们。但无论如何，我认为你还是对的，尝试总是值得的，不是吗？我会替%companyname%美言几句的。%SPEECH_OFF%}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "那本来可以更好。",
					function getResult( _event )
					{
						return 0;
					}

				}
			],
			function start( _event )
			{
				this.World.Assets.addMoralReputation(3);
				this.World.Assets.addBusinessReputation(35);
				this.List.push({
					id = 10,
					icon = "ui/icons/special.png",
					text = "战团获得了名望"
				});
				_event.m.InjuryBro.addHeavyInjury();
				this.List.push({
					id = 10,
					icon = "ui/icons/days_wounded.png",
					text = _event.m.InjuryBro.getName() + "遭受重伤"
				});
			}

		});
		this.m.Screens.push({
			ID = "F",
			Text = "[img]gfx/ui/events/event_64.png[/img]{你决定不掺和这件事。这个决定让几个弟兄开始质疑你的领导。当然，谁也没法时时刻刻恪守每一项誓言，可为了帮一位僧侣和他的信众，竟连一滴汗、一枚克朗也舍不得出吗？正是一次次对这些举手之劳的小事袖手旁观，才会让人一步步沦为冷酷无情的野蛮人。}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "是的，是的。",
					function getResult( _event )
					{
						return 0;
					}

				}
			],
			function start( _event )
			{
				local brothers = this.World.getPlayerRoster().getAll();

				foreach( bro in brothers )
				{
					if (bro.getBackground().getID() == "background.paladin")
					{
						bro.worsenMood(0.75, "你拒绝帮助一名陷入困境的僧侣。");
					}
					else if (this.Math.rand(1, 100) <= 50)
					{
						bro.worsenMood(0.5, "你拒绝帮助一名陷入困境的僧侣。");
					}

					if (bro.getMoodState() < this.Const.MoodState.Neutral)
					{
						this.List.push({
							id = 10,
							icon = this.Const.MoodStateIcon[bro.getMoodState()],
							text = bro.getName() + this.Const.MoodStateEvent[bro.getMoodState()]
						});
					}
				}
			}

		});
	}

	function onUpdateScore()
	{
		if (!this.Const.DLC.Paladins)
		{
			return;
		}

		if (this.World.Assets.getOrigin().getID() != "scenario.paladins")
		{
			return;
		}

		if (this.World.Assets.getMoney() < 3000)
		{
			return;
		}

		if (this.World.Assets.getArmorParts() < 40)
		{
			return;
		}

		if (!this.World.Assets.getStash().hasEmptySlot())
		{
			return;
		}

		local brothers = this.World.getPlayerRoster().getAll();
		this.m.InjuryBro = brothers[this.Math.rand(0, brothers.len() - 1)];
		this.m.Score = 5;
	}

	function onPrepare()
	{
	}

	function onPrepareVariables( _vars )
	{
		_vars.push([
			"injurybro",
			this.m.InjuryBro.getName()
		]);
	}

	function onClear()
	{
		this.m.InjuryBro = null;
	}

});
