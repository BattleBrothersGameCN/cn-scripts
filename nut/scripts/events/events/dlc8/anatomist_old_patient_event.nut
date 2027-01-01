this.anatomist_old_patient_event <- this.inherit("scripts/events/event", {
	m = {
		Anatomist = null,
		Town = null
	},
	function create()
	{
		this.m.ID = "event.anatomist_old_patient";
		this.m.Title = "%townname%里";
		this.m.Cooldown = 9999.0 * this.World.getTime().SecondsPerDay;
		this.m.Screens.push({
			ID = "A",
			Text = "{[img]gfx/ui/events/event_77.png[/img]{%townname%的居民大多把你和解剖学家们当成了四处游荡的魔鬼。突然，一个男人走下自家门廊，挺直腰杆，大摇大摆地穿过马路，满面笑容地朝解剖学家%anatomist%走来。他一把抓住解剖学家的手，使劲摇晃起来。%SPEECH_ON%他娘的，我就知道你迟早会回来的！不认得我了？好多年前你打这儿经过，那年头咱俩都年轻多了。我背上长了个大肉包，是你给割下来的，打那以后我的日子就好过多了！哎呀，等我一下，千万别走，我马上就回来！%SPEECH_OFF%男人飞快地跑回家。你看了眼%anatomist%，他说他记得这个人。那人脊柱上长了个大瘤子，年轻时的解剖学家靠着钳子、剪刀和好些破布，成功把瘤子切了下来。可惜当时没把那团肉留下来研究，不过那会儿他当大夫的做派跟现在可不一样。男人拿着一件武器回来，双手奉上。%SPEECH_ON%身子一好，我就上了战场，打得还挺不错。可你也知道，人这一辈子总是变了又变。我看你跟这位佣兵在一块儿，想必你也改行了吧。请收下这个。%SPEECH_OFF%解剖学家刚一犹豫，你就亲手把武器接了过来，免得人家转念改了主意。你向那人道谢。他又握了握%anatomist%的手，这才道别。解剖学家目送着他离去。%SPEECH_ON%如今我把他的病情全想起来了，倒是可以拿他做做实验。他背上那个瘤子多半还会再长出来，或许我可以……就……切开来看看……%SPEECH_OFF%你让解剖学家打消解剖本地百姓的念头，重新上路。}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "别的地方有的是黑乎乎的瘤子供你研究。",
					function getResult( _event )
					{
						return 0;
					}

				}
			],
			function start( _event )
			{
				local weapons = [
					"weapons/arming_sword",
					"weapons/winged_mace",
					"weapons/warhammer",
					"weapons/fighting_spear",
					"weapons/fighting_axe",
					"weapons/military_cleaver"
				];
				local weapon = this.new("scripts/items/" + weapons[this.Math.rand(0, weapons.len() - 1)]);
				this.World.Assets.getStash().add(weapon);
				this.List.push({
					id = 10,
					icon = "ui/items/" + weapon.getIcon(),
					text = "你获得了" + weapon.getName()
				});

				if (this.Math.rand(1, 100) <= 75)
				{
					_event.m.Anatomist.improveMood(0.75, "看到了过去工作成功的活生生的证明。");
				}
				else
				{
					_event.m.Anatomist.improveMood(0.5, "一位老病人向他道谢，感激他当年的医治");
				}

				if (_event.m.Anatomist.getMoodState() > this.Const.MoodState.Neutral)
				{
					this.List.push({
						id = 10,
						icon = this.Const.MoodStateIcon[_event.m.Anatomist.getMoodState()],
						text = _event.m.Anatomist.getName() + this.Const.MoodStateEvent[_event.m.Anatomist.getMoodState()]
					});
				}

				this.Characters.push(_event.m.Anatomist.getImagePath());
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
		local anatomistCandidates = [];

		foreach( bro in brothers )
		{
			if (bro.getBackground().getID() == "background.anatomist")
			{
				anatomistCandidates.push(bro);
			}
		}

		if (anatomistCandidates.len() == 0)
		{
			return;
		}

		this.m.Anatomist = anatomistCandidates[this.Math.rand(0, anatomistCandidates.len() - 1)];
		this.m.Town = town;
		this.m.Score = 5;
	}

	function onPrepare()
	{
	}

	function onPrepareVariables( _vars )
	{
		_vars.push([
			"anatomist",
			this.m.Anatomist.getNameOnly()
		]);
		_vars.push([
			"townname",
			this.m.Town.getName()
		]);
	}

	function onClear()
	{
		this.m.Anatomist = null;
		this.m.Town = null;
	}

});
