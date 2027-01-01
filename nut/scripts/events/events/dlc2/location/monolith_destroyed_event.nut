this.monolith_destroyed_event <- this.inherit("scripts/events/event", {
	m = {},
	function create()
	{
		this.m.ID = "event.location.monolith_destroyed";
		this.m.Title = "战斗之后";
		this.m.Cooldown = 999999.0 * this.World.getTime().SecondsPerDay;
		this.m.IsSpecial = true;
		this.m.Screens.push({
			ID = "A",
			Text = "[img]gfx/ui/events/event_101.png[/img]{%SPEECH_START%失望啊。%SPEECH_OFF%%randombrother%看着倒下的尸骸说道。他嗤之以鼻并吐了口口水。%SPEECH_ON%但我觉得用失望来形容并不准确。它们就这么躺在那儿，净是骨头和衣服，活像咱们跟衣柜干了一架。没有肉，没有血，让人不爽。可一想到自己真会这么想，我就觉得心里发毛。%SPEECH_OFF%除了承认这话有几分道理，你也无话可说。如果不是为了满足欲望，为什么还要对暴力如此狂热？另一个雇佣兵叫你过去，打断了你严肃的自省。%SPEECH_ON%队长，请过来看看。%SPEECH_OFF%你走过去，看到一颗头骨窝在两片肩甲之间，活像夹在一个丰满南方女人胸前的鸡蛋。据你所知，它的身体其他部分都被摧毁和吹散了。剩下的是一块奢华的胸甲。上面布满了纹路和装饰，有着命运和历史的记载，还镶有红色流苏和由粗硬的毛发制成的梳子。你的手刚一碰到金属，旁边那颗头骨就化为齑粉，随风飘散了。雇佣兵看到这个情形，有点尴尬地耸了耸肩。%SPEECH_ON%如果你有魔力，我不会告诉别人的。%SPEECH_OFF%你用拳头重重地打了一下雇佣兵的肩膀，并告诉他把胸甲收好，留待日后分配。}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "我应该仔细看看那件盔甲。",
					function getResult( _event )
					{
						return "B";
					}

				}
			],
			function start( _event )
			{
			}

		});
		this.m.Screens.push({
			ID = "B",
			Text = "[img]gfx/ui/events/event_101.png[/img]{当弟兄们收拾行装准备离开时，你听到身后传来一个声音。%SPEECH_ON%……从来就不该……%SPEECH_OFF%你转过身，世界在黑暗的隧道中变得更加阴暗，你的人和他们的声音随着黑暗渐渐消失，最后只剩下一位老人、黑暗尽头一星摇曳的光，以及竭力将它举稳的颤抖身影。你慢慢走上前，试图找到说话者。那是个精明的老人，弯着腰，背又弯着，双臂比剑柄还细。你回头看，发现那片黑暗也跟着你向前挪了过来，身后只有无边无际的黑暗。重新望向前时，那个人突然出现在你面前。他看起来十分眼熟，就像你曾经见过但又忘记了的一个人，也许是你在童年时见过的一个濒死的叔叔，你在第四个冬天瞥见过他一眼，那是他的最后一个冬天。他手拿烛台，蜡滴在他的指节上，滚落到他的手腕上。%SPEECH_ON%你从来就不该存在……从来就不该……从来就不该……从来就不该存在，你这个被他们称为伪王的人。%SPEECH_OFF%你在地上醒来。一群雇佣兵用担心的眼神看着你。%SPEECH_ON%你还好吧，队长？%SPEECH_OFF%站起来，你告诉他们你只是短暂地睡了一会儿。你回头看黑色巨石，可以看到方尖碑的反射中只有你一个人的身影。}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "我很好。",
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
	}

	function onUpdateScore()
	{
	}

	function onPrepare()
	{
	}

	function onPrepareVariables( _vars )
	{
	}

	function onDetermineStartScreen()
	{
		return "A";
	}

	function onClear()
	{
	}

});
