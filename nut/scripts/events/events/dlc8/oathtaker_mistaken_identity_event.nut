this.oathtaker_mistaken_identity_event <- this.inherit("scripts/events/event", {
	m = {
		Oathtaker = null,
		Town = null
	},
	function create()
	{
		this.m.ID = "event.oathtaker_mistaken_identity";
		this.m.Title = "%townname%里";
		this.m.Cooldown = 70.0 * this.World.getTime().SecondsPerDay;
		this.m.Screens.push({
			ID = "A",
			Text = "%townImage%{一个男孩突然跑向战团，一把抱住%oathtaker%的腿，几乎整个人都挂在上面。执誓者满脸困惑，问这小不点是不是迷路了。男孩往后一蹦。%SPEECH_ON%迷路？才没有！我还以为再也见不到你们这样的人了，大名鼎鼎的渡誓者！%SPEECH_OFF%%oathtaker%眼角一抽，手紧紧攥住武器柄。你都没弄清他是何时开始吼叫的，也没看清男孩是怎么就被打青了眼圈，倒在地上的。执誓者的义愤犹如一道神圣怒雷，轰然炸开。你眼看着他把男孩摁进泥里，口沫横飞地咆哮着，自己是执誓者，才不是什么可憎、丑陋又毫无荣誉的渡誓者。他把男孩的脸按在草地上，又把人拖进一堆马粪，像拉雪橇一样垫着一坨坨粪球拖过整条路，直到男孩哭叫着逃命去了。完事后，%oathtaker%直起腰，整理衣装，重新佩好歪斜的武器。%SPEECH_ON%队长，咱们离开这个满是肮脏败类的鬼地方吧。%SPEECH_OFF%他大摇大摆地走了。你转过身，发现镇民们都惊恐地盯着你。}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "这基本上就是看起来的样子。",
					function getResult( _event )
					{
						return 0;
					}

				}
			],
			function start( _event )
			{
				this.Characters.push(_event.m.Oathtaker.getImagePath());
				this.World.Assets.addMoralReputation(-1);
				local f = _event.m.Town.getFactionOfType(this.Const.FactionType.Settlement);
				f.addPlayerRelation(this.Const.World.Assets.RelationMinorOffense, "你的一个士兵打了一个孩子。");
				_event.m.Oathtaker.worsenMood(2.0, "被误认为是一名渡誓者。");

				if (_event.m.Oathtaker.getMoodState() < this.Const.MoodState.Neutral)
				{
					this.List.push({
						id = 10,
						icon = this.Const.MoodStateIcon[_event.m.Oathtaker.getMoodState()],
						text = _event.m.Oathtaker.getName() + this.Const.MoodStateEvent[_event.m.Oathtaker.getMoodState()]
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

		if (!this.World.getTime().IsDaytime)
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
		local oathtaker_candidates = [];

		foreach( bro in brothers )
		{
			if (bro.getBackground().getID() == "background.paladin")
			{
				oathtaker_candidates.push(bro);
			}
		}

		if (oathtaker_candidates.len() == 0)
		{
			return;
		}

		this.m.Oathtaker = oathtaker_candidates[this.Math.rand(0, oathtaker_candidates.len() - 1)];
		this.m.Town = town;
		this.m.Score = 3 * oathtaker_candidates.len();
	}

	function onPrepare()
	{
	}

	function onPrepareVariables( _vars )
	{
		_vars.push([
			"oathtaker",
			this.m.Oathtaker.getName()
		]);
		_vars.push([
			"townname",
			this.m.Town.getName()
		]);
	}

	function onClear()
	{
		this.m.Oathtaker = null;
		this.m.Town = null;
	}

});
