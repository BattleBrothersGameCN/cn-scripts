this.wildman_testing_money_event <- this.inherit("scripts/events/event", {
	m = {
		Wildman = null,
		OtherGuy = null,
		Item = null
	},
	function create()
	{
		this.m.ID = "event.wildman_testing_money";
		this.m.Title = "露营时……";
		this.m.Cooldown = 90.0 * this.World.getTime().SecondsPerDay;
		this.m.Screens.push({
			ID = "A",
			Text = "[img]gfx/ui/events/event_04.png[/img]你发现野人 %wildman% 把他的克朗堆成塔。 他咧嘴大笑，往后一仰，欣赏着自己的钱塔，随即猛地扑上前去，像孩子推倒积木一样把塔推倒。硬币散落一地，他放声狂笑。 一个大人像小孩一样玩钱真是太怪了。 也许那个野人不知道克朗有什么用？ 如果是这样，也许…也许你可以把它们拿回来？",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "看看他愿不愿意拿所有克朗换点别的东西。",
					function getResult( _event )
					{
						if (this.Math.rand(1, 100) <= 50)
						{
							return "B";
						}
						else
						{
							return "C";
						}
					}

				},
				{
					Text = "最好离那个野人和他的克朗远一点。",
					function getResult( _event )
					{
						return 0;
					}

				}
			],
			function start( _event )
			{
				this.Characters.push(_event.m.Wildman.getImagePath());
				_event.m.Wildman.getFlags().set("IsConceptionOfMoneyTested", true);
			}

		});
		this.m.Screens.push({
			ID = "B",
			Text = "[img]gfx/ui/events/event_04.png[/img]你蹲下来。%SPEECH_ON%嗨，%wildman%，介意我拿一枚吗？%SPEECH_OFF%你双眼盯着野人，小心翼翼地拿走一枚硬币。 他耸耸肩，咕噜着好像在说“它是你的”。 你拿走了另一枚克朗。然后再一枚。 那野人瞪着你，但是你缓缓从身后拿出一根顶端系着花边蝴蝶结的棍子。蝴蝶结打着转，牢牢吸引住了野人的目光。 当他不由自主地伸出手去触碰棍子时，你缩回棍子，摇摇头。 你指了指那堆克朗，再指了指棍子。%SPEECH_ON%这两样换一换，成吗？%SPEECH_OFF%野人盯着那堆克朗，像个账房先生似的仔细盘算。可你知道，他脑子里远比看上去乱得多。 突然，他咆哮着把他的克朗往前一推，然后拿走棍子。 貌似交易结束了。",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "一切顺利。",
					function getResult( _event )
					{
						return 0;
					}

				}
			],
			function start( _event )
			{
				this.Characters.push(_event.m.Wildman.getImagePath());
				local money = 10 * _event.m.Wildman.getDaysWithCompany();
				this.World.Assets.addMoney(money);
				this.List = [
					{
						id = 10,
						icon = "ui/icons/asset_money.png",
						text = "你获得了[color=" + this.Const.UI.Color.PositiveEventValue + "]" + money + "[/color]克朗"
					}
				];
			}

		});
		this.m.Screens.push({
			ID = "C",
			Text = "[img]gfx/ui/events/event_06.png[/img]你蹲下来看着那堆乱糟糟的克朗。%SPEECH_ON%这些亮闪闪的，挺好看吧？%SPEECH_OFF%野人哼了一下，想把你赶走。 你不肯走，捡起一枚克朗。他双手一垂，猛地抬头瞪着你。你慢慢放下硬币，从身后拿出一根顶部缠有绳子的棍子。 野人的目光柔和下来，结实的棍子对于那个蓬头垢面的野人来说如此的精巧迷人。 你提议把它给他以换取克朗。 他拿走了棍子。 你拿走了克朗。\n\n 但当野人玩弄绳子时，它脱落了，并被风吹走。 他大声叫着，然后恶狠狠地盯着你，你正站在那儿，两臂环抱，想把所有克朗都兜住。野人一声怒吼。你扔下克朗，撒腿狂奔。身后乱成一团，工具和武器被砸得稀烂，兄弟们四散逃命，一群摸不着头脑的汉子被一个野人追得鸡飞狗跳。你却连头都不敢回。",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "也许我们不该那么做。",
					function getResult( _event )
					{
						return 0;
					}

				}
			],
			function start( _event )
			{
				this.Characters.push(_event.m.Wildman.getImagePath());
				_event.m.Wildman.worsenMood(1.0, "做了一笔差劲的生意");

				if (_event.m.Wildman.getMoodState() < this.Const.MoodState.Neutral)
				{
					this.List.push({
						id = 10,
						icon = this.Const.MoodStateIcon[_event.m.Wildman.getMoodState()],
						text = _event.m.Wildman.getName() + this.Const.MoodStateEvent[_event.m.Wildman.getMoodState()]
					});
				}

				local injury = _event.m.OtherGuy.addInjury(this.Const.Injury.Brawl);
				this.List.push({
					id = 10,
					icon = injury.getIcon(),
					text = _event.m.OtherGuy.getName() + " 遭受 " + injury.getNameOnly()
				});

				if (_event.m.Item != null)
				{
					this.World.Assets.getStash().remove(_event.m.Item);
					this.List.push({
						id = 10,
						icon = "ui/items/" + _event.m.Item.getIcon(),
						text = "你失去了" + this.Const.Strings.getArticle(_event.m.Item.getName()) + _event.m.Item.getName()
					});
				}
			}

		});
	}

	function onUpdateScore()
	{
		local brothers = this.World.getPlayerRoster().getAll();
		local candidates = [];
		local candidates_other = [];

		foreach( bro in brothers )
		{
			if (bro.getSkills().hasSkill("trait.player"))
			{
				continue;
			}

			if (bro.getBackground().getID() == "background.wildman" && !bro.getFlags().get("IsConceptionOfMoneyTested"))
			{
				candidates.push(bro);
			}
			else
			{
				candidates_other.push(bro);
			}
		}

		if (candidates.len() == 0 || candidates_other.len() == 0)
		{
			return;
		}

		this.m.Wildman = candidates[this.Math.rand(0, candidates.len() - 1)];
		this.m.OtherGuy = candidates_other[this.Math.rand(0, candidates_other.len() - 1)];
		this.m.Score = candidates.len() * 3;
	}

	function onPrepare()
	{
		local items = this.World.Assets.getStash().getItems();
		local candidates = [];

		foreach( item in items )
		{
			if (item == null)
			{
				continue;
			}

			if (item.isItemType(this.Const.Items.ItemType.Legendary) || item.isIndestructible())
			{
				continue;
			}

			if (item.isItemType(this.Const.Items.ItemType.Weapon) || item.isItemType(this.Const.Items.ItemType.Shield) || item.isItemType(this.Const.Items.ItemType.Armor) || item.isItemType(this.Const.Items.ItemType.Helmet))
			{
				candidates.push(item);
			}
		}

		if (candidates.len() == 0)
		{
			return;
		}

		this.m.Item = candidates[this.Math.rand(0, candidates.len() - 1)];
	}

	function onPrepareVariables( _vars )
	{
		_vars.push([
			"wildman",
			this.m.Wildman.getNameOnly()
		]);
	}

	function onClear()
	{
		this.m.Wildman = null;
		this.m.OtherGuy = null;
		this.m.Item = null;
	}

});
