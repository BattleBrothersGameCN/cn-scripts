this.enter_unfriendly_town_event <- this.inherit("scripts/events/event", {
	m = {
		Town = null
	},
	function create()
	{
		this.m.ID = "event.enter_unfriendly_town";
		this.m.Title = "%townname%里";
		this.m.Cooldown = 21.0 * this.World.getTime().SecondsPerDay;
		this.m.Screens.push({
			ID = "A",
			Text = "[img]gfx/ui/events/event_43.png[/img]{%townname%的{居民 | 市民 | 农民 | 平民 | 镇民}这样迎接你——{几枚臭鸡蛋飞来，扔得又快又准，让你不禁觉得这些人并不欢迎你。 | 附近的树上吊着一个涂了焦油又粘满羽毛的人偶，正来回摇晃。 它的脸与你的脸非常像，但你认为这只不过是个巧合。 | 几个吵闹的孩子，毫无疑问是被父母放出来做坏事的，在成人世界里，这样做会引起一定程度的暴力回应。 当这些小崽子追着你制造混乱的时候，你命令手下动脚招呼。 一顿猛踹赶走了这些小杂种，但是这又能管用多久呢？ | 一个照着你的模样做成的木偶正在燃烧。 农民们把它扔到猪槽里灭火。 他们围成一圈，确保你不会看到木偶的残骸。}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "我不能在这里待下去了。",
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

			if (t.getTile().getDistanceTo(playerTile) <= 3 && t.isAlliedWithPlayer() && t.getFactionOfType(this.Const.FactionType.Settlement).getPlayerRelation() <= 35)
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
