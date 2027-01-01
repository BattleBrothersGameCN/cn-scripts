this.wildman_offers_mushrooms_event <- this.inherit("scripts/events/event", {
	m = {
		Wildman = null,
		OtherGuy = null
	},
	function create()
	{
		this.m.ID = "event.wildman_offers_mushrooms";
		this.m.Title = "在途中……";
		this.m.Cooldown = 100.0 * this.World.getTime().SecondsPerDay;
		this.m.Screens.push({
			ID = "A",
			Text = "[img]gfx/ui/events/event_25.png[/img]你在一棵大树底下乘凉。 不知怎么的，一束阳光穿透了层层树冠，刺得你睁不开眼。你起身想换个地方，正碰上野人 %wildman%。他递来一把不知能不能吃的东西，有蘑菇、花瓣、浆果。他哼了一声，把手往你脸前凑了凑。",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "当然，%wildman%，我要一些。",
					function getResult( _event )
					{
						return "B";
					}

				},
				{
					Text = "呃，不用了，谢谢。",
					function getResult( _event )
					{
						return 0;
					}

				}
			],
			function start( _event )
			{
				this.Characters.push(_event.m.Wildman.getImagePath());
			}

		});
		this.m.Screens.push({
			ID = "B",
			Text = "[img]gfx/ui/events/event_25.png[/img]令人惊讶的是，这些森林食物实际上相当不错。 甜，但不太甜，并带有一丝橡木的味道。 你谢、谢了野人送的礼。他升得好高好高，升上了天，万物的天，摇晃着他那两根树、树枝。先前你居然把它们错当成人的胳膊，还以为是用来干人事的。他一开口，嘴里就下起了猫雨。他的舌头是一门语言，由一颗颗大理石纹的字母组成，飘在他唇前，一声……一声……一声长叹就是一句话。你很领他的情，冲他喂了喂……挥了挥手，但发现你的每根手指也是一只手，你竟然以前从来都没发现。 你的信仰受到了巨大的冲击，你童年的记忆充斥着飞逝的脚步，摇曳着你的婴儿床，你的领地，你的城堡。 都是假的。所有的一切！黑暗降临了。黑暗在微笑。\n\n你醒来时躺在地上，%otherguy% 轻轻地用一块湿毛巾擦着你的额头。%SPEECH_ON%他醒了！你没事吧？%SPEECH_OFF%你不太记得发生了什么事，但你的理智却在拼命地告诉你不要问。 你只是点头回应，然后带着你的人继续前进。",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "今天，我学到了一些东西。",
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
		local currentTile = this.World.State.getPlayer().getTile();

		if (currentTile.Type != this.Const.World.TerrainType.Forest && currentTile.Type != this.Const.World.TerrainType.LeaveForest)
		{
			return;
		}

		local brothers = this.World.getPlayerRoster().getAll();
		local candidates_wildman = [];
		local candidates_other = [];

		foreach( bro in brothers )
		{
			if (bro.getSkills().hasSkill("trait.player"))
			{
				continue;
			}

			if (bro.getBackground().getID() == "background.wildman")
			{
				candidates_wildman.push(bro);
			}
			else
			{
				candidates_other.push(bro);
			}
		}

		if (candidates_wildman.len() == 0)
		{
			return;
		}

		if (candidates_other.len() == 0)
		{
			return;
		}

		this.m.Wildman = candidates_wildman[this.Math.rand(0, candidates_wildman.len() - 1)];
		this.m.OtherGuy = candidates_other[this.Math.rand(0, candidates_other.len() - 1)];
		this.m.Score = candidates_wildman.len() * 10;
	}

	function onPrepare()
	{
	}

	function onPrepareVariables( _vars )
	{
		_vars.push([
			"wildman",
			this.m.Wildman.getNameOnly()
		]);
		_vars.push([
			"otherguy",
			this.m.OtherGuy.getName()
		]);
	}

	function onDetermineStartScreen()
	{
		return "A";
	}

	function onClear()
	{
		this.m.Wildman = null;
		this.m.OtherGuy = null;
	}

});
