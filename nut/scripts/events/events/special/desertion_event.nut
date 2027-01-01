this.desertion_event <- this.inherit("scripts/events/event", {
	m = {
		Deserter = null,
		Other = null
	},
	function setDeserter( _d )
	{
		this.m.Deserter = _d;
		this.m.Other = null;
		local brothers = this.World.getPlayerRoster().getAll();

		if (brothers.len() > 1)
		{
			do
			{
				this.m.Other = brothers[this.Math.rand(0, brothers.len() - 1)];
			}
			while (this.m.Other == null || this.m.Other.getID() == this.m.Deserter.getID());
		}
		else
		{
			this.m.Other = this.m.Deserter;
		}
	}

	function create()
	{
		this.m.ID = "event.desertion";
		this.m.Title = "在途中……";
		this.m.IsSpecial = true;
		this.m.Screens.push({
			ID = "A",
			Text = "[img]gfx/ui/events/event_64.png[/img]{%desertedbrother% 已经抛弃了 %companyname%。当白天似乎没有尽头，道路似乎更长时，人的另一种品质就会受到挑战。 你已经发现，即使是那些在战斗中无所畏惧的人，有时也没有足够的毅力来忍受雇佣兵生活的艰辛。 还有一些人既胆小又懒惰。 你只盼能趁早看清这种人的真面目，别在他们身上白花太多钱。\n\n%otherbrother% 走近你。%SPEECH_ON%别把 %desertedbrother% 的事放在心上，先生。 我本来就不喜欢他的样子。 没有 %companyname% 照顾他，我敢打赌两周后他就会被绞死。%SPEECH_OFF% | 发牢骚在雇佣兵中是一种由来已久的传统，在一般人当中也是如此，但你很快就厌倦了 %desertedbrother%的抱怨。\n\n如果口粮变质了，啤酒太苦了，或者肉太硬了，他总是第一个让你知道的，而且一遍又一遍地告诉你。 对于脚疼、天气不好、盾牌易碎、盔甲磨人、商队走得太慢、商队走得太快、刀刃钝了、被排到头班岗、面包发霉、工资低、感到无聊，以及夜猫子吵得他睡不着，他也会说。 这还不是他所有的抱怨，但你现在能回忆起的就只有这些了。\n\n%desertedbrother%的抱怨是雇佣兵部队旅行的家常便饭，而且几乎是不可避免的。 所以当你发现 %desertedbrother% 已经离开去过一种不这么麻烦的生活时你并没有感到惊讶。 | %desertedbrother% 这几天冲锋陷阵、冒死杀敌都显得心不在焉。 今天在营地附近找不到他，别人告诉你他去找柴火了。 由于捡柴火通常不需要12个小时，看来 %desertedbrother% 终于决定把他的不满带到路上，到别处碰碰运气了。 你觉得多半再也见不到他了。 | 在你们最近的旅行当中战团遭遇了一系列的不幸。 这对 %desertedbrother% 的打击比其他人的都大。 他睡懒觉，挑事打架，违抗命令。当然，这还得是你能找到他的时候。 这一切都不讨你或者他的战友们的欢心，而当 %otherbrother% 把 %desertedbrother%的铺盖扔进团里用来上厕所的浅沟的时候事情就更糟糕了。\n\n让人们发泄他们的不满通常是最好的办法，既然战团最近一直运气不好，你也就宽容了。 今天早上你发现他走了，这并不奇怪。%desertedbrother% 已经离开了 %companyname%。 | 当你得知 %desertedbrother% 似乎在夜里失踪时，你感到很不安。 在询问了其他人并确定他不是简单地走到附近的一块大石头后面去方便之后，你发起了一场搜查。 你和兄弟们以为 %desertedbrother% 可能是遭人暗算、被人绑票勒索，或是遭了什么野兽的毒手，就花了几个小时搜索这个地区，呼喊着他的名字。\n\n这时 %otherbrother% 终于表示 %desertedbrother% 根本就没失踪，而是已经抛弃了你们所有人离开了。%SPEECH_ON%他最近一直在抱怨战团的事，但我想他是故意瞒着你的，先生，这样他就有机会偷偷溜走了。%SPEECH_OFF%你抑制住了想给坏消息传递者一记耳光的冲动，问他为什么不早点说出来，但他没有回答。 | 你从来没有想过 %desertedbrother% 是会叛逃的人，但是当黎明来临的时候，他却不见了，你意识到你太天真了。 每一次行军他都落在后面越来越远的地方，每次你下令拔营，他总是最后一个收拾好装备才走。 他的装备也开始显得破烂不堪。 尽管他把自己的想法藏在心里，但回想起来，他那副酸楚的表情和对战友们的漠不关心，显然表明他对战团最近的发展方向并不满意。\n\n你开始试探其他人，发现不满情绪在普遍上升。 像照料牲口一样，给这些人管饱饭、备足水，确保他们按时得到报酬，希望 %desertedbrother% 会是在夜里最后一个逃跑的人。 | 你说不准究竟是因为薪水低、随时有断手断脚的危险、得冒着冰雨强行军，还是因为粗话连篇、伙食粗劣、战友欺凌、孩子们朝他扔石子、凛冽的寒风，或是一个又一个不眠之夜。总之，%desertedbrother% 近来越来越不痛快，看来终于决定彻底告别佣兵生涯了。%SPEECH_ON%我不知道他有什么可抱怨的。 我觉得一切都很正常。%SPEECH_OFF%%otherbrother% 听到这件事情后说。%desertedbrother% 选择离开 %companyname%，独自闯荡。至少他还算有礼数，当面向你辞行。不过转念一想，也许他只是来结清剩下的薪水。 | 最近，%desertedbrother% 开始在白天的工作结束后的晚上散步。 虽然他独自游荡的习惯并不十分安全，但你想不出任何理由在营地不需要他的时候阻止他。 然而，战团面临的困难越多，他散步的时间就越长，直到有一天早上 %desertedbrother% 再也没有回来。\n\n%desertedbrother% 已离开 %companyname%。这可能是最好的结果吧。 | %desertedbrother% 最近特别喜怒无常，他把所有的空闲时间都花在摆弄一把旧的飞刀上，一把状况很差的刀，它更像是一块废铁，而不是一件合适的武器。 前一天晚上，他把它扔向一棵枯树的树干上，每次起身时都唉声叹气着把它捡起来，然后走回几码远的地方蹲下来，再把它扔回去，一直扔到深夜。\n\n显然，他对战团最近遇到的挫折很不高兴，今天早上，他鼓足勇气走进你的帐篷，向你解释说，他将离开战团到别处去碰碰运气。}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "{很难强迫他留在战团… | 确实是个坏消息。 | 一时的挫折。 | 我不能让这样的事情再次发生。}",
					function getResult( _event )
					{
						if (this.World.Assets.getEconomicDifficulty() != this.Const.Difficulty.Hard)
						{
							_event.m.Deserter.getItems().transferToStash(this.World.Assets.getStash());
						}

						_event.m.Deserter.getSkills().onDeath(this.Const.FatalityType.None);
						this.World.getPlayerRoster().remove(_event.m.Deserter);
						_event.m.Deserter = null;
						_event.m.Other = null;
						return 0;
					}

				}
			],
			function start( _event )
			{
				this.Characters.push(_event.m.Deserter.getImagePath());
				this.List.push({
					id = 13,
					icon = "ui/icons/kills.png",
					text = _event.m.Deserter.getName() + "离开了" + this.World.Assets.getName()
				});
				this.updateAchievement("Deserter", 1, 1);
			}

		});
	}

	function onUpdateScore()
	{
		return;
	}

	function onPrepareVariables( _vars )
	{
		_vars.push([
			"desertedbrother",
			this.m.Deserter.getName()
		]);
		_vars.push([
			"otherbrother",
			this.m.Other.getName()
		]);
	}

	function onClear()
	{
		this.m.Deserter = null;
	}

});
