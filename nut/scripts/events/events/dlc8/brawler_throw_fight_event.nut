this.brawler_throw_fight_event <- this.inherit("scripts/events/event", {
	m = {
		Brawler = null,
		Town = null
	},
	function create()
	{
		this.m.ID = "event.brawler_throw_fight";
		this.m.Title = "%townname%里";
		this.m.Cooldown = 100.0 * this.World.getTime().SecondsPerDay;
		this.m.Screens.push({
			ID = "A",
			Text = "[img]gfx/ui/events/event_51.png[/img]{格斗家%brawler%招呼都没跟你打一声，就擅自报了场搏斗锦标赛，如今已经一路打进了决赛。此前每一场他都在第一回合就轻松打垮对手，成了夺冠的头号热门。\n\n不过，几个很有势力的赌局庄家已经在%brawler%身上赔了一大笔钱，对此很不高兴。他们知道他是你的手下，便请你吩咐%brawler%假装被击倒，故意输掉比赛。作为回报，你能从他们赢的钱里分到一定比例的抽头，那肯定是笔不小的数目……}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "你需要接受失败。",
					function getResult( _event )
					{
						return this.Math.rand(1, 100) <= 50 ? "B" : "C";
					}

				},
				{
					Text = "他不会故意输的。",
					function getResult( _event )
					{
						local outcome = this.Math.rand(1, 100);

						if (outcome <= 39 + _event.m.Brawler.getLevel())
						{
							return "D";
						}
						else if (outcome <= 80)
						{
							return "E";
						}
						else
						{
							return "F";
						}
					}

				},
				{
					Text = "什么？这场比赛干脆别打了！",
					function getResult( _event )
					{
						return "G";
					}

				}
			],
			function start( _event )
			{
				this.Characters.push(_event.m.Brawler.getImagePath());
			}

		});
		this.m.Screens.push({
			ID = "B",
			Text = "[img]gfx/ui/events/event_06.png[/img]{你让 %brawler% 故意输掉比赛。不出所料，他对此不满，但你提醒他，你是战团的队长。虽说打拳是他的事，可既然有人找你谈起了这笔生意，他的事也就成了你的事。他叹了口气并点了点头。\n\n比赛一开始，%brawler%按吩咐挨了几拳，接着吃了一记软绵绵的刺拳，便打着转儿倒下，演了出“当场昏厥”的好戏。观众席上吼声震天，原本不被看好的对手高举双手，欢叫着绕场奔跑。赛后，赌局庄家送来%reward%克朗，酬谢他故意输拳。其中一人瞥了眼%brawler%。%SPEECH_ON%他娘的，伙计，刚才要是有人细看，非得闹翻天不可。你该去学学演戏，那记定胜负的拳头连个婊子的嘴唇都打不破。下次等人家来记后手直拳，或者结结实实的勾拳再倒，成不？%SPEECH_OFF%格斗家笑了笑，笑得很勉强。他为了几枚克朗丢尽了脸。你能听见%townname%某处的镇民正高呼着另一位拳手的名字。}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "他会想开的。",
					function getResult( _event )
					{
						return 0;
					}

				}
			],
			function start( _event )
			{
				this.Characters.push(_event.m.Brawler.getImagePath());
				this.World.Assets.addMoney(400);
				this.List.push({
					id = 10,
					icon = "ui/icons/asset_money.png",
					text = "你获得了[color=" + this.Const.UI.Color.PositiveEventValue + "]400[/color]克朗"
				});
				_event.m.Brawler.worsenMood(0.5, "被告知放水");
				_event.m.Brawler.worsenMood(2.0, "输掉了一场搏斗锦标赛");

				if (_event.m.Brawler.getMoodState() < this.Const.MoodState.Neutral)
				{
					this.List.push({
						id = 10,
						icon = this.Const.MoodStateIcon[_event.m.Brawler.getMoodState()],
						text = _event.m.Brawler.getName() + this.Const.MoodStateEvent[_event.m.Brawler.getMoodState()]
					});
				}
			}

		});
		this.m.Screens.push({
			ID = "C",
			Text = "[img]gfx/ui/events/event_06.png[/img]{你让 %brawler% 故意输掉比赛。不出所料，他对此不满，但你提醒他，你是战团的队长。虽说打拳是他的事，可既然有人找你谈起了这笔生意，他的事也就成了你的事。他叹了口气并点了点头。\n\n当打斗开始后，%brawler%按照指示在被一拳打中后迅速倒下。他倒在场地上，抬眼盯着你，眼中仿佛燃烧着火焰。你示意他别再起来，但他却站起来，很快用一连串的平勾拳和上勾拳将另一位斗士击败。他赢得了比赛，被人群抬出了竞技场。你赶紧追上去找他，结果在一条小巷里发现了他，已被打得面目全非。他冲你露出了一个微笑。%SPEECH_ON%那帮庄家不乐意了，去他妈的。他们早该押我这点儿自尊心的。%SPEECH_OFF%他昏了过去。}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "反正我这阵子算是赌够了。",
					function getResult( _event )
					{
						return 0;
					}

				}
			],
			function start( _event )
			{
				this.Characters.push(_event.m.Brawler.getImagePath());
				_event.m.Brawler.addHeavyInjury();
				this.List.push({
					id = 10,
					icon = "ui/icons/days_wounded.png",
					text = _event.m.Brawler.getName() + "遭受重伤"
				});
				_event.m.Brawler.worsenMood(0.5, "被告知放水");
				_event.m.Brawler.improveMood(2.0, "轻松赢得搏斗锦标赛");

				if (_event.m.Brawler.getMoodState() > this.Const.MoodState.Neutral)
				{
					this.List.push({
						id = 10,
						icon = this.Const.MoodStateIcon[_event.m.Brawler.getMoodState()],
						text = _event.m.Brawler.getName() + this.Const.MoodStateEvent[_event.m.Brawler.getMoodState()]
					});
				}
			}

		});
		this.m.Screens.push({
			ID = "D",
			Text = "[img]gfx/ui/events/event_06.png[/img]{你告诉赌局庄家，%brawler%想怎么打就怎么打。他们不想得罪佣兵，没再争辩，没等你给自己人下注就走了。既然知道有比赛，你便去观战，亲眼看着%brawler%把%townname%最好的格斗家打得落花流水。胜负早就明摆着，所有人都押了%brawler%，这下全都涌去找庄家兑钱。场面一乱，几个赌徒和庄家干脆打了起来。虽然这场比赛没有赚到钱，但%brawler%很高兴能成为%townname%的冠军。}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "很出色！",
					function getResult( _event )
					{
						return 0;
					}

				}
			],
			function start( _event )
			{
				this.Characters.push(_event.m.Brawler.getImagePath());
				local resolve_boost = this.Math.rand(2, 4);
				local initiative_boost = this.Math.rand(2, 4);
				local melee_skill_boost = this.Math.rand(1, 3);
				local melee_defense_boost = this.Math.rand(1, 3);
				_event.m.Brawler.getBaseProperties().Bravery += resolve_boost;
				_event.m.Brawler.getBaseProperties().Initiative += initiative_boost;
				_event.m.Brawler.getBaseProperties().MeleeSkill += melee_skill_boost;
				_event.m.Brawler.getBaseProperties().MeleeDefense += melee_defense_boost;
				_event.m.Brawler.getSkills().update();
				this.List.push({
					id = 16,
					icon = "ui/icons/bravery.png",
					text = _event.m.Brawler.getName() + " 获得了 [color=" + this.Const.UI.Color.PositiveEventValue + "]+" + resolve_boost + "[/color] 决心"
				});
				this.List.push({
					id = 16,
					icon = "ui/icons/initiative.png",
					text = _event.m.Brawler.getName() + " 获得了 [color=" + this.Const.UI.Color.PositiveEventValue + "]+" + initiative_boost + "[/color]主动值"
				});
				this.List.push({
					id = 16,
					icon = "ui/icons/melee_skill.png",
					text = _event.m.Brawler.getName() + " 获得了 [color=" + this.Const.UI.Color.PositiveEventValue + "]+" + melee_skill_boost + "[/color] 近战技能"
				});
				this.List.push({
					id = 16,
					icon = "ui/icons/melee_defense.png",
					text = _event.m.Brawler.getName() + " 获得了 [color=" + this.Const.UI.Color.PositiveEventValue + "]+" + melee_defense_boost + "[/color] 近战防御"
				});
				_event.m.Brawler.improveMood(0.5, "被允许以自己的方式战斗。");
				_event.m.Brawler.improveMood(2.0, "轻松赢得搏斗锦标赛");

				if (_event.m.Brawler.getMoodState() > this.Const.MoodState.Neutral)
				{
					this.List.push({
						id = 10,
						icon = this.Const.MoodStateIcon[_event.m.Brawler.getMoodState()],
						text = _event.m.Brawler.getName() + this.Const.MoodStateEvent[_event.m.Brawler.getMoodState()]
					});
				}
			}

		});
		this.m.Screens.push({
			ID = "E",
			Text = "[img]gfx/ui/events/event_06.png[/img]{你告诉赌局庄家，%brawler%想怎么打就怎么打。他们不想跟佣兵队长纠缠，只是点点头就退开了。不出所料，%brawler%赢了比赛，双方实力悬殊，压根没什么悬念。他成了%townname%的话题，你让他去和农民们一起庆祝。几个小时过去了，你意识到你有一段时间没有见到他了。你走进城里去找他，发现他躺在一个小巷里，膝盖被砸碎了，打前手拳的那只手被锤成了肉泥，眼睛肿得睁不开。你向他喊话并跑过去。他抬起头来。%SPEECH_ON%队长？哎，队长，很高兴听到你的声音。不用担心我，这是值得的。%SPEECH_OFF%他晕了过去。你把他背回战团，寻思着要不要去追杀那几个庄家。可你知道，他们要不是事先安排好了怎么出城跑路，绝不会下这个手。}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "该死。",
					function getResult( _event )
					{
						return 0;
					}

				}
			],
			function start( _event )
			{
				this.Characters.push(_event.m.Brawler.getImagePath());
				local injury = _event.m.Brawler.addInjury(this.Const.Injury.Concussion);
				this.List.push({
					id = 10,
					icon = injury.getIcon(),
					text = _event.m.Brawler.getName() + " 遭受 " + injury.getNameOnly()
				});
				injury = _event.m.Brawler.addInjury([
					{
						ID = "injury.broken_knee",
						Threshold = 0.0,
						Script = "injury_permanent/broken_knee_injury"
					}
				]);
				this.List.push({
					id = 10,
					icon = injury.getIcon(),
					text = _event.m.Brawler.getName() + " 遭受 " + injury.getNameOnly()
				});
				local initiative_boost = this.Math.rand(2, 4);
				local melee_skill_boost = this.Math.rand(1, 3);
				_event.m.Brawler.getBaseProperties().Initiative += initiative_boost;
				_event.m.Brawler.getBaseProperties().MeleeSkill += melee_skill_boost;
				_event.m.Brawler.getSkills().update();
				this.List.push({
					id = 16,
					icon = "ui/icons/initiative.png",
					text = _event.m.Brawler.getName() + " 获得了 [color=" + this.Const.UI.Color.PositiveEventValue + "]+" + initiative_boost + "[/color]主动值"
				});
				this.List.push({
					id = 16,
					icon = "ui/icons/melee_skill.png",
					text = _event.m.Brawler.getName() + " 获得了 [color=" + this.Const.UI.Color.PositiveEventValue + "]+" + melee_skill_boost + "[/color] 近战技能"
				});
				_event.m.Brawler.improveMood(0.5, "被允许以自己的方式战斗。");
				_event.m.Brawler.improveMood(2.0, "轻松赢得搏斗锦标赛");

				if (_event.m.Brawler.getMoodState() > this.Const.MoodState.Neutral)
				{
					this.List.push({
						id = 10,
						icon = this.Const.MoodStateIcon[_event.m.Brawler.getMoodState()],
						text = _event.m.Brawler.getName() + this.Const.MoodStateEvent[_event.m.Brawler.getMoodState()]
					});
				}
			}

		});
		this.m.Screens.push({
			ID = "F",
			Text = "[img]gfx/ui/events/event_06.png[/img]{你告诉赌局庄家，%brawler%想怎么打就怎么打。他们不想得罪佣兵，没再争辩，没等你给自己人下注就走了。既然知道有比赛，你便去观战。%brawler%一开场就左右勾拳连发，压根没把对手的本事放在眼里，连记铺垫的刺拳都没打。对手抱紧架势防守，随后大吼一声，拼命挥出一记勾拳。%brawler%的脑袋猛地转向一旁，当场昏倒在地。观众顿时沸腾起来，至少那些没输掉一大堆克朗的人是这样。一名赌徒边数钱边走到你面前，咧嘴笑道。%SPEECH_ON%最好还是去接你的伙计吧。%SPEECH_OFF%}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "那本来可以更好。",
					function getResult( _event )
					{
						return 0;
					}

				}
			],
			function start( _event )
			{
				this.Characters.push(_event.m.Brawler.getImagePath());
				local injury = _event.m.Brawler.addInjury(this.Const.Injury.Concussion);
				this.List.push({
					id = 10,
					icon = injury.getIcon(),
					text = _event.m.Brawler.getName() + " 遭受 " + injury.getNameOnly()
				});
				_event.m.Brawler.improveMood(0.5, "被允许以自己的方式战斗。");
				_event.m.Brawler.worsenMood(2.0, "在搏斗锦标赛中遭到重创");

				if (_event.m.Brawler.getMoodState() < this.Const.MoodState.Neutral)
				{
					this.List.push({
						id = 10,
						icon = this.Const.MoodStateIcon[_event.m.Brawler.getMoodState()],
						text = _event.m.Brawler.getName() + this.Const.MoodStateEvent[_event.m.Brawler.getMoodState()]
					});
				}
			}

		});
		this.m.Screens.push({
			ID = "G",
			Text = "[img]gfx/ui/events/event_64.png[/img]{你突然宣布%brawler%不再参加比赛。两边都吃了一惊。庄家们擦了擦额头，叹了口气。他们虽赔了不少钱，但至少现在总算有个模糊的由头能止损了。至于%brawler%，他对你的决定大为光火。你跟他解释说%companyname%得让所有弟兄保持最佳状态，好去干佣兵的正经活儿。你不能冒着他在某个乡间冠军争夺战中受伤的风险。}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "还会有很多机会让你战斗，%brawler%。",
					function getResult( _event )
					{
						return 0;
					}

				}
			],
			function start( _event )
			{
				this.Characters.push(_event.m.Brawler.getImagePath());
				_event.m.Brawler.worsenMood(2.0, "没能获准参加搏斗锦标赛");

				if (_event.m.Brawler.getMoodState() < this.Const.MoodState.Neutral)
				{
					this.List.push({
						id = 10,
						icon = this.Const.MoodStateIcon[_event.m.Brawler.getMoodState()],
						text = _event.m.Brawler.getName() + this.Const.MoodStateEvent[_event.m.Brawler.getMoodState()]
					});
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

		local towns = this.World.EntityManager.getSettlements();
		local nearTown = false;
		local town;
		local playerTile = this.World.State.getPlayer().getTile();

		foreach( t in towns )
		{
			if (t.isSouthern() || t.isMilitary())
			{
				continue;
			}

			if (t.getTile().getDistanceTo(playerTile) <= 3 && t.isAlliedWithPlayer())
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

		local brothers = this.World.getPlayerRoster().getAll();
		local brawler_candidates = [];

		foreach( bro in brothers )
		{
			if (bro.getBackground().getID() == "background.brawler" && !bro.getSkills().hasSkill("injury.severe_concussion") && !bro.getSkills().hasSkill("injury.broken_knee"))
			{
				brawler_candidates.push(bro);
			}
		}

		if (brawler_candidates.len() == 0)
		{
			return;
		}

		this.m.Brawler = brawler_candidates[this.Math.rand(0, brawler_candidates.len() - 1)];
		this.m.Town = town;
		this.m.Score = 3 * brawler_candidates.len();
	}

	function onPrepare()
	{
	}

	function onPrepareVariables( _vars )
	{
		_vars.push([
			"brawler",
			this.m.Brawler.getNameOnly()
		]);
		_vars.push([
			"townname",
			this.m.Town.getName()
		]);
		_vars.push([
			"reward",
			400
		]);
	}

	function onClear()
	{
		this.m.Brawler = null;
		this.m.Town = null;
	}

});
