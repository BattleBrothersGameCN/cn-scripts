this.more_men_event <- this.inherit("scripts/events/event", {
	m = {},
	function create()
	{
		this.m.ID = "event.more_men";
		this.m.Title = "露营时……";
		this.m.Cooldown = 50.0 * this.World.getTime().SecondsPerDay;
		this.m.Screens.push({
			ID = "A",
			Text = "[img]gfx/ui/events/event_05.png[/img]这一整个战团的人－但其实不过是一个零零散散的小团队－全部都进入你的帐篷里面。 一群佣兵以这样的方式出现在眼前并不是最友好的景象所以在看见他们的一瞬间你动了伸手拔剑的念头。 但是很快你就注意到他们并没有亮出武器也没有带着一副想要杀人的表情。 尽管他们并没有想要发动叛乱来砍掉你的头，你还是把这个可能性暗暗记在心里。\n\n 他们没有立刻说话而是等待你先发出问题，对此你感到些许欣慰。 这代表了他们对你的尊重，所以你想拔剑的念头也渐渐淡了。 你交叉双臂撑在桌子上，然后询问他们的想法。\n\n 他们解释说战团现在人手太少。 现在他们去的每一个地方都充满着危险并且也在担心他们现在参加的每场新的战斗都有可能成为他们最后一场。 最后，他们坦率地表达了他们的愿望：要想活下去，他们身边就得有更多弟兄。",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "要是付得起钱，我早就多招些人了。",
					function getResult( _event )
					{
						if (this.World.Assets.getMoney() >= 3000)
						{
							return "D";
						}
						else
						{
							return this.Math.rand(1, 100) <= 50 ? "E" : "F";
						}

						return "E";
					}

				},
				{
					Text = "我们很快就会有新人加入团队－我向你保证。",
					function getResult( _event )
					{
						return "B";
					}

				},
				{
					Text = "用不着招人，我们这样就挺好。",
					function getResult( _event )
					{
						return "C";
					}

				}
			],
			function start( _event )
			{
			}

		});
		this.m.Screens.push({
			ID = "B",
			Text = "[img]gfx/ui/events/event_05.png[/img]你马上站了起来并且用指关节叩了叩桌面让你面前的兄弟们注意你的讲话。%SPEECH_ON%脑子聪明的人总会不谋而合，我已经预留了克朗去招募新的兄弟了！%SPEECH_OFF%兄弟们脸上焦急、近乎悲伤的表情慢慢地开始改变。 他们笑着点头，嘴里说着“好啊”“那就好”之类的话。 当他们转身离开时，你注意到他们的背后别着带鞘的匕首。",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "是时候雇佣新人了。",
					function getResult( _event )
					{
						return 0;
					}

				}
			],
			function start( _event )
			{
			}

		});
		this.m.Screens.push({
			ID = "C",
			Text = "[img]gfx/ui/events/event_05.png[/img]遗憾的是，你并不赞成他们的意见。%SPEECH_ON%你们是我见过的最好的战士。 我不认为有什么东西值得你们害怕。 该恐惧的是那些敌人因为他们遭遇了我们！%SPEECH_OFF%但是你激动的演讲似乎并没有什么用。 一个人向前倾着身子一只手臂放在背后想要拿出什么东西，但另一个人拍了拍他的肩膀并且很快地摇了摇头。 他紧紧地注视着你然后说。%SPEECH_ON%这消息实在令人担忧，先生，不过我们会继续干下去的。%SPEECH_OFF%当他们转身离开时你注意到有个弟兄的匕首还在鞘里，鞘扣却已松开。",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "这可能真的是一个问题…",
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
					if (this.Math.rand(1, 100) <= 50)
					{
						bro.worsenMood(this.Math.rand(1, 3), "怀疑你的领导能力");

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
			}

		});
		this.m.Screens.push({
			ID = "D",
			Text = "[img]gfx/ui/events/event_05.png[/img]你摊开双臂，挤出一个连渴汉都不肯买你水喝的笑容，撒了个谎。%SPEECH_ON%我们根本没有足够的资金来雇用更多的人。%SPEECH_OFF%面前这些人根本不接受你的说法。 一个人立刻转身离开帐篷，离开后你就听到一连串咒骂声。 另一个弟兄向自己背后伸出手。 你又瞥了一眼你的剑。 他看到你这样做，然后把手放回你能看到的地方。最后，他朝你点头致意。%SPEECH_ON%我们会听从命令，先生。暂时如此。%SPEECH_OFF%",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "这可能真的是一个问题…",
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
					bro.worsenMood(this.Math.rand(1, 6), "因受骗而对你的领导失去信心");
					this.List.push({
						id = 10,
						icon = this.Const.MoodStateIcon[bro.getMoodState()],
						text = bro.getName() + this.Const.MoodStateEvent[bro.getMoodState()]
					});
				}
			}

		});
		this.m.Screens.push({
			ID = "E",
			Text = "[img]gfx/ui/events/event_05.png[/img]当他们听到你说没有足够的克朗去雇佣新的伙伴时，他们点了点头。%SPEECH_ON%我们想到你会这么说。 我们有一个建议，把这说出来不是一件很轻松的事情，我们每人都愿意拿出一部分养老钱给你，好让你多招些人。以后你发薪时再一并还给我们。%SPEECH_OFF%你迅速抬头看了一眼他们，这提议实在出乎你的意料。",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "那就这么办吧，感谢各位的牺牲。",
					function getResult( _event )
					{
						return "G";
					}

				},
				{
					Text = "没那个必要。",
					function getResult( _event )
					{
						return "H";
					}

				}
			],
			function start( _event )
			{
			}

		});
		this.m.Screens.push({
			ID = "F",
			Text = "[img]gfx/ui/events/event_05.png[/img]你告诉他们，战团没有克朗再雇更多佣兵了。他们一齐叹气，点了点头。%SPEECH_ON%没关系，先生。这只是一个建议。 就如同以前一样，我们还是会听你的命令。%SPEECH_OFF%人们转身离开了，他们微微耷拉着肩膀，比先前更沉默了。",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "我相信战团的情况会好转的。",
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
					if (this.Math.rand(1, 100) <= 20)
					{
						bro.worsenMood(1, "怀疑你的领导能力");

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
			}

		});
		this.m.Screens.push({
			ID = "G",
			Text = "[img]gfx/ui/events/event_05.png[/img]你站起来和每个人握手。 当你大声地说你希望事情不会发展到这个地步时，你却暗自庆幸自己现在有了更多的克朗可以支配。",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "来让我们雇佣更多的人加入战团！",
					function getResult( _event )
					{
						return 0;
					}

				}
			],
			function start( _event )
			{
				this.World.Assets.addMoney(1000);
				this.List.push({
					id = 10,
					icon = "ui/icons/asset_money.png",
					text = "你获得了[color=" + this.Const.UI.Color.PositiveEventValue + "]" + 1000 + "[/color]克朗"
				});
				local brothers = this.World.getPlayerRoster().getAll();

				foreach( bro in brothers )
				{
					bro.getBaseProperties().DailyWage += 3;
					bro.getSkills().update();
					this.List.push({
						id = 10,
						icon = "ui/icons/asset_daily_money.png",
						text = bro.getName() + "的日薪现在为" + bro.getDailyCost() + "克朗"
					});
				}
			}

		});
		this.m.Screens.push({
			ID = "H",
			Text = "[img]gfx/ui/events/event_05.png[/img]你看了看这些人。 他们的表情认真严肃，而不是之前那副为最近的胜利或凯旋而咧嘴大笑的模样。 虽然你雇佣不起更多的兄弟，但真的没有必要削减他们的工资。%SPEECH_ON%我很敬佩你们提出这样的建议时所表现出的无私和勇敢，但我要是答应了你们的请求，就没脸自称是个有荣誉感的人了。 你们的存款将保持原样。%SPEECH_OFF%",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "无论如何都谢谢你们的支持。",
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
					if (this.Math.rand(1, 100) <= 20)
					{
						bro.improveMood(1.0, "越发相信你的领导能力");

						if (bro.getMoodState() >= this.Const.MoodState.Neutral)
						{
							this.List.push({
								id = 10,
								icon = this.Const.MoodStateIcon[bro.getMoodState()],
								text = bro.getName() + this.Const.MoodStateEvent[bro.getMoodState()]
							});
						}
					}
				}
			}

		});
	}

	function onUpdateScore()
	{
		if (this.World.Assets.getOrigin().getID() == "scenario.lone_wolf" || this.World.Assets.getOrigin().getID() == "scenario.gladiators")
		{
			return;
		}

		if (this.World.getTime().Days <= 10)
		{
			return;
		}

		local brothers = this.World.getPlayerRoster().getAll();

		if (brothers.len() == 1 || brothers.len() > 5)
		{
			return;
		}

		this.m.Score = 10;
	}

	function onPrepare()
	{
	}

	function onPrepareVariables( _vars )
	{
	}

	function onClear()
	{
	}

});
