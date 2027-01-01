this.cultural_conflagration_event <- this.inherit("scripts/events/event", {
	m = {},
	function create()
	{
		this.m.ID = "event.cultural_conflagration";
		this.m.Title = "露营时……";
		this.m.Cooldown = 50.0 * this.World.getTime().SecondsPerDay;
		this.m.Screens.push({
			ID = "A",
			Text = "[img]gfx/ui/events/event_175.png[/img]{吼叫声把你从整理库存中引开。 你看到几名队员分站篝火两侧，互相指指点点，有人甚至亮出了武器。 看起来是一场关于哪里的女人更漂亮的骚动：南方人或北方人。 讽刺的是，北方人投给南方女人，南方人投给北方女人。 几声严厉的指令让队伍恢复了秩序，但是局势依旧紧张。 | 队伍里一些人有点拳脚摩擦。 很显然，他们对婚姻制度有分歧。 北方人相信应该是一夫一妻制，而南方人倾向于越多女人越好。 你告诉他们停止像个娘们一样打架并集中注意力到工作上，至于这活儿是不是为了挣钱再把钱花在女人身上，那就是另一回事了。 | 几个手下因为一些宗教差异发作了。 旧神与镀金者的冲突，每一个人都好像个信仰大使似的，很有外交风度地把拳头砸在对方脸上。 你告诉他们停下清净会儿。 如果他们想争论哪个神最好，他们可以到来生再去争论。 | 几个人在争吵，听起来是因为，额…沙子？ 看起来队伍里的北方人在开南方人的玩笑，问他们人得有多蠢才会住在一片只有沙子的土地上。%SPEECH_ON%谁会站在烫屁股的沙丘上四下一看，心想，好，就在这儿安家吧？我猜你们也巴不得祖宗当初能长点脑子，知道这世上还有别的地方，不用他娘的一辈子晒脱皮。%SPEECH_OFF%这引来了第一拳。 扭打让几个人受了点伤，但你让手下恢复了秩序，命令他们有什么地理意见都憋着。 | 一场争论因战团中的南方人嘲笑他们的北方兄弟说话不利索爆发了。 其中一个用他的双手在他的耳边展开。%SPEECH_ON%俺们都这么说话，是嘞，没错老爷，大伙儿是不是准备一起整点那啥他娘的破玩意儿啦，啊？不是不是不－%SPEECH_OFF%拳脚中断了玩笑。 几个人在交手中有点擦伤，但你在事态更严重之前制止了他们。 | 尽管通常对他们的领主不屑一顾，北方人和南方人开始捍卫他们各自的领主和维齐尔。 看起来文化对立激起了一些从前没见过的忠诚感。 争论发展成一场拳脚混战，当然边上没有什么可以让他们给留下好印象的领主。 你分开他们，告诉他们应该多给你和身边的战友留点好印象。}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "为什么我们不能和睦相处？",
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
					if (this.Math.rand(1, 100) <= 33)
					{
						if (this.Math.rand(1, 100) <= 50)
						{
							bro.improveMood(0.5, "因文化差异打了一架");
						}
						else
						{
							bro.worsenMood(0.5, "因文化差异打了一架");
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

					if (this.Math.rand(1, 100) <= 40)
					{
						bro.addLightInjury();
						this.List.push({
							id = 10,
							icon = "ui/icons/days_wounded.png",
							text = bro.getName() + "受到了轻微伤"
						});
					}
				}
			}

		});
	}

	function onUpdateScore()
	{
		if (!this.Const.DLC.Desert)
		{
			return;
		}

		local brothers = this.World.getPlayerRoster().getAll();

		if (brothers.len() <= 5)
		{
			return;
		}

		local northern = 0;
		local southern = 0;

		foreach( bro in brothers )
		{
			if (bro.getEthnicity() == 0)
			{
				northern = ++northern;
			}
			else
			{
				southern = ++southern;
			}
		}

		if (northern <= 1 || southern <= 1)
		{
			return;
		}

		this.m.Score = this.Math.min(northern, southern) * 2;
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
