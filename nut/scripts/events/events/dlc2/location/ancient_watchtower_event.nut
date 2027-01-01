this.ancient_watchtower_event <- this.inherit("scripts/events/event", {
	m = {},
	function create()
	{
		this.m.ID = "event.location.ancient_watchtower";
		this.m.Title = "当你接近时……";
		this.m.Cooldown = 999999.0 * this.World.getTime().SecondsPerDay;
		this.m.IsSpecial = true;
		this.m.Screens.push({
			ID = "A",
			Text = "[img]gfx/ui/events/event_108.png[/img]{这座高塔比你见过的任何城堡都要高一倍，而且比任何塔楼都要狭窄。就好像有人拥有建造一座要塞的所有材料，但他们没有建造堡垒，而是建造了高塔。%randombrother%眯着眼睛仰望塔顶。%SPEECH_ON%简直望不到顶啊，长官。都他妈快伸进云里了。%SPEECH_OFF%你拿上地图，带着几个人走进高塔。在里面，你发现一颗玻璃球搁在一座挖空的讲台上，球内残留着些许粉末残渣。也许这是魔力的最后一次释放，你不知道。直觉告诉你，住在这个狭长的庇护所里的人并不总是走楼梯。但你不得不走。攀爬是残酷而漫长的。到了塔顶，你发现另一个球，这个球边缘呈锯齿状，已经破碎，下面有骸骨，旁边有一根折断的法杖。你摇了摇头，走向了箭垛。放眼望去，视野如此辽阔，整个世界似乎都在地平线上弯了起来。这无疑是种奇怪的错觉。你把地形绘在地图上，休息了五分钟，然后下塔。\n\n等你到了塔底，那具骸骨竟也在这儿，法杖就在它身旁，讲台上搁着那颗破碎的玻璃球。所有人都跑出门，你紧随其后。回头看，高塔的大门慢慢地关闭，发出沉重的金属撞击声。}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "好吧，至少我们摸清了这一带的地形。",
					function getResult( _event )
					{
						local radius = 1900.0;
						this.World.uncoverFogOfWar(this.World.State.getPlayer().getPos(), radius);
						local entities = this.World.getAllEntitiesAtPos(this.World.State.getPlayer().getPos(), radius);

						foreach( entity in entities )
						{
							if (entity.isLocation() && entity.m.VisibilityMult > 0.0 && !entity.isDiscovered())
							{
								local location = entity.location;
								location.setDiscovered(true);
								location.onDiscovered();

								if (entity.isHiddenToPlayer() && location.getTypeID() != "location.battlefield")
								{
									this.World.Statistics.getFlags().increment("LocationsDiscovered");

									if (this.World.Retinue.hasFollower("follower.cartographer"))
									{
										this.World.Retinue.getFollower("follower.cartographer").onLocationDiscovered(location);
									}

									this.World.Ambitions.onLocationDiscovered(location);
								}
							}
						}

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
