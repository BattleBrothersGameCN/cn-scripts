this.anatomist_demonology_book_event <- this.inherit("scripts/events/event", {
	m = {
		Anatomist = null
	},
	function create()
	{
		this.m.ID = "event.anatomist_demonology_book";
		this.m.Title = "露营时……";
		this.m.Cooldown = 999999.0 * this.World.getTime().SecondsPerDay;
		this.m.Screens.push({
			ID = "A",
			Text = "[img]gfx/ui/events/event_184.png[/img]{你发现%anatomist%正在翻阅一本红色的书。他合上书本叹了口气。%SPEECH_ON%作为一名解剖学家，我不得不认为，你们外行口中的怪物不会无缘无故地出现。万物都有其目的。某种意义上，出于对旧神的信仰，我们可以相信它们的存在自有神圣的用意。然而，我的一些同行却发现了从未有人见过活体的生物的骨骼。看来这些实体已经完全消失了。这引发了一个问题：这种证据意味着我们自己也将有一天消失吗？若答案是肯定的，那高高在上的诸神其实并没有眷顾我们。主宰我们命运的不过是偶然。这真是个可怕的想法。%SPEECH_OFF%你好奇地问这些神秘的怪物长什么样子。解剖学家打开红色的书展示了一幅图画。%SPEECH_ON%它们和人类非常相似，但个头更大，颈肩一带想必格外粗壮。头骨上有与角类相似的凹槽，脊柱上有额外的椎骨，其中三个靠近上部扩展开来，好像它们正紧紧抓住什么东西，那东西似乎会从身体上向外伸出很远。你看到了吗？在这里？背部几乎像是一片骨质的披风。%SPEECH_OFF%有趣。你问解剖学家是否亲眼见过这些骨骼，他说没有。他说他只在书本上看到过。你问他是否为这本书付费，他说是。你问他，那些古怪的远古怪物会不会只是个幌子，好骗他买下这本胡说八道的书。解剖学家考虑了一会儿，点了点头，同意这很可能是一本恶搞书。他变得越来越生气，突然就将这本书扔进了篝火里，并誓言未来要致力于更务实的研究。他感谢你能一眼看穿世间那些胡言乱语和故作高深的架势。}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "不要轻信你看到的一切。",
					function getResult( _event )
					{
						return 0;
					}

				}
			],
			function start( _event )
			{
				this.Characters.push(_event.m.Anatomist.getImagePath());
				_event.m.Anatomist.worsenMood(0.5, "浪费时间读了一本假冒的恶魔学书");
				_event.m.Anatomist.improveMood(1.0, "你帮助他意识到他买的那本恶魔学书是个骗局。");

				if (_event.m.Anatomist.getMoodState() > this.Const.MoodState.Neutral)
				{
					this.List.push({
						id = 10,
						icon = this.Const.MoodStateIcon[_event.m.Anatomist.getMoodState()],
						text = _event.m.Anatomist.getName() + this.Const.MoodStateEvent[_event.m.Anatomist.getMoodState()]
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

		local brothers = this.World.getPlayerRoster().getAll();
		local anatomist_candidates = [];

		foreach( bro in brothers )
		{
			if (bro.getBackground().getID() == "background.anatomist")
			{
				anatomist_candidates.push(bro);
			}
		}

		if (anatomist_candidates.len() == 0)
		{
			return;
		}

		this.m.Anatomist = anatomist_candidates[this.Math.rand(0, anatomist_candidates.len() - 1)];
		this.m.Score = 3 * anatomist_candidates.len();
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
	}

});
