this.waterwheel_enter_event <- this.inherit("scripts/events/event", {
	m = {},
	function create()
	{
		this.m.ID = "event.location.waterwheel_enter";
		this.m.Title = "当你接近时……";
		this.m.Cooldown = 999999.0 * this.World.getTime().SecondsPerDay;
		this.m.IsSpecial = true;
		this.m.Screens.push({
			ID = "A",
			Text = "[img]gfx/ui/events/event_109.png[/img]{水车在转轴上摇摇晃晃，水斗依次没入水中，舀起一斗斗水。旁边连着一座石屋，烟囱里冒出一团团黑烟。外墙挂着兽皮和捕兽夹，门廊上摆着一把橡木椅。窗户模糊得看不清里面，你却能听见屋里水磨翻转，木构件吱呀作响。你拔出剑，踏上门廊，推开屋门。\n\n屋里只有一个房间，一个男人在里面迎接你。他站在磨槽边，让谷粒从指间流过。他年事已高，身材中等，岁月似乎丝毫无损于他的仪态和身手。壁炉上方挂着一把剑柄，单看那光泽就知道价值不菲。老人见你看得出神，便和蔼地笑了。%SPEECH_ON%只有够格的人才能得到%weapon%的剑柄。陌生人，你还不够格。%SPEECH_OFF%}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "这老头可拦不住我。",
					function getResult( _event )
					{
						return "B";
					}

				},
				{
					Text = "我要怎样才算够格？",
					function getResult( _event )
					{
						return "C";
					}

				}
			],
			function start( _event )
			{
				if (this.World.State.getLastLocation() != null)
				{
					this.World.State.getLastLocation().setVisited(false);
				}
			}

		});
		this.m.Screens.push({
			ID = "B",
			Text = "[img]gfx/ui/events/event_109.png[/img]{你向前迈出一步，威胁那个人要他让路，否则你就要动手。他挥了挥手，你的脚离开了地面。一阵风猛烈地将你撞向墙壁，以至于你听到银器发出的声响，灰尘从天花板上飘落下来。这位老人看着你，就像你踏进他门口那一刻一样平静。%SPEECH_ON%只有够格的人才能拿到它。你明白了吗？%SPEECH_OFF%在这里除了点头赞同别无选择。老人把手垂回身侧，你瘫倒在地上。你拿起剑，确保他理解你只是要将其收起来。你问怎样才算够格。老人再次露出微笑。%SPEECH_ON%我的独生子够格。他出发去讨伐那头巨兽了。替他报仇，你就够格了。%SPEECH_OFF%你被赶出了屋子，门在你的身后砰地一声关上。看来你接了个任务，只是连该往哪个方向去都毫无头绪。}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "我们必须自己解决这个问题。",
					function getResult( _event )
					{
						this.World.Flags.set("IsWaterWheelVisited", true);
						return 0;
					}

				}
			],
			function start( _event )
			{
			}

		});
		this.m.Screens.push({
			ID = "C",
			Text = "[img]gfx/ui/events/event_109.png[/img]{老人凝视着磨坊。他的手抬起来，一团谷粒围绕他的指尖旋转，就像甘蔗芽上的蜜蜂一样。%SPEECH_ON%我的独生子出发去杀那只巨兽。他的侍从把剑柄还给了我，可剑刃却不见了。替我儿子报仇，陌生人，那时你就够格了。%SPEECH_OFF%你问巨兽在哪里，老人又把手伸进磨槽里。%SPEECH_ON%我多么希望知道啊。我相信你会找到的，雇佣兵。%SPEECH_OFF%你的双脚突然沿着地板向后滑去，滑过门廊，直滑到草地上。门砰地关上，再也打不开了。看来你不知不觉地接了个任务，不过也许可以留着顺道再办。}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "我们必须自己解决这个问题。",
					function getResult( _event )
					{
						this.World.Flags.set("IsWaterWheelVisited", true);
						return 0;
					}

				}
			],
			function start( _event )
			{
			}

		});
		this.m.Screens.push({
			ID = "A2",
			Text = "[img]gfx/ui/events/event_109.png[/img]{当你进入时，这位老人已经在等你了。他转身相当迅速，好像被打断了思路。%SPEECH_ON%你可回来了！你成功了吗？你为我的孩子复仇了吗？佣兵，你够格了吗？%SPEECH_OFF%}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "有了这个，我够格了吗？",
					function getResult( _event )
					{
						return "C2";
					}

				}
			],
			function start( _event )
			{
			}

		});
		this.m.Screens.push({
			ID = "B2",
			Text = "[img]gfx/ui/events/event_109.png[/img]{水车在转轴上摇摇晃晃，水斗依次没入水中，舀起一斗斗水。旁边连着一座石屋，烟囱里冒出一团团黑烟。外墙挂着兽皮和捕兽夹，门廊上摆着一把橡木椅。窗户模糊得看不清里面，你却能听见屋里水磨翻转，木构件吱呀作响。你拔出剑，踏上门廊，推开屋门。\n\n屋里只有一个房间，一个男人在里面迎接你。他站在磨槽边，让谷粒从指间流过。他年事已高，身材中等，岁月似乎丝毫无损于他的仪态和身手。壁炉上方挂着一把剑柄，单看那光泽就知道价值不菲。老人见你看得出神，便和蔼地笑了。%SPEECH_ON%只有够格的人才能得到%weapon%的剑柄。替我儿子报了仇，把他的剑刃带回来，这才够格。要办成这件事，你得先找到那头巨兽。%SPEECH_OFF%}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "有了这个，我够格了吗？",
					function getResult( _event )
					{
						return "C2";
					}

				}
			],
			function start( _event )
			{
			}

		});
		this.m.Screens.push({
			ID = "C2",
			Text = "[img]gfx/ui/events/event_109.png[/img]{%weapon%的剑刃颤动起来，嗡嗡作响。你双手将它捧到身前，钢刃在指间微微震颤。老人再次微笑着点点头，将手掌转向悬挂的剑柄。剑柄从架子上升起，飘过房间，来到你手上。它侧转过来，与剑刃相接，橙蓝两色光芒一闪，剑便合为一体。这是你见过的最不可思议的宝剑之一，星月符文沿着血槽闪闪发亮。你抬起头，发现老人的身影正在逐渐淡去，透过他的胸口已经能看到身后的景物。%SPEECH_ON%我儿子的大仇已报。他的灵魂可以安息了，我的也一样。%SPEECH_OFF%你看着完整的宝剑升上半空，旋转着将剑尖朝下。橱柜猛然敞开，一条条皮革飞了出来，与搭扣和绑带紧紧扣合，拼成了一副剑鞘。}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "我要把它带走。",
					function getResult( _event )
					{
						return "D2";
					}

				}
			],
			function start( _event )
			{
				local stash = this.World.Assets.getStash().getItems();

				foreach( i, item in stash )
				{
					if (item != null && item.getID() == "misc.legendary_sword_blade")
					{
						stash[i] = null;
						this.List.push({
							id = 10,
							icon = "ui/items/" + item.getIcon(),
							text = "你失去了一个 " + item.getName()
						});
						break;
					}
				}
			}

		});
		this.m.Screens.push({
			ID = "D2",
			Text = "[img]gfx/ui/events/event_109.png[/img]{然后，%weapon%掉落，你伸手去抓，但一只幽灵般的手将其夺走。你抬头看见老人拔出剑，露出剑身上的火和冰，仿佛他将初升的白昼与阴郁的黑夜都融进了剑身的光彩中。他笑得噎住了。%SPEECH_ON%‘为我的儿子报仇！’‘证明你够格！’尽是些打发傻瓜的把戏。佣兵，你顺着我抛的饵一路追来，干得不错。看在这份上，我会让你死个痛快。%SPEECH_OFF%护肩、护腕和胸甲从磨槽中升起，谷物从它们的表面流下，显露出夸张的形状，金属扭曲，漂浮到老人身边，猛烈地击打他的身体，仿佛要给当初锻造它们的铁砧披上铠甲。这套钢铁盔甲随着它的佩戴者发出笑声而聚合在一起。几只手抓住你的肩膀，把你拖出屋子。%companyname%的弟兄们挡在你身前。老人的幽魂转过头来。%SPEECH_ON%一群傻瓜吗？都给我走，我便饶你们一命。只要把队长留给我，我已答应送他上路了。%SPEECH_OFF%%randombrother%拔出武器，其他的队员紧随其后。老人也举起了那柄泛着暮光的剑。虽然这剑非常真实，但老人的身体像月光下的薄纱幕布一样不断地波动。他叹息着，嘴唇间飘出缕缕蓝色气息。他转过剑刃，使其面对着你。%SPEECH_ON%那么就这样吧。%SPEECH_OFF%}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "战斗！",
					function getResult( _event )
					{
						this.World.State.getLastLocation().setFaction(this.World.FactionManager.getFactionOfType(this.Const.FactionType.Zombies).getID());
						this.World.Events.showCombatDialog(true, true, true);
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
		_vars.push([
			"weapon",
			"旧神之叱"
		]);
	}

	function onDetermineStartScreen()
	{
		local hasBlade = false;
		local hasBeenHereBefore = this.World.Flags.get("IsWaterWheelVisited");
		local items = this.World.Assets.getStash().getItems();

		foreach( item in items )
		{
			if (item != null && item.getID() == "misc.legendary_sword_blade")
			{
				hasBlade = true;
				break;
			}
		}

		if (hasBlade)
		{
			if (hasBeenHereBefore)
			{
				return "A2";
			}
			else
			{
				return "C2";
			}
		}
		else
		{
			return "A";
		}
	}

	function onClear()
	{
	}

});
