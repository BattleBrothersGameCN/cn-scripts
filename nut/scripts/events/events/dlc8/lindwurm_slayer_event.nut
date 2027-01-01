this.lindwurm_slayer_event <- this.inherit("scripts/events/event", {
	m = {
		Dude = null,
		Town = null
	},
	function create()
	{
		this.m.ID = "event.crisis.lindwurm_slayer";
		this.m.Title = "在途中……";
		this.m.Cooldown = 999999.0 * this.World.getTime().SecondsPerDay;
		this.m.Screens.push({
			ID = "A",
			Text = "[img]gfx/ui/events/event_35.png[/img]{你正在%townname%的舒适小酒馆里喝酒。不出意料，这样的舒适没能持续多久，一个男人大摇大摆地走进来，身上的盔甲叮当作响。你不慎看向他，对上了他的目光。他随即向你走来。你叹了口气，将另一只手放在剑柄上，等待着可能发生的事情。那人跺着脚走到你的桌子前，挺直了身子。%SPEECH_ON%万一流言和传说还没替我介绍过，就让我自报家门吧。我是%dragonslayer%。在这个世界上，我的使命是猎杀并消灭龙。%SPEECH_OFF%你喝了一口酒，放下杯子，告诉那个人龙并不存在。他咧嘴笑了。%SPEECH_ON%那是因为我父亲已经杀死了所有的龙。事实上，我是一名林德蠕龙杀手，而我听说你是%companyname%的队长，你这战团颇有些名气，几乎就要赶上鄙人了。你我各展所长，联手干一番，怎么样？只要%price%克朗，我就愿意入伙。%SPEECH_OFF%}",
			Banner = "",
			Characters = [],
			Options = [
				{
					Text = "好的，我将支付你%price%克朗的费用。",
					function getResult( _event )
					{
						return "C";
					}

				},
				{
					Text = "不必了，多谢，我们人手够了。",
					function getResult( _event )
					{
						this.World.getTemporaryRoster().clear();
						return 0;
					}

				}
			],
			function start( _event )
			{
				local roster = this.World.getTemporaryRoster();
				_event.m.Dude = roster.create("scripts/entity/tactical/player");
				_event.m.Dude.setStartValuesEx([
					"lindwurm_slayer_background"
				]);
				_event.m.Dude.getBackground().m.RawDescription = "{据说%name%是一位有名的怪物猎人，擅长杀死林德蠕龙。他自称是屠龙者德克的儿子。据说这位怪物猎人杀死了世上最后一条活龙。}";
				_event.m.Dude.getBackground().buildDescription(true);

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

				_event.m.Dude.getItems().equip(this.new("scripts/items/weapons/fighting_spear"));
				_event.m.Dude.getItems().equip(this.new("scripts/items/shields/buckler_shield"));
				_event.m.Dude.getItems().equip(this.new("scripts/items/helmets/heavy_mail_coif"));
				_event.m.Dude.getItems().equip(this.new("scripts/items/armor/named/lindwurm_armor"));
				this.Characters.push(_event.m.Dude.getImagePath());
			}

		});
		this.m.Screens.push({
			ID = "B",
			Text = "[img]gfx/ui/events/event_35.png[/img]{你和执誓者们正走在%townname%的街上，突然冒出一个男人，身披一套闪闪发亮、配得上执誓者的盔甲。他径直走向你，战团众人把武器拔出一半以示警告，他却脚步不停，伸出一只手来。%SPEECH_ON%幸会！我是%dragonslayer%，这片土地上最有名的屠龙者之子。%SPEECH_OFF%手下们收起武器，众人面面相觑。你和他握了握手，问他有何贵干。他退后一步，像是要登台亮相似的挺起胸膛，得意洋洋地吹嘘起自己的丰功伟绩，说他征服过各种块头的怪物，也征服过各种身材的女人。他尤其喜欢屠龙，还偏爱大块头的姑娘，因为她们让他想起了——你打断他，告诉他龙已经灭绝了。他点点头。%SPEECH_ON%没错！因为我的父亲杀死了最后一只龙，所以龙不复存在。老实说，我是一名林德蠕龙杀手，并且做得相当不错。我来找你们执誓者，是因为你们声名远扬，当然也希望能成为你们其中的一员。%SPEECH_OFF%这位据说很有名的林德蠕龙杀手主动提出免费加入%companyname%。}",
			Banner = "",
			Characters = [],
			Options = [
				{
					Text = "好的，加入我们。",
					function getResult( _event )
					{
						return "D";
					}

				},
				{
					Text = "不必了，多谢，我们人手够了。",
					function getResult( _event )
					{
						this.World.getTemporaryRoster().clear();
						return 0;
					}

				}
			],
			function start( _event )
			{
				local roster = this.World.getTemporaryRoster();
				_event.m.Dude = roster.create("scripts/entity/tactical/player");
				_event.m.Dude.setStartValuesEx([
					"lindwurm_slayer_background"
				]);
				_event.m.Dude.getBackground().m.RawDescription = "{据说%name%是一位有名的怪物猎人，擅长杀死林德蠕龙。他自称是屠龙者德克的儿子。据说这位怪物猎人杀死了世上最后一条活龙。}";
				_event.m.Dude.getBackground().buildDescription(true);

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

				_event.m.Dude.getItems().equip(this.new("scripts/items/weapons/fighting_spear"));
				_event.m.Dude.getItems().equip(this.new("scripts/items/shields/buckler_shield"));
				_event.m.Dude.getItems().equip(this.new("scripts/items/helmets/heavy_mail_coif"));
				_event.m.Dude.getItems().equip(this.new("scripts/items/armor/named/lindwurm_armor"));
				this.Characters.push(_event.m.Dude.getImagePath());
			}

		});
		this.m.Screens.push({
			ID = "C",
			Text = "[img]gfx/ui/events/event_35.png[/img]{你从口袋里掏出钱袋放在桌子上。那个人拿起来，数着里面的硬币。他点点头，拉紧了钱袋的带子。%SPEECH_ON%很好。%companyname%的队长，我愿为你效劳。以我父亲的美名起誓，你不会后悔的。%SPEECH_OFF%}",
			Banner = "",
			Characters = [],
			Options = [
				{
					Text = "欢迎加入战团！",
					function getResult( _event )
					{
						this.World.getPlayerRoster().add(_event.m.Dude);
						this.World.getTemporaryRoster().clear();
						_event.m.Dude.onHired();
						return 0;
					}

				}
			],
			function start( _event )
			{
				this.Characters.push(_event.m.Dude.getImagePath());
				this.World.Assets.addMoney(-5000);
				this.List = [
					{
						id = 10,
						icon = "ui/icons/asset_money.png",
						text = "你失去了[color=" + this.Const.UI.Color.NegativeEventValue + "]5000[/color]克朗"
					}
				];
			}

		});
		this.m.Screens.push({
			ID = "D",
			Text = "[img]gfx/ui/events/event_35.png[/img]{这人要么证明自己所言不虚，要么就得把命搭进去。既然他肯先入伙，一文订金也不要，看看他的本事又有何妨？你伸出手，男子握住了你的手，他的盔甲装备哗啦哗啦作响，他的手臂上下跳动。%SPEECH_ON%你的执誓者们不会失望的，这一点我可以向你保证。%SPEECH_OFF%}",
			Banner = "",
			Characters = [],
			Options = [
				{
					Text = "欢迎加入战团，%dragonslayer%。",
					function getResult( _event )
					{
						this.World.getPlayerRoster().add(_event.m.Dude);
						this.World.getTemporaryRoster().clear();
						_event.m.Dude.onHired();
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

		if (this.World.Assets.getBusinessReputation() < 2000)
		{
			return;
		}

		if (this.World.getPlayerRoster().getSize() >= this.World.Assets.getBrothersMax())
		{
			return;
		}

		if (this.World.Assets.getMoney() < 6000 && this.World.Assets.getOrigin().getID() != "scenario.paladins")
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

		this.m.Town = town;
		this.m.Score = 7;
	}

	function onPrepare()
	{
	}

	function onPrepareVariables( _vars )
	{
		_vars.push([
			"dragonslayer",
			this.m.Dude.getNameOnly()
		]);
		_vars.push([
			"price",
			"5000"
		]);
		_vars.push([
			"townname",
			this.m.Town.getName()
		]);
	}

	function onDetermineStartScreen()
	{
		if (this.World.Assets.getOrigin().getID() == "scenario.paladins")
		{
			return "B";
		}

		return "A";
	}

	function onClear()
	{
		this.m.Dude = null;
		this.m.Town = null;
	}

});
