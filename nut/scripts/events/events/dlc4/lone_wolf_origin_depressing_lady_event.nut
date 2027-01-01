this.lone_wolf_origin_depressing_lady_event <- this.inherit("scripts/events/event", {
	m = {
		Town = null
	},
	function create()
	{
		this.m.ID = "event.lone_wolf_origin_depressing_lady";
		this.m.Title = "%townname%里";
		this.m.Cooldown = 999999.0 * this.World.getTime().SecondsPerDay;
		this.m.Screens.push({
			ID = "A",
			Text = "[img]gfx/ui/events/event_91.png[/img]{路过某个贵族房子的时候，你遇见了一位老妇人。她打量你就像打量着过去的自己。你觉得有点好笑，就问她想要做什么。老妇人微笑着说道。%SPEECH_ON%你到底以为自己在干什么？当个流浪骑士四处游荡，打打杀杀，偶尔再搞几个女人？%SPEECH_OFF%你客客气气地告诉她，你可不只是个四处赶场参加比武的人，而是个正儿八经的雇佣兵。她耸了耸肩，手往贵族房子那边一甩。%SPEECH_ON%那又能怎样？他们可不会接纳你的。你就是个打手，永远只能待在门外。他们让你进，你才能进。这世道，哪有你出人头地的份儿？生来是什么人，一辈子就是什么人。%SPEECH_OFF%}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "日子过成什么样，由我自己决定。",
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
		if (!this.Const.DLC.Wildmen)
		{
			return;
		}

		if (this.World.Assets.getOrigin().getID() != "scenario.lone_wolf")
		{
			return;
		}

		local towns = this.World.EntityManager.getSettlements();
		local nearTown = false;
		local town;
		local playerTile = this.World.State.getPlayer().getTile();

		foreach( t in towns )
		{
			if (t.getTile().getDistanceTo(playerTile) <= 4 && t.isAlliedWithPlayer())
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
		this.m.Score = 25;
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
