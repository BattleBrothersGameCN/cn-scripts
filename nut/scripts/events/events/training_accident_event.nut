this.training_accident_event <- this.inherit("scripts/events/event", {
	m = {
		ClumsyGuy = null,
		OtherGuy1 = null,
		OtherGuy2 = null
	},
	function create()
	{
		this.m.ID = "event.training_accident";
		this.m.Title = "露营时……";
		this.m.Cooldown = 16.0 * this.World.getTime().SecondsPerDay;
		this.m.Screens.push({
			ID = "A",
			Text = "",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "至少他没有杀死自己。",
					function getResult( _event )
					{
						return 0;
					}

				}
			],
			function start( _event )
			{
				this.Characters.push(_event.m.ClumsyGuy.getImagePath());
				local r = this.Math.rand(1, 6);
				local injury;

				if (r == 1)
				{
					this.Text = "[img]gfx/ui/events/event_19.png[/img] 训练时，一向不怎么灵巧的 %clumsyguy% 竟用自己的武器伤了自己。";
					injury = _event.m.ClumsyGuy.addInjury(this.Const.Injury.Accident1);
					this.List = [
						{
							id = 10,
							icon = injury.getIcon(),
							text = _event.m.ClumsyGuy.getName() + " 遭受 " + injury.getNameOnly()
						}
					];
				}
				else if (r == 2)
				{
					this.Text = "[img]gfx/ui/events/event_34.png[/img]赶路时，你喜欢偶尔操练一下队员，让他们保持身手。不幸的是，练习还击时，%clumsyguy% 一下刺中了自己的脚。看他的样子，最疼的恐怕还是脸面。";
					_event.m.ClumsyGuy.addLightInjury();
					this.List.push({
						id = 10,
						icon = "ui/icons/days_wounded.png",
						text = _event.m.ClumsyGuy.getName() + "受到了轻微伤"
					});
				}
				else if (r == 3)
				{
					this.Text = "[img]gfx/ui/events/event_34.png[/img]在清点库存时，你命令 %clumsyguy% 去搬一筒箭。 这趟简单的旅途以他被一块石头绊倒而结束，并且让他成为了一个大号箭靶。";
					injury = _event.m.ClumsyGuy.addInjury(this.Const.Injury.Accident2);
					this.List = [
						{
							id = 10,
							icon = injury.getIcon(),
							text = _event.m.ClumsyGuy.getName() + " 遭受 " + injury.getNameOnly()
						}
					];
				}
				else if (r == 4)
				{
					this.Text = "[img]gfx/ui/events/event_34.png[/img]你发现 %clumsyguy% 醉得厉害，正捂着半边脸。%otherguy1% 说这呆子想在几块石头上跳支舞，结果摔了一跤，脸狠狠磕了一下。真好。";
					injury = _event.m.ClumsyGuy.addInjury(this.Const.Injury.Accident3);
					this.List = [
						{
							id = 10,
							icon = injury.getIcon(),
							text = _event.m.ClumsyGuy.getName() + " 遭受 " + injury.getNameOnly()
						}
					];
				}
				else if (r == 5)
				{
					this.Text = "[img]gfx/ui/events/event_34.png[/img]当 %otherguy1% 和 %otherguy2% 训练时，%clumsyguy% 站到了他俩之间，讲着如何才能正确地训练，却压根儿没看脚下的路。一把挥偏的木剑正好打在他脸上，没过一会那个傻子就失去意识了。";
					injury = _event.m.ClumsyGuy.addInjury(this.Const.Injury.Accident3);
					this.List = [
						{
							id = 10,
							icon = injury.getIcon(),
							text = _event.m.ClumsyGuy.getName() + " 遭受 " + injury.getNameOnly()
						}
					];
				}
				else
				{
					this.Text = "[img]gfx/ui/events/event_34.png[/img]看来 %clumsyguy% 在参加训练前喝得有点太多了。 据说这醉鬼把一棵树当成了敌人。还是据说，他朝那棵树发起了冲锋，一头把自己撞晕了。";
					_event.m.ClumsyGuy.addLightInjury();
					this.List.push({
						id = 10,
						icon = "ui/icons/days_wounded.png",
						text = _event.m.ClumsyGuy.getName() + "受到了轻微伤"
					});
				}
			}

		});
	}

	function onUpdateScore()
	{
		local brothers = this.World.getPlayerRoster().getAll();

		if (brothers.len() < 3)
		{
			return;
		}

		local candidates = [];

		foreach( bro in brothers )
		{
			if ((bro.getSkills().hasSkill("trait.clumsy") || bro.getSkills().hasSkill("trait.drunkard") || bro.getSkills().hasSkill("trait.addict")) && !bro.getSkills().hasSkillOfType(this.Const.SkillType.TemporaryInjury))
			{
				candidates.push(bro);
			}
		}

		if (candidates.len() == 0)
		{
			return;
		}

		this.m.ClumsyGuy = candidates[this.Math.rand(0, candidates.len() - 1)];
		this.m.Score = candidates.len() * 8;

		foreach( bro in brothers )
		{
			if (bro.getID() != this.m.ClumsyGuy.getID())
			{
				this.m.OtherGuy1 = bro;
				break;
			}
		}

		foreach( bro in brothers )
		{
			if (bro.getID() != this.m.ClumsyGuy.getID() && bro.getID() != this.m.OtherGuy1.getID())
			{
				this.m.OtherGuy2 = bro;
				break;
			}
		}
	}

	function onPrepare()
	{
	}

	function onPrepareVariables( _vars )
	{
		_vars.push([
			"clumsyguy",
			this.m.ClumsyGuy.getName()
		]);
		_vars.push([
			"otherguy1",
			this.m.OtherGuy1.getName()
		]);
		_vars.push([
			"otherguy2",
			this.m.OtherGuy2.getName()
		]);
	}

	function onClear()
	{
		this.m.ClumsyGuy = null;
		this.m.OtherGuy1 = null;
		this.m.OtherGuy2 = null;
	}

});
