this.scientist_in_the_mountains_event <- this.inherit("scripts/events/event", {
	m = {},
	function create()
	{
		this.m.ID = "event.scientist_in_the_mountains";
		this.m.Title = "在山上…";
		this.m.Cooldown = 150.0 * this.World.getTime().SecondsPerDay;
		this.m.Screens.push({
			ID = "A",
			Text = "[img]gfx/ui/events/event_42.png[/img]在你路过山顶的时候看到了一番奇特的景象：一个人坐在一个奇怪的木制装置里，把它倾斜到一个足以致命的悬崖边。 他拉下蒙眼的围巾，开口说道。%SPEECH_ON%喂，陌生人。看来你要记录历史了！ 人类驯服了寻常的马，让它跑得比自己想象的还快。我也要驯服鸟儿来……好吧，我们骑不了鸟，可看看这机器，我能模仿它们。 时间和空间的枷锁将被解除，就像这些木翼将我升入空中！%SPEECH_OFF%这个“奇妙装置”配有踏板、木辐条和用薄皮子匆匆缝成的篷布。",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "你需要停下来，你这样只会害死你自己。",
					function getResult( _event )
					{
						return "B";
					}

				},
				{
					Text = "将有一场有趣的热闹可看。",
					function getResult( _event )
					{
						return this.Math.rand(1, 100) <= 50 ? "C" : "D";
					}

				}
			],
			function start( _event )
			{
			}

		});
		this.m.Screens.push({
			ID = "B",
			Text = "[img]gfx/ui/events/event_42.png[/img]你向前一步，说明这件事的本质。%SPEECH_ON%好吧…先生。什么鸟非得从这么高的地方起飞？ 鸟不是简单地用翅膀推动自己向上飞吗？ 你打算从这儿跳下去，指望这台机器能飞起来，可你心里清楚得很，它飞不起来。%SPEECH_OFF%面容憔悴的山区科学家看着他的脚。他郑重地点头。%SPEECH_ON%可以做些修改，我想。 先生，您真有一双鹰眼。 我还要谢谢你。 我将告诉人们你的伟大智慧！%SPEECH_OFF%",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "没错，我很聪明。",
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
			Text = "[img]gfx/ui/events/event_42.png[/img]{你退后一步让他飞行。 他把脸裹在围巾里，然后坐在机器的座位上。 他做了几次深呼吸，然后踩下踏板向前。 机器径直栽下了悬崖。那人像只尖叫的蝙蝠，撞破皮翼飞了出去。设计拙劣的机器沿着岩壁摔得木片四溅，他也跟着在碎片里翻滚。过了一会儿，你隐约听见他各个部位接连落地的声响。真壮观！ | 这名男子把他的机器推下了边缘，在最后一刻跳上了座位。 他们俩都跌下了悬崖，只听见一声短暂的尖叫。 可出人意料的是，这个人很快又出现了！ 他的新发明像喝醉了的蝴蝶一样左右摇摆，但他仍然在空中。%SPEECH_ON%我做到了，神啊，我做到了！看着我…%SPEECH_OFF%突然，一只尖叫的猎鹰刺穿了他的一只翅膀。 这只鸟盘旋着再次攻击，扯断了另一只翅膀。 你挥挥手想把那只杀人鸟吓跑。%SPEECH_ON%嘿，嘿！%SPEECH_OFF%机器摇摇晃晃，慢慢地开始下降高度。 那人为了稳住高度拼命踩踏板，辐条开始断裂，片刻之后，整个东西都裂开了，你只能看着这个憔悴的科学家坠入地狱。 猎鹰只是蹲在悬崖上，看着它的敌人死去。}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "好一场表演！",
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
			ID = "D",
			Text = "[img]gfx/ui/events/event_42.png[/img]{你明知不妥，还是让那人试飞了。 他用围巾把脸裹得严严实实的，好像这样可以使他免于即将到来的硬着陆似的。 他深吸了一口气，把装置推出崖边，在最后一刻跳了进去，仿佛要和情人一道殉情。 人和机器很快就消失了。 你刚笑出声，那人却又突然冒了出来。 他疯狂地踩着踏板，翅膀使劲地拍打着。 他忽左忽右地盘旋着，渐渐越飞越高。%SPEECH_ON%我做到了！神啊，我做到了！ 看看我能飞多高！%SPEECH_OFF%他向上射进云层，木头辐条发出的吱吱嘎嘎的声音消失了。%SPEECH_ON%噢，噢啊！%SPEECH_OFF%那是你最后一次见到或听到他。 | 那人把机器推向崖边，在它摇摇欲坠时跳上了座位。机器往下坠，他尖叫着顺着机身往上爬。他蹬着那粗制滥造的木架末端纵身一跃，扑回崖边，死死扒住了岩石。 你冲过去把他拉上来。 从深深的崖底传来一声轻响，他那台机器果然摔了个粉碎。那人掸掸身上的灰，朝你点了点头。%SPEECH_ON%谢谢你，先生。我突然清醒了一下。 鸟是怎么飞的？哪用得着爬到高处，想从哪儿起飞就能从哪儿起飞！ 我要重做这个项目！ 谢谢你救了我的命，先生。%SPEECH_OFF%在你看来，这已经是最好的结果了。 总之，队员们非常愉快。}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "令人惊叹的科学。",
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
					if (this.Math.rand(1, 100) <= 25)
					{
						bro.improveMood(1.0, "感到愉快");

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
		if (!this.World.getTime().IsDaytime)
		{
			return;
		}

		local currentTile = this.World.State.getPlayer().getTile();

		if (currentTile.Type != this.Const.World.TerrainType.Mountains)
		{
			return;
		}

		this.m.Score = 25;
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
