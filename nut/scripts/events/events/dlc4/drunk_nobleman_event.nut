this.drunk_nobleman_event <- this.inherit("scripts/events/event", {
	m = {
		Other = null,
		Servant = null,
		Thief = null,
		Townname = null
	},
	function create()
	{
		this.m.ID = "event.drunk_nobleman";
		this.m.Title = "在路上……";
		this.m.Cooldown = 80.0 * this.World.getTime().SecondsPerDay;
		this.m.Screens.push({
			ID = "A",
			Text = "%terrainImage%{行军途中，你们遇见一个醉醺醺的贵族在路上摇摇晃晃。他头发乱如鸟窝，沾满草屑落叶还有疑似鸟粪的污渍，像是被人恶作剧般搅和过。但华贵的丝绸长袍随风飘动，指间的珠宝熠熠生辉。他两手各攥着酒瓶，边哼着胡言乱语的酒馆小调边挥舞酒瓶。\n\n这简直是完美的打劫目标。%randombrother%咂着嘴，眼神活像饿狼盯上肥羊。%SPEECH_ON%我啥也没说啊长官，就是……就是瞅着。好大一块肥肉。就这么在路上晃荡。不过我确实啥也没说。%SPEECH_OFF%你当然明白他在说什么。}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "我们要抢劫他。",
					function getResult( _event )
					{
						return this.Math.rand(1, 100) <= 50 ? "B" : "C";
					}

				}
			],
			function start( _event )
			{
				if (_event.m.Servant != null)
				{
					this.Options.push({
						Text = "为什么他在盯着 %servant%？",
						function getResult( _event )
						{
							return "G";
						}

					});
				}

				if (_event.m.Thief != null)
				{
					this.Options.push({
						Text = "也许%thief%可以减轻他的负担。",
						function getResult( _event )
						{
							return "H";
						}

					});
				}

				this.Options.push({
					Text = "不管他",
					function getResult( _event )
					{
						return 0;
					}

				});
			}

		});
		this.m.Screens.push({
			ID = "B",
			Text = "%terrainImage%{你走近了那个人，帮助他坐了下来。 当他的一个瓶子叮当一声掉在地上，滚到一边去的时候，他咧嘴笑了出来。%SPEECH_ON%谢、嗝、谢谢，先生，就……不，呃，对。%SPEECH_OFF%点着头，你把他的手张开，并朝他的手指上吐了口口水，然后把那些珠宝首饰扒拉了下来，装进包里。 他只是看着，就好像你是一个医生，在治疗疾病而已。 你剩下的佣兵把他扒光，往他身上盖了块山羊皮篷布，然后就不管他了。 当你离开的时候他问你懂不懂喝酒。%SPEECH_ON%这不，这不是什么秘密，但是，先生，酒是个好东西。%SPEECH_OFF%是的，它是。 不幸的是，当你重新回到战团的时候 %randombrother% 报告，有个孩子看到了整个过程，并且一溜烟蹿没影了。 你问他为什么不追上他。 他机智地看着你。%SPEECH_ON%我可不是那种会一溜烟乱蹿的人，先生。%SPEECH_OFF%}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "好好休息吧，陌生人。",
					function getResult( _event )
					{
						return 0;
					}

				}
			],
			function start( _event )
			{
				this.World.Assets.addMoralReputation(-1);
				local f = this.World.FactionManager.getFactionsOfType(this.Const.FactionType.NobleHouse);
				f = f[this.Math.rand(0, f.len() - 1)];
				f.addPlayerRelation(-15.0, "传闻在路上抢劫了一个家族的成员");
				this.List.push({
					id = 10,
					icon = "ui/icons/special.png",
					text = "你与" + f.getName() + "的关系受到了影响"
				});
				local money = this.Math.rand(1, 100);
				this.World.Assets.addMoney(money);
				this.List.push({
					id = 10,
					icon = "ui/icons/asset_money.png",
					text = "你获得了[color=" + this.Const.UI.Color.PositiveEventValue + "]" + money + "[/color]克朗"
				});
				local item = this.new("scripts/items/loot/signet_ring_item");
				this.World.Assets.getStash().add(item);
				this.List.push({
					id = 10,
					icon = "ui/items/" + item.getIcon(),
					text = "你获得了" + this.Const.Strings.getArticle(item.getName()) + item.getName()
				});
				item = this.new("scripts/items/loot/valuable_furs_item");
				this.World.Assets.getStash().add(item);
				this.List.push({
					id = 10,
					icon = "ui/items/" + item.getIcon(),
					text = "你获得了" + this.Const.Strings.getArticle(item.getName()) + item.getName()
				});
			}

		});
		this.m.Screens.push({
			ID = "C",
			Text = "%terrainImage%{你走近了那个人，在一阵连续不断的嗝声中，他摇晃着后退，明显是被吓了一大跳。%SPEECH_ON%唔，你是谁？%SPEECH_OFF%一边告诉他你是个好朋友，你一边接近了他，准备抢走他的所有东西，但是当你走出下一步的同时他的眼睛马上清晰了起来，他扔掉了两个瓶子，并且马上把手伸进他的大衣里取出了一把弩。%SPEECH_ON%别再靠近了，白痴。 我有一帮兄弟就在那边看着呢。 我不想惹上麻烦。 咱们可不想跟佣兵起冲突。咱们在这儿抢的是旅人，还是那种连醉汉都要抢的坏胚子！你们就继续赶路，咱们各干各的，互不耽误，成吗？%SPEECH_OFF%他手里握得不稳，木弩颤得吱吱作响。}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "成交。",
					function getResult( _event )
					{
						return "D";
					}

				},
				{
					Text = "这可不行。",
					function getResult( _event )
					{
						return this.Math.rand(1, 100) <= 50 ? "E" : "F";
					}

				}
			],
			function start( _event )
			{
			}

		});
		this.m.Screens.push({
			ID = "D",
			Text = "%terrainImage%{你点头。%SPEECH_ON%当然可以。我猜你的那些东西都是仿制品，对吧？%SPEECH_OFF%这个人点头。%SPEECH_ON%当然了。这可是%townname%一带最合身的假行头！好了，闲话就扯到这儿吧。 感谢你能够保持克制，但是我们还有工作要做。%SPEECH_OFF%再次点了点头，你祝他们工作顺利。}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "该上路了。",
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
			ID = "E",
			Text = "%terrainImage%{你回头看了看战团，然后在你转回来的时候一并拔出了剑。你把它举了起来，然后砍在了弩上，那人射击了，弩箭擦着你的肩膀飞了过去。 你顺着弩身的木条一剑削断弩弦，随即刺入男人的胸膛。 他顺理成章地倒下了，而你听见了不远处有一帮人在叫喊，但他们已吓得四散奔逃。这种盗贼知道不该跟佣兵交手。你拿走了那个人到目前为止偷走的所有的东西。}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "看看他有什么东西。",
					function getResult( _event )
					{
						return 0;
					}

				}
			],
			function start( _event )
			{
				local money = this.Math.rand(1, 100);
				this.World.Assets.addMoney(money);
				this.List.push({
					id = 10,
					icon = "ui/icons/asset_money.png",
					text = "你获得了[color=" + this.Const.UI.Color.PositiveEventValue + "]" + money + "[/color]克朗"
				});
				local item = this.new("scripts/items/loot/signet_ring_item");
				this.World.Assets.getStash().add(item);
				this.List.push({
					id = 10,
					icon = "ui/items/" + item.getIcon(),
					text = "你获得了" + this.Const.Strings.getArticle(item.getName()) + item.getName()
				});
				item = this.new("scripts/items/loot/valuable_furs_item");
				this.World.Assets.getStash().add(item);
				this.List.push({
					id = 10,
					icon = "ui/items/" + item.getIcon(),
					text = "你获得了" + this.Const.Strings.getArticle(item.getName()) + item.getName()
				});
			}

		});
		this.m.Screens.push({
			ID = "F",
			Text = "%terrainImage%{你回头看了看战团，然后在你转回来的时候一并拔出了剑。 你把它举了起来，然后砍在了弩上，那人射击了，弩箭擦着你的肩膀飞了过去。 你顺着弩身的木条一剑削断弩弦，随即刺入男人的胸膛。 他顺理成章地倒下了，而你听见了不远处有一帮人在叫喊，但他们已吓得四散奔逃。这种盗贼知道不该跟佣兵交手。 不幸的是，越过你肩膀的弩箭击中了 %hurtbro%。他会活下来的，但是那是很严重的伤。}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "看看他有什么东西。",
					function getResult( _event )
					{
						return 0;
					}

				}
			],
			function start( _event )
			{
				this.Characters.push(_event.m.Other.getImagePath());
				local injury = _event.m.Other.addInjury(this.Const.Injury.PiercingBody);
				this.List.push({
					id = 10,
					icon = injury.getIcon(),
					text = _event.m.Other.getName() + " 遭受 " + injury.getNameOnly()
				});
				local item = this.new("scripts/items/loot/signet_ring_item");
				this.World.Assets.getStash().add(item);
				this.List.push({
					id = 10,
					icon = "ui/items/" + item.getIcon(),
					text = "你获得了" + this.Const.Strings.getArticle(item.getName()) + item.getName()
				});
				item = this.new("scripts/items/loot/valuable_furs_item");
				this.World.Assets.getStash().add(item);
				this.List.push({
					id = 10,
					icon = "ui/items/" + item.getIcon(),
					text = "你获得了" + this.Const.Strings.getArticle(item.getName()) + item.getName()
				});
			}

		});
		this.m.Screens.push({
			ID = "G",
			Text = "%terrainImage%{当你接近那个贵族的时候，他睁大了他的眼睛，他指着仆人 %servant%。%SPEECH_ON%只是等一下下，我认识你。%SPEECH_OFF%你看了看身后。他真的认识吗？ 那个贵族用他那像剪刀一样岔开在两边的双腿摇摇晃晃的向前走着。%SPEECH_ON%你是在 %randomtown% 的那个愉快夜晚，我表弟的一个仆人。 你做得很棒！你是最棒的。最棒的。仆人。哈。 好吧，嗝，我看这些破玩意儿你都拿去吧，因为我记得，嗝，我们还没给你解释……啊不，给你结工钱呢。%SPEECH_OFF%贵族卸下了所有值钱的东西，把它们都扔了过来。 他看起来很高兴，因为他从那些东西的重压下解放了出来。%SPEECH_ON%如果你再一次遇见了我的-表弟，让，让他知道，我用，用，壁炉架，杀了他兄弟。 别、别记……嗝……仇啊。%SPEECH_OFF%就这些。}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "之前那活儿你干得不错。",
					function getResult( _event )
					{
						return 0;
					}

				}
			],
			function start( _event )
			{
				this.Characters.push(_event.m.Servant.getImagePath());
				_event.m.Servant.getBaseProperties().Bravery += 2;
				_event.m.Servant.getSkills().update();
				_event.m.Servant.improveMood(1.0, "终于拿到了先前那份活儿的工钱");
				this.List.push({
					id = 16,
					icon = "ui/icons/bravery.png",
					text = _event.m.Servant.getName() + " 获得了 [color=" + this.Const.UI.Color.PositiveEventValue + "]+2[/color] 决心"
				});
				local item = this.new("scripts/items/loot/signet_ring_item");
				this.World.Assets.getStash().add(item);
				this.List.push({
					id = 10,
					icon = "ui/items/" + item.getIcon(),
					text = "你获得了" + this.Const.Strings.getArticle(item.getName()) + item.getName()
				});
			}

		});
		this.m.Screens.push({
			ID = "H",
			Text = "%terrainImage%{当你接近那个醉汉的时候，一声尖锐的口哨声突然打破了路上的寂静。 你和醉汉循声看去，只见小偷%thief%站在那里，手里的武器抵着另一个人的后背。%SPEECH_ON%那家伙不是贵族，甚至可能都没有喝醉。 他们是一伙的，专门伏击或敲诈旅人。他们是强盗，先生。%SPEECH_OFF%你看了回来，却看到那个男人紧张地笑了。 他的口齿突然清晰起来，赶忙解释道。%SPEECH_ON%我们不想抢劫佣兵，先生，我、我、我发誓，一看见你们的剑我就打算坦白了。%SPEECH_OFF%%thief% 叫了出来，他问那些赃物都在哪里。 你看回了那个人，告诉他让他把偷的所有东西都交出来。 他点了点头，并且问你如果他拒绝的话你会不会把他开膛破肚。 你点了点头，告诉他，开膛破肚会留到最后，到时候对他来说简直是种解脱。那家伙赶紧迈开了步子。%SPEECH_ON%是，先生，明白了，先生，这边请。%SPEECH_OFF%} ",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "老贼一下就嗅出了猫腻。",
					function getResult( _event )
					{
						return 0;
					}

				}
			],
			function start( _event )
			{
				this.Characters.push(_event.m.Thief.getImagePath());
				local money = this.Math.rand(1, 100);
				this.World.Assets.addMoney(money);
				this.List.push({
					id = 10,
					icon = "ui/icons/asset_money.png",
					text = "你获得了[color=" + this.Const.UI.Color.PositiveEventValue + "]" + money + "[/color]克朗"
				});
				local item;
				item = this.new("scripts/items/loot/signet_ring_item");
				this.World.Assets.getStash().add(item);
				this.List.push({
					id = 10,
					icon = "ui/items/" + item.getIcon(),
					text = "你获得了" + this.Const.Strings.getArticle(item.getName()) + item.getName()
				});
				item = this.new("scripts/items/loot/silverware_item");
				this.World.Assets.getStash().add(item);
				this.List.push({
					id = 10,
					icon = "ui/items/" + item.getIcon(),
					text = "你获得了" + this.Const.Strings.getArticle(item.getName()) + item.getName()
				});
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

		if (this.Const.DLC.Desert && currentTile.SquareCoords.Y <= this.World.getMapSize().Y * 0.2)
		{
			return;
		}

		if (!this.World.Assets.getStash().hasEmptySlot())
		{
			return;
		}

		local brothers = this.World.getPlayerRoster().getAll();
		local candidates_servant = [];
		local candidates_thief = [];
		local candidates_other = [];

		foreach( bro in brothers )
		{
			if (bro.getSkills().hasSkill("trait.player"))
			{
				continue;
			}

			if (bro.getBackground().getID() == "background.servant" || bro.getBackground().getID() == "background.juggler")
			{
				candidates_servant.push(bro);
			}
			else if (bro.getBackground().getID() == "background.thief")
			{
				candidates_thief.push(bro);
			}
			else
			{
				candidates_other.push(bro);
			}
		}

		if (candidates_other.len() == 0)
		{
			return;
		}

		this.m.Other = candidates_other[this.Math.rand(0, candidates_other.len() - 1)];

		if (candidates_servant.len() != 0)
		{
			this.m.Servant = candidates_servant[this.Math.rand(0, candidates_servant.len() - 1)];
		}

		if (candidates_thief.len() != 0)
		{
			this.m.Thief = candidates_thief[this.Math.rand(0, candidates_thief.len() - 1)];
		}

		this.m.Score = 10;
	}

	function onPrepare()
	{
		local towns = this.World.EntityManager.getSettlements();
		local playerTile = this.World.State.getPlayer().getTile();
		local nearest_town_distance = 999999;
		local nearest_town;

		foreach( t in towns )
		{
			local d = t.getTile().getDistanceTo(playerTile);

			if (d < nearest_town_distance)
			{
				nearest_town_distance = d;
				nearest_town = t;
			}
		}

		this.m.Townname = nearest_town.getName();
	}

	function onPrepareVariables( _vars )
	{
		_vars.push([
			"hurtbro",
			this.m.Other.getNameOnly()
		]);
		_vars.push([
			"servant",
			this.m.Servant ? this.m.Servant.getNameOnly() : ""
		]);
		_vars.push([
			"thief",
			this.m.Thief ? this.m.Thief.getNameOnly() : ""
		]);
		_vars.push([
			"townname",
			this.m.Townname
		]);
	}

	function onClear()
	{
		this.m.Other = null;
		this.m.Servant = null;
		this.m.Thief = null;
		this.m.Townname;
	}

});
