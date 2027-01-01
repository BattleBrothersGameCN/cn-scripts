this.anatomist_helps_blighted_guy_1_event <- this.inherit("scripts/events/event", {
	m = {
		Anatomist = null,
		Dude = null
	},
	function create()
	{
		this.m.ID = "event.anatomist_helps_blighted_guy_1";
		this.m.Title = "在路上...";
		this.m.Cooldown = 9999.0 * this.World.getTime().SecondsPerDay;
		this.m.Screens.push({
			ID = "A",
			Text = "[img]gfx/ui/events/event_53.png[/img]{你撞见有人在活埋一个男人。你之所以这么断定，是因为这人虽像个死人一样被捆得严严实实，却还在为这事大喊大叫。你询问发生了什么事情，其中一个掘墓人转身向你伸出一只手。%SPEECH_ON%离他远点。这个人被感染了，任何他碰过的人都会被感染。我们不想染病，想必你们也不想。%SPEECH_OFF%那个男人呼救着，又一团土落在他身上。他试图爬出坑来，但是一个掘墓人一脚把他踹了回去。踢人者还抱怨要烧掉他最喜欢的靴子。%anatomist%走过来，压低声音告诉你，这个男人有一种皮肤病，看起来像麻风或瘟疫，但实际上是良性的。你问他是否确定，他点了点头，却又迟疑地竖起一根手指。%SPEECH_ON%当然，我也可能错了。如果我错了，他身上的疫病就真有可能传染给我们所有人。不过活埋一个人嘛，我觉得这么干，怎么说呢，缺乏科学依据。%SPEECH_OFF%}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "那么我们要帮他。",
					function getResult( _event )
					{
						return this.Math.rand(1, 100) <= 50 ? "B" : "C";
					}

				},
				{
					Text = "这不是我们的问题。",
					function getResult( _event )
					{
						return 0;
					}

				}
			],
			function start( _event )
			{
				this.Characters.push(_event.m.Anatomist.getImagePath());
			}

		});
		this.m.Screens.push({
			ID = "B",
			Text = "[img]gfx/ui/events/event_88.png[/img]{你拔出剑，命令掘墓人停下。他们用难以置信的眼神看着你。其中一人指着坟墓中的那个人。%SPEECH_ON%你没听到吗？这个家伙染了瘟疫。我们在这里做的或许看起来不对，可是——%SPEECH_OFF%你用剑指了指那个掘墓人，他就安静了下来。你叫坑里的人跳出来。他刚一出来，掘墓人们就放下了铲子，退了开去。他们说这人就归你了。这个据说有传染病的人走近了，他依然很害怕，显然拿不准救他的人对他的打算，会不会比想活埋他的人好到哪儿去。%anatomist%出面照看他，你们慢慢撤了回去。解剖学家说，这个人生病了，但不严重，他会慢慢好起来。不过，他现在需要休息。}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "行吧。",
					function getResult( _event )
					{
						this.World.getPlayerRoster().add(_event.m.Dude);
						this.World.getTemporaryRoster().clear();
						_event.m.Dude.onHired();
						return 0;
					}

				},
				{
					Text = "我们不需要其他人。",
					function getResult( _event )
					{
						this.World.getTemporaryRoster().clear();
						return "D";
					}

				}
			],
			function start( _event )
			{
				local roster = this.World.getTemporaryRoster();
				_event.m.Dude = roster.create("scripts/entity/tactical/player");
				_event.m.Dude.setStartValuesEx([
					"vagabond_background"
				], false);
				_event.m.Dude.setTitle("");
				_event.m.Dude.getFlags().set("IsSpecial", true);
				_event.m.Dude.getBackground().m.RawDescription = "" + _event.m.Anatomist.getNameOnly() + "救下了他。因为得了怪病，%name%差点被活埋。现在他可以一边享受他的怪病，一边给解剖学家当小白鼠了。离我远点，谢谢。";
				_event.m.Dude.getBackground().buildDescription(true);
				_event.m.Dude.m.Talents = [];
				local talents = _event.m.Dude.getTalents();
				talents.resize(this.Const.Attributes.COUNT, 0);
				talents[this.Const.Attributes.MeleeSkill] = 2;
				talents[this.Const.Attributes.MeleeDefense] = 2;
				talents[this.Const.Attributes.Bravery] = 2;
				_event.m.Dude.m.Attributes = [];
				_event.m.Dude.fillAttributeLevelUpValues(this.Const.XP.MaxLevelWithPerkpoints - 1);

				if (_event.m.Dude.getItems().getItemAtSlot(this.Const.ItemSlot.Mainhand) != null)
				{
					_event.m.Dude.getItems().getItemAtSlot(this.Const.ItemSlot.Mainhand).removeSelf();
				}

				if (_event.m.Dude.getItems().getItemAtSlot(this.Const.ItemSlot.Offhand) != null)
				{
					_event.m.Dude.getItems().getItemAtSlot(this.Const.ItemSlot.Offhand).removeSelf();
				}

				if (_event.m.Dude.getItems().getItemAtSlot(this.Const.ItemSlot.Head) != null)
				{
					_event.m.Dude.getItems().getItemAtSlot(this.Const.ItemSlot.Head).removeSelf();
				}

				if (_event.m.Dude.getItems().getItemAtSlot(this.Const.ItemSlot.Body) != null)
				{
					_event.m.Dude.getItems().getItemAtSlot(this.Const.ItemSlot.Body).removeSelf();
				}

				_event.m.Dude.worsenMood(1.5, "因患病差点被活埋");
				local i = this.new("scripts/skills/injury/sickness_injury");
				i.addHealingTime(8);
				_event.m.Dude.getSkills().add(i);
				_event.m.Dude.getFlags().set("IsMilitiaCaptain", true);
				this.Characters.push(_event.m.Anatomist.getImagePath());
				this.Characters.push(_event.m.Dude.getImagePath());
			}

		});
		this.m.Screens.push({
			ID = "C",
			Text = "[img]gfx/ui/events/event_18.png[/img]{救人还从没救得这么不情愿过。你叹了口气，拔出剑来，下令掘墓人立刻住手。他们扶着铁铲看过来，眉毛挑得老高。%SPEECH_ON%什么？你们没听到吗？这家伙染了瘟疫！%SPEECH_OFF%%anatomist%走上前，挥手让他们退开。你点点头，示意掘墓人照做。解剖学家把那个人拉出坟坑，不过你注意到他事先把袖子和手都裹了起来。他被扶回了战团。这个人转过身来感谢你的时候，%anatomist%一锤子砸在他后脑勺上，把他砸得昏死过去。解剖学家随即蹲下，切开他的手臂，割下一块肉才退到一旁。%SPEECH_ON%这东西足够我们研究了，我相信。%SPEECH_OFF%你问他这人是不是真有病。解剖学家点了点头。%SPEECH_ON%当然，但与其让他进坟墓像个蠕虫一样死去，倒不如让他在生病时也做点有用的事情。当然，他现在可以去死了。这世上他也没什么好留恋的了。%SPEECH_OFF%这个人在地上打滚发出呻吟声。听见他靴子里有叮当声，你脱下靴子，发现里面藏着一些克朗。你一度想给他个痛快，转念一想，既然出了坟坑，要怎么回去就由他自己决定吧。钱你倒是拿走了。}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "祝你好运，老兄。",
					function getResult( _event )
					{
						return 0;
					}

				}
			],
			function start( _event )
			{
				_event.m.Anatomist.improveMood(1.0, "得以研究一种不同寻常的疫病。");

				if (_event.m.Anatomist.getMoodState() >= this.Const.MoodState.Neutral)
				{
					this.List.push({
						id = 10,
						icon = this.Const.MoodStateIcon[_event.m.Anatomist.getMoodState()],
						text = _event.m.Anatomist.getName() + this.Const.MoodStateEvent[_event.m.Anatomist.getMoodState()]
					});
				}

				_event.m.Anatomist.addXP(200, false);
				_event.m.Anatomist.updateLevel();
				this.List.push({
					id = 16,
					icon = "ui/icons/xp_received.png",
					text = _event.m.Anatomist.getName() + " 获得了 [color=" + this.Const.UI.Color.PositiveEventValue + "]+200[/color] 经验值"
				});
				this.World.Assets.addMoney(45);
				this.List.push({
					id = 10,
					icon = "ui/icons/asset_money.png",
					text = "你获得了[color=" + this.Const.UI.Color.PositiveEventValue + "]45[/color]克朗"
				});
				this.Characters.push(_event.m.Anatomist.getImagePath());
			}

		});
		this.m.Screens.push({
			ID = "D",
			Text = "[img]gfx/ui/events/event_04.png[/img]{你告诉这个人说%companyname%不需要更多的佣兵。你还暗示他在离开之前，也许应该考虑给你们点谢礼。他点了点头，脱下了他的靴子，里面果然藏着金币。你拿不准他得的是什么病，便让他把硬币在草地上蹭一蹭，再用脚踢过来。他照办了，点点头。%SPEECH_ON%好吧。多谢你们了。路上多保重。%SPEECH_OFF%}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "也祝你好运。",
					function getResult( _event )
					{
						return 0;
					}

				}
			],
			function start( _event )
			{
				this.World.Assets.addMoney(65);
				this.List.push({
					id = 10,
					icon = "ui/icons/asset_money.png",
					text = "你获得了[color=" + this.Const.UI.Color.PositiveEventValue + "]65[/color]克朗"
				});

				if (this.Math.rand(1, 100) < 75)
				{
					_event.m.Anatomist.worsenMood(0.75, "没能获准研究一种怪病");
				}
				else
				{
					_event.m.Anatomist.worsenMood(0.5, "没能获准救助病人");
				}
			}

		});
	}

	function onUpdateScore()
	{
		if (!this.Const.DLC.Paladins)
		{
			return;
		}

		if (this.World.Assets.getOrigin().getID() != "scenario.anatomists")
		{
			return;
		}

		local currentTile = this.World.State.getPlayer().getTile();

		if (!currentTile.HasRoad)
		{
			return;
		}

		local brothers = this.World.getPlayerRoster().getAll();
		local anatomist_candidates = [];

		foreach( bro in brothers )
		{
			if (bro.getBackground().getID() == "background.anatomist")
			{
				anatomist_candidates.push(bro);
			}
		}

		if (anatomist_candidates.len() > 0)
		{
			this.m.Anatomist = anatomist_candidates[this.Math.rand(0, anatomist_candidates.len() - 1)];
		}
		else
		{
			return;
		}

		this.m.Score = 5 + anatomist_candidates.len();
	}

	function onPrepare()
	{
	}

	function onPrepareVariables( _vars )
	{
		_vars.push([
			"anatomist",
			this.m.Anatomist.getName()
		]);
	}

	function onClear()
	{
		this.m.Anatomist = null;
		this.m.Dude = null;
	}

});
