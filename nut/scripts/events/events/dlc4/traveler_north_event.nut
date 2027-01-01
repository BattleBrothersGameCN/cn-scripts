this.traveler_north_event <- this.inherit("scripts/events/event", {
	m = {},
	function create()
	{
		this.m.ID = "event.traveler_north";
		this.m.Title = "在路上……";
		this.m.Cooldown = 14.0 * this.World.getTime().SecondsPerDay;
		this.m.Screens.push({
			ID = "A",
			Text = "%terrainImage%{你在冰窟旁边遇见一个人。 他身旁有一根钓竿，尽管环境恶劣，他对你还是很热情。%SPEECH_ON%想聊聊吗，旅行者？ 你看起来不像本地人。%SPEECH_OFF% | 一个披着熊皮的人正在凿冰。 他抬眼看向你，正好凿出的冰块边缘往下一沉，他一拳把它捶进了水里。%SPEECH_ON%来吧，别紧张聊一会。我没恶意。%SPEECH_OFF%}",
			Image = "",
			List = [],
			Options = [
				{
					Text = "今晚到我们的篝火边坐坐吧。",
					function getResult( _event )
					{
						return "B";
					}

				},
				{
					Text = "不，你离远点。",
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
			ID = "B",
			Text = "[img]gfx/ui/events/event_26.png[/img]{你问他北方是否经历过毁灭性战争。他耸耸肩。%SPEECH_ON%嗯，我们之间有分歧。 又是这样又是那样。 但一个世纪以前，由勇士组织起来的一支战团打败了一群亡灵。 噢呀，你的眼神告诉了我你的无知。 如果他们被打败了，很有可能那些亡灵就会涌向南方杀光你们。 不用客气。我敢打赌，你们南方那些花里胡哨的典籍可没教过你这件事。%SPEECH_OFF% | 这人对着钓竿哼了一声点头。%SPEECH_ON%别人说这下面有一条大鱼。 没攻击性，但是大得超乎想象。 我不敢说我亲眼见过，但是有一次，一个巨大的影子从我脚下穿过，就在那边，它一直往前游，游了好久都没游过去。 然后它就消失了。%SPEECH_OFF%你问他是怎么知道它没攻击性呢。他耸耸肩。%SPEECH_ON%因为它什么也没做，只是从这到那然后继续游。%SPEECH_OFF% | 这个人试了试钓竿，接着他蹲下来。 他朝冰面那头点了点头。%SPEECH_ON%白熊会穿过那些地方。 你要小心点。 一点火星子就能把熊挡开，不然你就把鱼扔掉，撒腿开溜。 我认识一个被白熊吃掉的人。 听说熊从他的腿开始吃，对他的哭喊尖叫毫不在乎。 我宁愿割破自己的喉咙，也不愿让那些畜生抓住我。%SPEECH_OFF% | 这个人还算友好，坐在钓竿旁谈起自己族人的秉性。%SPEECH_ON%我到过靠近南方的地方，知道你们觉得我们是野蛮人。 那倒没什么，但事情不止于此，或者该说，没那么多才对。 我们的东西很少。非常少。少得可怜。 不管怎样都要凑合活下去。%SPEECH_OFF%你说北方人频繁来南方只是为了奸淫掳掠。那人耸耸肩。%SPEECH_ON%你们也派兵北上，让我们尝尝南方的正义。挺公平。谁动手都明知会遭到报复。咱们彼此彼此。%SPEECH_OFF% | 当你坐在这家伙旁边时，他抓住一条鱼并把它拉上来。 他用戴着皮手套的手抓住它，然后猛击鱼的头，直到鱼停止扑腾。 他边说边把鱼的内脏掏掉然后撒上盐。%SPEECH_ON%一些北方人想出一个办法来驯服这些巨人，我想你们称呼他们为巨魔。  别问我怎么做的。 每当我听到一个巨人去什么地方，它所做的就只是杀光沿途碰到的人，吃光所有牲畜。%SPEECH_OFF% | 这个人哼了一声，看了看他的钓竿，没有鱼上钩他又叹了口气。%SPEECH_ON%我几年前去过南方。 我也在那待了几年。 所以你们的话我说得这么好。 我在那的时候尝了你们称之为蔬菜的东西。 真够恶心的，南方人还纳闷，我们在这荒原上怎么能长得又高又壮？ 我告诉你，我们不能种那该死的蔬菜。 我们吃的东西全得先杀了才能入口，凡是有心跳的东西，哪个肯轻易让你杀。%SPEECH_OFF% | 友好的北方渔民给你讲述了部落的兴衰。%SPEECH_ON%我想说的是，我们只由强者统治，但强者的健康和体质决定了一切。 当他老了，他就失去了一切。 当他老了，他就输了。 于是，新的强者掌权，部落过往的功业与历史也随之支离破碎。 我的确有点羡慕南方人有更大的使命感，也羡慕你们有能力隐藏自己的权力，把权力藏在别人够不着的地方，这样其他人除了挥剑还需要做的更多才能夺走他的权力。 这种真心话，我只在这儿说，因为这里离我的同胞够远。平时围着篝火，我可绝不会说这些，你明白吗？%SPEECH_OFF%}",
			Image = "",
			List = [],
			Options = [
				{
					Text = "我们需要再来一杯。",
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

		local currentTile = this.World.State.getPlayer().getTile();

		if (!currentTile.HasRoad)
		{
			return;
		}

		if (currentTile.SquareCoords.Y < this.World.getMapSize().Y * 0.8)
		{
			return;
		}

		this.m.Score = 15;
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
