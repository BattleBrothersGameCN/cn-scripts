this.oathtaker_joins_event <- this.inherit("scripts/events/event", {
	m = {
		Dude = null
	},
	function create()
	{
		this.m.ID = "event.oathtaker_joins";
		this.m.Title = "在途中……";
		this.m.Cooldown = 30.0 * this.World.getTime().SecondsPerDay;
		this.m.Screens.push({
			ID = "A",
			Text = "[img]gfx/ui/events/event_180.png[/img]{一个身穿盔甲的男子走向队伍。他看起来很平凡，但是一旦他张开嘴巴，你会觉得他很不同。%SPEECH_ON%各位听着，我是一位自豪的执誓者！现在，我看到你们也似乎很重视做正确的事情。这让我相信，你们也是执誓者。所以！我只有一个问题：你项链上挂的那颗颅骨，主人叫什么名字？如果是我寻找的那个人，那么你们就会得到我的帮助。%SPEECH_OFF% | 近来路上穿盔甲的人并不少见，可这人排场十足，举手投足夸张得很，着实惹眼。更惹眼的是，他竟信心十足地径直朝你走来。%SPEECH_ON%我在本地酒馆喝得正欢，听说有一队执誓者打这一带经过。你脖子上挂着的东西，要么是从人家坟里偷来的，要么就是……唉，你自己说吧。说对这颗颅骨主人的名字，我当场就入伙。%SPEECH_OFF% | 你看到一个穿着盔甲的男人，他站在路中间，要么是想借佣兵的手了结自己，要么是想豁出性命挣几个钱。当你走近时，他招手示意你停下来。%SPEECH_ON%啊，正是我在找的人。你们是执誓者的人吗？我想与你们一同踏上那条道路。那条属于……%SPEECH_OFF%他停了一下，指向队伍中的那颗头骨。哦，他是指…… | 一个穿着盔甲的男子匆匆走到路上。你把手搭上剑柄，他却只是向你俯首鞠躬，活像你是个刽子手。%SPEECH_ON%我曾祈求旧神坚定我的德行，让我不偏离正道。陌生人，你脖子上挂着的，想必就是他的颅骨吧？要是这样，我愿立刻加入你们，共同履行你们的誓言。请告诉我，那颗缺了下颌骨的颅骨，属于我们亲爱的……我们那位……%SPEECH_OFF%}",
			Banner = "",
			Characters = [],
			Options = [
				{
					Text = "小安瑟姆。",
					function getResult( _event )
					{
						return "B";
					}

				},
				{
					Text = "雨果。",
					function getResult( _event )
					{
						return "C";
					}

				}
			],
			function start( _event )
			{
				local roster = this.World.getTemporaryRoster();
				_event.m.Dude = roster.create("scripts/entity/tactical/player");
				_event.m.Dude.setStartValuesEx([
					"paladin_background"
				]);
				local dudeItems = _event.m.Dude.getItems();

				if (dudeItems.getItemAtSlot(this.Const.ItemSlot.Head) != null && dudeItems.getItemAtSlot(this.Const.ItemSlot.Head).getID() == "armor.head.adorned_full_helm")
				{
					dudeItems.unequip(dudeItems.getItemAtSlot(this.Const.ItemSlot.Head));
					dudeItems.equip(this.new("scripts/items/helmets/adorned_closed_flat_top_with_mail"));
				}

				if (dudeItems.getItemAtSlot(this.Const.ItemSlot.Body) != null && dudeItems.getItemAtSlot(this.Const.ItemSlot.Body).getID() == "armor.body.adorned_heavy_mail_hauberk")
				{
					dudeItems.unequip(dudeItems.getItemAtSlot(this.Const.ItemSlot.Body));
					dudeItems.equip(this.new("scripts/items/armor/adorned_warriors_armor"));
				}

				this.Characters.push(_event.m.Dude.getImagePath());
			}

		});
		this.m.Screens.push({
			ID = "B",
			Text = "[img]gfx/ui/events/event_180.png[/img]{那人单膝跪地，低下头。%SPEECH_ON%小安瑟姆真的引导我来到这里！我要和你们一起走上这条道路，执誓者同袍们！%SPEECH_OFF%}",
			Banner = "",
			Characters = [],
			Options = [
				{
					Text = "欢迎加入。",
					function getResult( _event )
					{
						this.World.getPlayerRoster().add(_event.m.Dude);
						this.World.getTemporaryRoster().clear();
						_event.m.Dude.onHired();
						_event.m.Dude = null;
						return 0;
					}

				}
			],
			function start( _event )
			{
				this.Characters.push(_event.m.Dude.getImagePath());
			}

		});
		this.m.Screens.push({
			ID = "C",
			Text = "[img]gfx/ui/events/event_180.png[/img]{那个人叹息了一声。%SPEECH_ON%啊，我现在明白了。这个世界上雨果太多了，又一个雨果落得只剩下这么一颗惨兮兮的颅骨，我倒不觉得稀奇。就是不知道你为什么要随身带着它。%SPEECH_OFF% | %SPEECH_ON%雨果。%SPEECH_OFF%那人说道。%SPEECH_ON%又是一个该死的雨果，对吧？这里有多少个雨果啊？我碰上的人里，十个就有五个叫雨果。%SPEECH_OFF%他转身离开，嘴里气哼哼地嘟囔着平民百姓起名字真没新意。 | 那人叹了口气。%SPEECH_ON%雨果啊？好吧。那就下次再见了。%SPEECH_OFF%}",
			Banner = "",
			Characters = [],
			Options = [
				{
					Text = "祝你好运。",
					function getResult( _event )
					{
						return 0;
					}

				}
			],
			function start( _event )
			{
				this.Characters.push(_event.m.Dude.getImagePath());
			}

		});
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

		if (this.World.getPlayerRoster().getSize() >= this.World.Assets.getBrothersMax())
		{
			return;
		}

		if (this.World.getTime().Days <= 30)
		{
			return;
		}

		local brothers = this.World.getPlayerRoster().getAll();
		local numOathtakers = 0;
		local haveSkull = false;

		foreach( bro in brothers )
		{
			if (bro.getBackground().getID() == "background.paladin")
			{
				numOathtakers++;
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

		local comebackBonus = numOathtakers < 2 ? 8 : 0;
		this.m.Score = 2 + comebackBonus;
	}

	function onPrepare()
	{
	}

	function onPrepareVariables( _vars )
	{
	}

	function onClear()
	{
		this.m.Dude = null;
	}

});
