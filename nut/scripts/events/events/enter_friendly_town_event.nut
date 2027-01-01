this.enter_friendly_town_event <- this.inherit("scripts/events/event", {
	m = {
		Town = null
	},
	function create()
	{
		this.m.ID = "event.enter_friendly_town";
		this.m.Title = "%townname%里";
		this.m.Cooldown = 21.0 * this.World.getTime().SecondsPerDay;
		this.m.Screens.push({
			ID = "A",
			Text = "[img]gfx/ui/events/event_85.png[/img]{你的到来似乎成了 %townname% 的一件喜事。 镇上的一位议员向你问好，提供点心。 | %townname% 对你照顾他们的生意表示了感谢，因此他们给你和弟兄们端来一盘茶点。%randombrother% 一口气灌下好几杯酒，纤秀的侍女看得目瞪口呆。 他擦了擦嘴。%SPEECH_ON%谢谢啊。请再来点。%SPEECH_OFF% | %townname% 的生意一直很好，而那里的人似乎越来越感激你：今天你们一到，他们便送上了 { 大量无用的口头感谢 | 暴风雨般的称颂 | 一大堆对你来说没啥用的鲜花 | 一些小饰品和杂物，你趁农民们没注意就扔了 | 一盘被你的队员们迅速干掉的啤酒 | 一桶被你的队员们口无遮拦地批评为“木头味道”的啤酒 | 几桩求婚，你都彬彬有礼地谢绝了 | 几桩求婚，你唯恐拒绝得不够快 | 镇上出了名的丑姑娘的求婚。她那张脸能让日晷都停转，你谢绝了 | 一场短暂的庆祝，几个人语无伦次地喊着，听语气倒是很高兴 | 几下拍在你背上的大巴掌。 你提醒他们下次这么干可能会被剁手 | 一些孤儿。 你不知道是什么让他们产生了你会接受这样一份礼物的想法，总之你把孩子们送回了他们悲伤的家 -- 也被称为街道}。}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "每次来 %townname% 都很愉快。",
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
		if (!this.World.getTime().IsDaytime)
		{
			return;
		}

		local towns = this.World.EntityManager.getSettlements();
		local playerTile = this.World.State.getPlayer().getTile();
		local nearTown = false;
		local town;

		foreach( t in towns )
		{
			if (t.isMilitary() || t.isSouthern())
			{
				continue;
			}

			if (t.getTile().getDistanceTo(playerTile) <= 3 && t.isAlliedWithPlayer() && t.getFactionOfType(this.Const.FactionType.Settlement).getPlayerRelation() > 80)
			{
				nearTown = true;
				town = t;
				break;
			}
		}

		if (!nearTown)
		{
			return;
		}

		this.m.Town = town;
		this.m.Score = 15;
	}

	function onPrepare()
	{
	}

	function onPrepareVariables( _vars )
	{
		_vars.push([
			"townname",
			this.m.Town.getName()
		]);
	}

	function onClear()
	{
		this.m.Town = null;
	}

});
