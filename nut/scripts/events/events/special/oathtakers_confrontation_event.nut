this.oathtakers_confrontation_event <- this.inherit("scripts/events/event", {
	m = {
		Bro1 = null,
		Bro2 = null,
		Bro3 = null
	},
	function create()
	{
		this.m.ID = "event.oathtakers_confrontation";
		this.m.Title = "在途中……";
		this.m.IsSpecial = true;
		this.m.Screens.push({
			ID = "A",
			Text = "",
			Image = "",
			List = [],
			Characters = [],
			Options = [],
			function start( _event )
			{
				if (this.World.Statistics.getFlags().getAsInt("OathbringerConfrontationTimesDelayed") > 0)
				{
					this.Text = "[img]gfx/ui/events/event_180.png[/img]{渡誓者又来了。其中一人狞笑着上前一步。%SPEECH_ON%执誓者，这次咱们是要让小安瑟姆的预言应验，还是说你又要脱下裤子，往神意上头拉一泡屎？%SPEECH_OFF%你看了看队员们，决定…}";
				}
				else
				{
					this.Text = "[img]gfx/ui/events/event_180.png[/img]{“总有一天我们会再见。”当初他们说这话时语气轻柔，像是老友道别，却带着仇敌才有的那份决绝。他们。渡誓者。此刻就站在你面前，身披闪亮的钢甲，昂首执兵，仿佛是小安瑟姆早逝所引发的仇恨化作了人形。你本以为会有更多人，可眼下只有两人要向 %companyname% 挑战。其中一人上前一步。 你看见小安瑟姆的下颌骨在他的脖子上晃悠。那个渡誓者点点头。%SPEECH_ON%我们分开那天我就知道再次遇到你就只是个时间问题。 我能看出来你们一直在打仗，我们也是一样。 小安瑟姆的预言果然分量十足。天地要让我们最后相会一次，区区强盗或绿皮也休想夺走我们这场仪式。命运庇佑着你我，这场注定的相逢使我们在此之前无往不胜。执誓者。渡誓者。我们来一劳永逸地解决这个分歧吧。 遵照小安瑟姆的谕令，选出你最出色的战士，让我们来看看我们之间谁更有资格维护这神圣的誓言！%SPEECH_OFF%}";
				}

				local roster = this.World.getPlayerRoster().getAll();
				roster.sort(function ( _a, _b )
				{
					local score1 = _event.getBroScore(_a);
					local score2 = _event.getBroScore(_b);

					if (score1 > score2)
					{
						return -1;
					}
					else if (score1 < score2)
					{
						return 1;
					}

					return 0;
				});
				local e = this.Math.min(4, roster.len());

				for( local i = 0; i < e; i = ++i )
				{
					local bro = roster[i];
					this.Options.push({
						Text = "{代表我们出战 | 做我们的勇士 | 夺回安瑟姆的下颌骨 | 杀了这些渡誓者}，" + bro.getName() + ".",
						function getResult( _event )
						{
							_event.m.Bro1 = bro;
							return "B";
						}

					});
					  // [054]  OP_CLOSE          0      5    0    0
				}

				$[stack offset 0].Options.push({
					Text = "我们无法赢得这场战斗。放弃吧。",
					function getResult( _event )
					{
						if (this.World.Statistics.getFlags().getAsInt("OathbringerConfrontationTimesDelayed") > 0)
						{
							return "FightAvoided2";
						}
						else
						{
							return "FightAvoided1";
						}
					}

				});
			}

		});
		this.m.Screens.push({
			ID = "B",
			Text = "",
			Image = "",
			List = [],
			Characters = [],
			Options = [],
			function start( _event )
			{
				this.Characters.push(_event.m.Bro1.getImagePath());

				if (_event.m.Bro2 != null)
				{
					this.Characters.push(_event.m.Bro2.getImagePath());
				}

				this.Text = "[img]gfx/ui/events/event_180.png[/img]渡誓者站在你面前，等你挑选出战的勇士。\n\n";

				if (_event.m.Bro2 != null)
				{
					this.Text += "你已经委派了 " + _event.m.Bro1.getName() + " 和 " + _event.m.Bro2.getName() + "去决斗。还有没有其他人可以帮助夺回小安瑟姆的下颌骨？";
				}
				else
				{
					this.Text += _event.m.Bro1.getName() + " 已准备好出战。派谁与他并肩作战？";
				}

				local raw_roster = this.World.getPlayerRoster().getAll();
				local roster = [];

				foreach( bro in raw_roster )
				{
					if (bro.getID() != _event.m.Bro1.getID() && (_event.m.Bro2 == null || bro.getID() != _event.m.Bro2.getID()) && (_event.m.Bro3 == null || bro.getID() != _event.m.Bro3.getID()))
					{
						roster.push(bro);
					}
				}

				roster.sort(function ( _a, _b )
				{
					local score1 = _event.getBroScore(_a);
					local score2 = _event.getBroScore(_b);

					if (score1 > score2)
					{
						return -1;
					}
					else if (score1 < score2)
					{
						return 1;
					}

					return 0;
				});
				local e = this.Math.min(4, roster.len());

				for( local i = 0; i < e; i = ++i )
				{
					local bro = roster[i];
					this.Options.push({
						Text = "{代表我们出战 | 做我们的勇士 | 夺回安瑟姆的下颌骨 | 杀了这些渡誓者}，" + bro.getName() + ".",
						function getResult( _event )
						{
							if (_event.m.Bro2 == null)
							{
								_event.m.Bro2 = bro;
								return "B";
							}
							else
							{
								_event.m.Bro3 = bro;
								local properties = this.World.State.getLocalCombatProperties(this.World.State.getPlayer().getPos());
								properties.CombatID = "Event";
								properties.Music = this.Const.Music.NobleTracks;
								properties.IsAutoAssigningBases = false;
								properties.Entities = [];
								properties.Entities.push({
									ID = this.Const.EntityType.Oathbringer,
									Variant = 0,
									Row = 0,
									Script = "scripts/entity/tactical/humans/oathbringer",
									Faction = this.Const.Faction.Enemy
								});
								properties.Entities.push({
									ID = this.Const.EntityType.Oathbringer,
									Variant = 0,
									Row = 0,
									Script = "scripts/entity/tactical/humans/oathbringer",
									Faction = this.Const.Faction.Enemy
								});
								properties.Players.push(_event.m.Bro1);
								properties.Players.push(_event.m.Bro2);
								properties.Players.push(_event.m.Bro3);
								properties.IsUsingSetPlayers = true;
								properties.IsFleeingProhibited = true;
								_event.registerToShowAfterCombat("Victory", "Defeat");
								this.World.State.startScriptedCombat(properties, false, false, true);
								return 0;
							}
						}

					});
					  // [145]  OP_CLOSE          0      6    0    0
				}

				$[stack offset 0].Options.push({
					Text = "人选定了。现在去打败那些渡誓者！",
					function getResult( _event )
					{
						local properties = this.World.State.getLocalCombatProperties(this.World.State.getPlayer().getPos());
						properties.CombatID = "Event";
						properties.Music = this.Const.Music.NobleTracks;
						properties.IsAutoAssigningBases = false;
						properties.Entities = [];
						properties.Entities.push({
							ID = this.Const.EntityType.Oathbringer,
							Variant = 0,
							Row = 0,
							Script = "scripts/entity/tactical/humans/oathbringer",
							Faction = this.Const.Faction.Enemy
						});
						properties.Entities.push({
							ID = this.Const.EntityType.Oathbringer,
							Variant = 0,
							Row = 0,
							Script = "scripts/entity/tactical/humans/oathbringer",
							Faction = this.Const.Faction.Enemy
						});
						properties.Players.push(_event.m.Bro1);

						if (_event.m.Bro2 != null)
						{
							properties.Players.push(_event.m.Bro2);
						}

						if (_event.m.Bro3 != null)
						{
							properties.Players.push(_event.m.Bro3);
						}

						properties.IsUsingSetPlayers = true;
						properties.IsFleeingProhibited = true;
						_event.registerToShowAfterCombat("Victory", "Defeat");
						this.World.State.startScriptedCombat(properties, false, false, true);
						return 0;
					}

				});
			}

		});
		this.m.Screens.push({
			ID = "Victory",
			Text = "[img]gfx/ui/events/event_87.png[/img]{两具躯体倒在地上，你总算卸下了心头的大石头。 不过…你原以为会是另一番滋味。 你并非对结果不满意，毕竟渡誓者已经不复存在，但是你还是怅然若失。 这就好像你扑灭了一场即将烧毁你房子的大火，结果却发现你亲手扑灭的大火竟然是你在这个冰冷世界上唯一的温暖和慰藉。%SPEECH_ON%死得好。%SPEECH_OFF%你的一个手下这样说道并朝尸体吐了一口唾沫。 盯着尸体，你意识到自己早已沉迷于追猎，沉迷于挑战，沉迷于不断变强。 一直压在你肩上的哪里是什么威胁，分明是使命的分量。如今，这份使命消失了。%randombrother% 弯腰捡起了小安瑟姆的下颌骨并且递给你。 你拿着它，把这部分拼接到小安瑟姆的颅骨上。 很轻松就拼接上去了，就好像长年的腐蚀磨损都没能使它们分开过。 大家欢呼起来。他们为执誓者欢呼，高喊着你的名字，也为死后终于重归完整的小安瑟姆欢呼。 你最后一次看向渡誓者们并且点了点头。 他们也有目标，显然如此，但现在他们的目标已经完成了。 愿旧神怜悯他们这些异教者的灵魂。}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "让渡誓者去死吧…",
					function getResult( _event )
					{
						return 0;
					}

				}
			],
			function start( _event )
			{
				local brothers = this.World.getPlayerRoster().getAll();
				local found_skull = false;

				foreach( bro in brothers )
				{
					if (this.Math.rand(1, 100) <= 75 || bro.getBackground().getID() == "background.paladin")
					{
						bro.improveMood(2.0, "夺回了小安瑟姆的下颌骨");

						if (bro.getMoodState() > this.Const.MoodState.Neutral)
						{
							this.List.push({
								id = 10,
								icon = this.Const.MoodStateIcon[bro.getMoodState()],
								text = bro.getName() + this.Const.MoodStateEvent[bro.getMoodState()]
							});
						}
					}

					local item = bro.getItems().getItemAtSlot(this.Const.ItemSlot.Accessory);

					if (item != null && item.getID() == "accessory.oathtaker_skull_01")
					{
						this.List.push({
							id = 10,
							icon = "ui/items/" + item.getIcon(),
							text = "你失去了" + item.getName()
						});
						found_skull = true;
						bro.getItems().unequip(item);
					}
				}

				if (!found_skull)
				{
					local stash = this.World.Assets.getStash().getItems();

					foreach( i, item in stash )
					{
						if (item != null && item.getID() == "accessory.oathtaker_skull_01")
						{
							this.List.push({
								id = 10,
								icon = "ui/items/" + item.getIcon(),
								text = "你失去了" + item.getName()
							});
							stash[i] = null;
							found_skull = true;
							break;
						}
					}
				}

				this.World.Assets.getStash().makeEmptySlots(1);
				local item = this.new("scripts/items/accessory/oathtaker_skull_02_item");
				this.World.Assets.getStash().add(item);
				this.List.push({
					id = 10,
					icon = "ui/items/" + item.getIcon(),
					text = "你获得了" + item.getName()
				});
				this.World.Statistics.getFlags().set("OathbringerConfrontationTriggered", true);
			}

		});
		this.m.Screens.push({
			ID = "Defeat",
			Text = "[img]gfx/ui/events/event_87.png[/img]{你难以置信地看着你选择的战士被打倒在地。 一瞬间，你想杀光这些渡誓者。可规矩就是规矩，你不敢违背小安瑟姆关于公平决斗的誓言。 你看着一个渡誓者捡起小安瑟姆的下颌骨，用拇指抵住骨头，然后迅速地把这件圣物掰成两段。%SPEECH_ON%尽管我们赢了，连我们渡誓者也看得出来，双方都有过错。那么，就让这裂痕映照咱们的分裂吧！借由我们，所有人都立下失败誓言，去世间寻找真正信奉誓言的人…%SPEECH_OFF%那个渡誓者透过断骨盯着你，一个死人的谕令庇护着他。%SPEECH_ON%只有当小安瑟姆的指引化为现实，他才能重归完整。%SPEECH_OFF%那个渡誓者转身离开。 你心跳加速，想从背后给他一刀，把安瑟姆的遗骨重新拼好，完成你最终的使命。 但这些念头最终还是全部烟消云散。 这么做会亲手毁掉你最坚定的信仰，让你永受诅咒。你只能望着那个渡誓者离去。你知道，或许终有一天，誓言和所有信徒会重归一统，只是你此生无缘得见了。}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "该死的！",
					function getResult( _event )
					{
						return 0;
					}

				}
			],
			function start( _event )
			{
				local brothers = this.World.getPlayerRoster().getAll();

				foreach( bro in brothers )
				{
					if (this.Math.rand(1, 100) <= 75 || bro.getBackground().getID() == "background.paladin")
					{
						bro.worsenMood(1.5, "战团输给了渡誓者。");

						if (bro.getMoodState() < this.Const.MoodState.Neutral)
						{
							this.List.push({
								id = 10,
								icon = this.Const.MoodStateIcon[bro.getMoodState()],
								text = bro.getName() + this.Const.MoodStateEvent[bro.getMoodState()]
							});
						}
					}
				}

				this.World.Statistics.getFlags().set("OathbringerConfrontationTriggered", true);
			}

		});
		this.m.Screens.push({
			ID = "FightAvoided1",
			Text = "[img]gfx/ui/events/event_180.png[/img]{你的每一根神经都在反抗，但你还是拒绝了这场战斗。现实很简单： %companyname% 没有为这场战斗做好准备。不出所料，执誓者们很不高兴。眼看你把斩杀渡誓者的大好机会白白糟蹋了，他们实在忧心忡忡。至于渡誓者们，你离开时他们还在得意地冲你大笑叫嚣。%SPEECH_ON%执誓者们，小安瑟姆压根就没看上你们！你们说见过他的幻象，那是谎言！你们的存在本身就是谎言！我本想劝你们趁早投奔我们，可我们才不想跟你们这些臭虫扯上关系！%SPEECH_OFF%你祈祷在接下来的日子里，你能够向你的士兵证明你在这里做出了正确的决定。}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "这就是必然。",
					function getResult( _event )
					{
						return 0;
					}

				}
			],
			function start( _event )
			{
				local brothers = this.World.getPlayerRoster().getAll();

				foreach( bro in brothers )
				{
					if (this.Math.rand(1, 100) <= 25 || bro.getBackground().getID() == "background.paladin")
					{
						bro.worsenMood(2.0, "你有机会却拒绝与渡誓者战斗。");

						if (bro.getMoodState() < this.Const.MoodState.Neutral)
						{
							this.List.push({
								id = 10,
								icon = this.Const.MoodStateIcon[bro.getMoodState()],
								text = bro.getName() + this.Const.MoodStateEvent[bro.getMoodState()]
							});
						}
					}
				}

				this.World.Statistics.getFlags().increment("OathbringerConfrontationTimesDelayed");
			}

		});
		this.m.Screens.push({
			ID = "FightAvoided2",
			Text = "[img]gfx/ui/events/event_180.png[/img]{战团还没有准备好。队员们气成这样，你担心他们会弃你而去，可你宁愿他们生气，也不愿看他们送命。你心情沉重，耳边尽是渡誓者的叫骂声，还是再一次下令让战团避战离开。}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "你们还没准备好！",
					function getResult( _event )
					{
						return 0;
					}

				}
			],
			function start( _event )
			{
				local brothers = this.World.getPlayerRoster().getAll();

				foreach( bro in brothers )
				{
					if (this.Math.rand(1, 100) <= 50 || bro.getBackground().getID() == "background.paladin")
					{
						bro.worsenMood(2.5, "你有多次机会，却拒绝与渡誓者战斗。");

						if (bro.getMoodState() < this.Const.MoodState.Neutral)
						{
							this.List.push({
								id = 10,
								icon = this.Const.MoodStateIcon[bro.getMoodState()],
								text = bro.getName() + this.Const.MoodStateEvent[bro.getMoodState()]
							});
						}
					}
				}

				this.World.Statistics.getFlags().increment("OathbringerConfrontationTimesDelayed");
			}

		});
	}

	function getBroScore( bro )
	{
		local bro_score = 0;

		if (bro.getBackground().getID() == "background.paladin")
		{
			bro_score = bro_score + 2;
		}

		if (bro.getLevel() >= 11)
		{
			bro_score = bro_score + 5;
		}
		else if (bro.getLevel() >= 7)
		{
			bro_score = bro_score + 2;
		}
		else if (bro.getLevel() >= 5)
		{
			bro_score = bro_score + 1;
		}
		else
		{
			bro_score = bro_score - 3;
		}

		if (bro.getSkills().hasSkillOfType(this.Const.SkillType.TemporaryInjury))
		{
			bro_score = bro_score - 2;
		}

		if (bro.getItems().getItemAtSlot(this.Const.ItemSlot.Mainhand) == null)
		{
			bro_score = bro_score - 5;
		}

		if (bro.getItems().getItemAtSlot(this.Const.ItemSlot.Body) == null)
		{
			bro_score = bro_score - 5;
		}
		else
		{
			bro.getItems().getItemAtSlot(this.Const.ItemSlot.Body).getCondition() < bro.getItems().getItemAtSlot(this.Const.ItemSlot.Body).getConditionMax() / 2;
		}

		bro_score = bro_score - 2;
		return bro_score;
	}

	function onUpdateScore()
	{
		if (!this.Const.DLC.Paladins)
		{
			return;
		}

		if (this.World.Assets.getOrigin().getID() != "scenario.paladins")
		{
			return;
		}

		if (this.World.Statistics.getFlags().get("OathbringerConfrontationTriggered"))
		{
			return;
		}

		if (this.World.Ambitions.hasActiveAmbition() && (this.World.Ambitions.getActiveAmbition().getID() == "ambition.oath_of_camaraderie" || this.World.Ambitions.getActiveAmbition().getID() == "ambition.oath_of_dominion" || this.World.Ambitions.getActiveAmbition().getID() == "ambition.oath_of_righteousness" || this.World.Ambitions.getActiveAmbition().getID() == "ambition.oath_of_vengeance"))
		{
			return;
		}

		local oathTimer = 6 + this.World.Statistics.getFlags().getAsInt("OathbringerConfrontationTimesDelayed") * 2;

		if (this.World.Assets.getCombatDifficulty() == this.Const.Difficulty.Normal)
		{
			oathTimer = oathTimer + 1;
		}
		else if (this.World.Assets.getCombatDifficulty() == this.Const.Difficulty.Easy)
		{
			oathTimer = oathTimer + 3;
		}

		if (oathTimer > this.World.Statistics.getFlags().getAsInt("OathsCompleted"))
		{
			return;
		}

		local brothers = this.World.getPlayerRoster().getAll();

		if (brothers.len() < 3)
		{
			return;
		}

		this.m.Score = 1000;
	}

	function onPrepare()
	{
	}

	function onPrepareVariables( _vars )
	{
	}

	function onClear()
	{
		this.m.Bro1 = null;
		this.m.Bro2 = null;
		this.m.Bro3 = null;
	}

});
