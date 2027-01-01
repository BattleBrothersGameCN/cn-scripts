this.oathtakers_lore_event <- this.inherit("scripts/events/event", {
	m = {
		Oathtaker = null,
		Town = null,
		Replies = [],
		Results = [],
		Texts = []
	},
	function create()
	{
		this.m.ID = "event.oathtakers_lore";
		this.m.Title = "%townname%里";
		this.m.Cooldown = 99999.0 * this.World.getTime().SecondsPerDay;
		this.m.Texts.resize(4);
		this.m.Texts[0] = "谈论誓言。";
		this.m.Texts[1] = "谈谈小安瑟姆。";
		this.m.Texts[2] = "谈谈那帮狗东西。";
		this.m.Texts[3] = "我们已经说了所有需要说的话。";
		this.m.Screens.push({
			ID = "A",
			Text = "[img]gfx/ui/events/event_97.png[/img]{%townname%的人民为见到%companyname%感到高兴。一支佣兵队伍居然能有这种待遇，实属罕见。看来老百姓很敬重你们践行誓言的做派。%SPEECH_ON%是时候有人将荣耀和骄傲带回这片土地了。%SPEECH_OFF%一个农民说道。女人们给你们戴上鲜花，献上种种好意。当你们停下马车时，一群孩子涌上前来，想要触摸小安瑟姆的颅骨。%SPEECH_ON%它会给我们力量吗？还是会让我生病？%SPEECH_OFF%另一个孩子走上来将他挤开。%SPEECH_ON%先让他给咱们讲讲他们都是谁，干些什么啊！誓言啦，这颗颅骨啦，还有前两天听说的渡誓者。你们跟他们到底有什么不同？%SPEECH_OFF%}",
			Image = "",
			List = [],
			Characters = [],
			Options = [],
			function start( _event )
			{
				_event.addReplies(this.Options);
			}

		});
		this.m.Screens.push({
			ID = "B0",
			Text = "[img]gfx/ui/events/event_97.png[/img]{你把手放在安瑟姆的头上，向他们解释誓言的含义。%SPEECH_ON%每一天，当我们起床向这个世界贡献自己时，我们都在发誓。向自己，向所爱的人，向左邻右舍，甚至向大地和点缀其上的飞禽走兽立誓。我们向整个世界发誓。%SPEECH_OFF%一个孩子咬着一只苹果说。%SPEECH_ON%如果每个人都发誓，那为什么偏偏你们叫执誓者？这么说来，我们不也全是执誓者吗？%SPEECH_OFF%你微笑着点头。%SPEECH_ON%没错。我们确实都是执誓者。但是，我倒可以告诉你们一个小秘密……%SPEECH_OFF%孩子们围拢过来，互相示意别出声。你继续解释。%SPEECH_ON%你们刚出生时，并不是什么都懂，对吧？誓言也是这样。旧神希望我们亲自探索这世间的一切，不会轻易把所有奥秘送到我们手上。要是什么都给了我们，我们还能走到今天这一步吗？还是会因为心满意足，始终窝在最初的居所里？我们执誓者，正在探求旧神究竟赐予了我们多少力量，又让我们有多么软弱。在探寻自身种种极限的过程中，我们会更亲近旧神，也更亲近所有人。%SPEECH_OFF%一个孩子踢了一脚泥土，问你的马车里有没有甜派。}",
			Image = "",
			List = [],
			Characters = [],
			Options = [],
			function start( _event )
			{
				_event.m.Replies[0] = true;
				_event.addReplies(this.Options);
			}

		});
		this.m.Screens.push({
			ID = "B1",
			Text = "[img]gfx/ui/events/event_97.png[/img]{你轻敲了小安瑟姆的颅骨。%SPEECH_ON%小安瑟姆是初代执誓者，一切执誓者都源自他。他最早意识到，真正的人性需要牺牲。他相信，人类最初在大地上游荡时饱受苦难，也正是在这种境遇下才取得了最大的进步。他说得对。如今的日子与当初已经相去甚远。现在的一切太过美好。%SPEECH_OFF%其中一个孩子刮掉了一块黑色的痂，然后把它弹到另一个孩子的脸上。另一个孩子擦掉它，然后挤破一个脓疱，把脓液涂在另一个孩子的身上。趁他们争吵，你继续讲下去。%SPEECH_ON%小安瑟姆认识到世人需要重新过上有所牺牲的生活，舍弃一部分你所喜爱的享受，在苦难的磨刀石上磨砺自己。当然，这让小安瑟姆招来了很多敌人。%SPEECH_OFF%其中一个孩子抬起头问小安瑟姆是怎么死的。你微笑着说那个故事下回再讲。}",
			Image = "",
			List = [],
			Characters = [],
			Options = [],
			function start( _event )
			{
				_event.m.Replies[1] = true;
				_event.addReplies(this.Options);
			}

		});
		this.m.Screens.push({
			ID = "B2",
			Text = "[img]gfx/ui/events/event_97.png[/img]{其中一个孩子开口说道。%SPEECH_ON%几天前，我们镇上也有一群像你们一样的男人，他们名叫‘渡誓者’。他们是你们兄弟吗？%SPEECH_OFF%当你想回答时，%oathtaker%插话了。%SPEECH_ON%渡誓者是亵渎者！他们是异教徒，不是守护誓言的人，而是违背誓言的人！他们偷走了小安瑟姆的下颌骨，我们发誓要杀死每一个渡誓者，直到找回来。%SPEECH_OFF%男孩说，那帮渡誓者还说要从你们手里拿到颅骨，因为你们执誓者才是真正的异教徒。%oathtaker%的愤怒达到了顶点。%SPEECH_ON%渡誓者满嘴放屁！他们就是贩卖谎言的奸商，拿胡言乱语和歇斯底里充门面，卖的全是害人不浅的谬论！%SPEECH_OFF%你盯着这位执誓者看了一会儿，然后在他的肩膀上轻拍一下，告诉他也许他应该去清点一下物资，冷静一下。}",
			Image = "",
			List = [],
			Characters = [],
			Options = [],
			function start( _event )
			{
				_event.m.Replies[2] = true;
				_event.addReplies(this.Options);
			}

		});
	}

	function addReplies( _to )
	{
		local n = 0;

		for( local i = 0; i < 3; i = ++i )
		{
			if (!this.m.Replies[i])
			{
				local result = this.m.Results[i];
				_to.push({
					Text = this.m.Texts[i],
					function getResult( _event )
					{
						return result;
					}

				});
				n = ++n;

				if (n >= 4)
				{
					break;
				}

				  // [034]  OP_CLOSE          0      4    0    0
			}
		}

		if (n == 0)
		{
			_to.push({
				Text = $[stack offset 0].m.Texts[3],
				function getResult( _event )
				{
					return 0;
				}

			});
		}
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
		local candidates = [];
		local haveSkull = false;

		foreach( bro in brothers )
		{
			if (bro.getBackground().getID() == "background.paladin")
			{
				candidates.push(bro);
			}

			local item = bro.getItems().getItemAtSlot(this.Const.ItemSlot.Accessory);

			if (item != null && (item.getID() == "accessory.oathtaker_skull_01" || item.getID() == "accessory.oathtaker_skull_02"))
			{
				haveSkull = true;
			}
		}

		if (!haveSkull)
		{
			local stash = this.World.Assets.getStash().getItems();

			foreach( item in stash )
			{
				if (item != null && (item.getID() == "accessory.oathtaker_skull_01" || item.getID() == "accessory.oathtaker_skull_02"))
				{
					haveSkull = true;
					break;
				}
			}
		}

		if (!haveSkull)
		{
			return;
		}

		if (candidates.len() == 0)
		{
			return;
		}

		this.m.Oathtaker = candidates[this.Math.rand(0, candidates.len() - 1)];
		this.m.Town = town;
		this.m.Score = 25;
	}

	function onPrepare()
	{
		this.m.Replies = [];
		this.m.Replies.resize(3, false);
		this.m.Results = [];
		this.m.Results.resize(3, "");

		for( local i = 0; i < 3; i = ++i )
		{
			this.m.Results[i] = "B" + i;
		}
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
