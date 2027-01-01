this.raiders_intro_event <- this.inherit("scripts/events/event", {
	m = {},
	function create()
	{
		this.m.ID = "event.raiders_scenario_intro";
		this.m.IsSpecial = true;
		this.m.Screens.push({
			ID = "A",
			Text = "[img]gfx/ui/events/event_94.png[/img]{你和手下杀掉半数村民后，剩下的终于投降了。他们升起白旗要求谈判，你欣然应允。村民们排成一列，走向他们之前举行节日庆典的城镇广场。 你一脚踩着镇长碎裂的头颅，村民们把满怀的珠宝财物倒在你脚边。 你的先锋部队 %raider1%，%raider2%，%raider3% 和 %raider4% 小心地看着村民们就像秃鹰看着快死的动物慢慢死去一样。\n\n 队伍中最后一个人是个僧侣。 他身无分文，刚对你开口就惹得手下的掠夺者拔出了武器。你准他讲下去，他就滔滔不绝地讲起了旧神，说天上的宝藏胜过世间一切财富。你告诉他，就凭他这张喋喋不休的嘴，他死定了。僧侣抿了抿嘴。%SPEECH_ON%好吧，如果你真的想要财富的话就放弃这种无聊愚蠢的游戏吧。 和南方的财富比起来，靠打家劫舍抢的那点东西一文不值。贵族们固然不肯收你们入伍，可他们总是缺雇佣兵，也难得有闲心和余地挑剔佣兵的出身。你们想赚多少克朗就能赚多少。南下吧，掠夺者们，去做体面的佣兵吧。%SPEECH_OFF%%raider3% 嚷着要砍了僧侣的脑袋，你却拦住了他。 相反，你听信了这个狡猾的僧侣的话。 你早就听说过了南方的财富和冒险者被雇佣来战斗的故事。 你决定南下冒险，条件是僧侣也得跟着。%raider3% 出声抗议，你却不予理会。要是这小白脸僧侣真能给你的新生活带来好运，丢下他岂不是对旧神不敬？那掠夺者气冲冲地走了，但是 %raider1%，%raider2% 和 %raider4% 对于跟随你的领导没有任何异议。 其他的掠夺者们返回了北方并且分掉了掠夺的财富。 残存的村民得休养生息，重建家园，置办新的财物，好让更强大的部落来抢。}",
			Image = "",
			Banner = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "我们会向南方前进。",
					function getResult( _event )
					{
						return 0;
					}

				}
			],
			function start( _event )
			{
				this.Banner = "ui/banners/" + this.World.Assets.getBanner() + "s.png";
			}

		});
	}

	function onUpdateScore()
	{
		return;
	}

	function onPrepare()
	{
		this.m.Title = "北方掠袭者们";
	}

	function onPrepareVariables( _vars )
	{
		local brothers = this.World.getPlayerRoster().getAll();
		_vars.push([
			"raider1",
			brothers[0].getName()
		]);
		_vars.push([
			"raider2",
			brothers[1].getName()
		]);
		_vars.push([
			"raider3",
			this.Const.Strings.BarbarianNames[this.Math.rand(0, this.Const.Strings.BarbarianNames.len() - 1)]
		]);
		_vars.push([
			"raider4",
			brothers[2].getName()
		]);
	}

	function onClear()
	{
	}

});
