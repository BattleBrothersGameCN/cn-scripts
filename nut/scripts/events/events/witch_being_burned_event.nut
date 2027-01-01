this.witch_being_burned_event <- this.inherit("scripts/events/event", {
	m = {
		Witchhunter = null,
		Townname = null
	},
	function create()
	{
		this.m.ID = "event.witch_being_burned";
		this.m.Title = "%townname%里";
		this.m.Cooldown = 50.0 * this.World.getTime().SecondsPerDay;
		this.m.Screens.push({
			ID = "A",
			Text = "[img]gfx/ui/events/event_79.png[/img]{你信步走进 %townname%，正看见一具仍冒着烟的尸体从绑着它的焦黑木桩上向前栽倒。 几个市民从你身边经过，正为一个女巫的死欢呼。 你手下的女巫猎人 %witchhunter% 想知道这人究竟是不是女巫，便走上前去检查尸体。他叹了口气，回头看着你，摇了摇头。 | %townname% 的人们用可怕的尖叫声欢迎你。 镇中心有三名镇民正在受火刑。他们脚下的火越烧越旺，火舌舔上脚掌，又顺着双腿往上爬，他们大声呼喊救命希望人们怜悯，人们却用投掷石块来回应。\n\n你正要拔剑制止这场暴行，女巫猎人 %witchhunter_short% 拉住了你的手。 他摇摇头，指着燃烧的人。 很快乞求声停止了，三个受害者张大嘴巴，发出轰隆隆的声音，人群鸦雀无声，就连脚下火焰的噼啪声都听不见了。三人用低沉嘶哑的嗓音齐声说道。%SPEECH_ON%凡目睹我等殒命之人，也必殒命！%SPEECH_OFF%三人的身子突然往前一栽，仿佛瞬间断了气。皮肉烧灼的噼啪声又持续响了起来。女巫猎人命令大家移开视线，你也赶紧照做。身后再次传来尖叫，这次却是镇民们自己发出的。很长一段时间里，你都忘不了这一刻。}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "这是什么…？",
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
		local foundTown = false;

		foreach( t in towns )
		{
			if (t.isMilitary() || t.isSouthern() || t.getSize() > 2)
			{
				continue;
			}

			if (t.getTile().getDistanceTo(playerTile) <= 3 && t.isAlliedWithPlayer())
			{
				foundTown = true;
				this.m.Townname = t.getNameOnly();
				break;
			}
		}

		if (!foundTown)
		{
			return;
		}

		local brothers = this.World.getPlayerRoster().getAll();
		local witchhunter_candidates = [];

		foreach( bro in brothers )
		{
			if (bro.getBackground().getID() == "background.witchhunter")
			{
				witchhunter_candidates.push(bro);
			}
		}

		if (witchhunter_candidates.len() == 0)
		{
			return;
		}

		this.m.Witchhunter = witchhunter_candidates[this.Math.rand(0, witchhunter_candidates.len() - 1)];
		this.m.Score = 25;
	}

	function onPrepare()
	{
	}

	function onPrepareVariables( _vars )
	{
		_vars.push([
			"witchhunter",
			this.m.Witchhunter.getName()
		]);
		_vars.push([
			"witchhunter_short",
			this.m.Witchhunter.getNameOnly()
		]);
		_vars.push([
			"townname",
			this.m.Townname
		]);
	}

	function onClear()
	{
		this.m.Witchhunter = null;
		this.m.Townname = "";
	}

});
