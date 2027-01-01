this.oathbreaker_event <- this.inherit("scripts/events/event", {
	m = {
		Dude = null
	},
	function create()
	{
		this.m.ID = "event.oathbreaker";
		this.m.Title = "在路上……";
		this.m.Cooldown = 999999.0 * this.World.getTime().SecondsPerDay;
		this.m.Screens.push({
			ID = "A",
			Text = "[img]gfx/ui/events/event_180.png[/img]{你遇到一个看起来颇为矛盾的人。一方面，他身披华丽的盔甲，看上去像是一个坐在马背上，准备在盛大比武会上持枪对决的骑士。另一方面，他躺在地上，腿交叉晃动，陷入了醉酒的迷糊状态，他的手臂伸出去，仿佛搂着朋友的肩膀，但实际上只能感受到泥土的慰藉。%SPEECH_ON%我请求你，旅行者，购买我的盔甲和武器，照它们应有的身价给我些克朗，好让我另寻救赎。这世上我该走的路跟舞刀弄剑已经没什么关系了。我，嗝，宁愿花钱买来小安瑟姆的恩宠，也不愿再靠挥剑去争取。就算旧神要为我把这话说出口而降罪于我，我也要说！%SPEECH_OFF%要是你没听错他的醉话，他似乎打算把武器和盔甲卖上9,000克朗。}",
			Image = "",
			List = [],
			Options = [
				{
					Text = "我们将以9,000克朗的价格购买这套盔甲。",
					function getResult( _event )
					{
						return "BuyArmor";
					}

				},
				{
					Text = "不感兴趣。",
					function getResult( _event )
					{
						return 0;
					}

				}
			],
			function start( _event )
			{
				if (this.World.Assets.getOrigin().getID() == "scenario.paladins")
				{
					this.Options.push({
						Text = "小安瑟姆对你另有安排。加入我们！",
						function getResult( _event )
						{
							return "Oathtaker";
						}

					});
				}
			}

		});
		this.m.Screens.push({
			ID = "BuyArmor",
			Text = "[img]gfx/ui/events/event_180.png[/img]{你蹲下来，手里拿着装满克朗的钱袋。%SPEECH_ON%脱下来。%SPEECH_OFF%男人点点头，开始脱掉盔甲，扭动着身子从盔甲里钻出来，不时抽抽鼻子。他把所有东西连同盔甲一并递了过来。你把它们拿走放进了库存中，然后按约定给出了钱。他的手指紧紧抓住钱袋，像蜘蛛腿缠卷猎物般反复摩挲，醉醺醺的眼睛左右扫视。他站起身，一瘸一拐地走了。你有一种感觉，他用那笔钱得不到他所期待的救赎。%randombrother%把手搭在你肩上。%SPEECH_ON%别想他了，队长。这世上有些人，你可不想等别人全把他忘了，自己却还记着他，明白吗？%SPEECH_OFF%}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "旅途平安。",
					function getResult( _event )
					{
						return 0;
					}

				}
			],
			function start( _event )
			{
				local item;
				local stash = this.World.Assets.getStash();
				local weapons = [
					"weapons/arming_sword",
					"weapons/military_pick",
					"weapons/hand_axe",
					"weapons/pike",
					"weapons/warbrand"
				];
				item = this.new("scripts/items/" + weapons[this.Math.rand(0, weapons.len() - 1)]);
				item.setCondition(item.getConditionMax() / 3 - 1);
				stash.add(item);
				this.List.push({
					id = 10,
					icon = "ui/items/" + item.getIcon(),
					text = "你获得了" + this.Const.Strings.getArticle(item.getName()) + item.getName()
				});
				item = this.new("scripts/items/armor/adorned_heavy_mail_hauberk");
				item.setCondition(item.getConditionMax() / 3 - 1);
				stash.add(item);
				this.List.push({
					id = 10,
					icon = "ui/items/" + item.getIcon(),
					text = "你获得了" + this.Const.Strings.getArticle(item.getName()) + item.getName()
				});
				item = this.new("scripts/items/helmets/adorned_full_helm");
				item.setCondition(item.getConditionMax() / 3 - 1);
				stash.add(item);
				this.List.push({
					id = 10,
					icon = "ui/items/" + item.getIcon(),
					text = "你获得了" + this.Const.Strings.getArticle(item.getName()) + item.getName()
				});
				this.World.Assets.addMoney(-9000);
				this.List.push({
					id = 10,
					icon = "ui/icons/asset_money.png",
					text = "你失去了[color=" + this.Const.UI.Color.NegativeEventValue + "]9,000[/color]克朗"
				});
			}

		});
		this.m.Screens.push({
			ID = "Oathtaker",
			Text = "[img]gfx/ui/events/event_183.png[/img]{你没掏钱施舍，倒是向他伸出了一只手。%SPEECH_ON%先生，小安瑟姆深知，再怎样的誓言也没人能永远遵守。犯错就是活着，活着就会犯错。你认为蹲在泥巴里是一种错误吗？你认为你的失败能用金钱来弥补吗？%SPEECH_OFF%这个人抬起头来。他问你是否也认识小安瑟姆。他仍然没有握住你的手，所以你握住他的手，拉他站起来。%SPEECH_ON%执誓者，你认为是谁派我来的呢？%SPEECH_OFF%这个人愣了一秒钟，惊异地望着你。然后他露出了灿烂的微笑，紧紧地抱住你，仿佛整个战团也被他一并拥入怀中。无论执誓者在世界的哪个角落，他都不会孤单，这是小安瑟姆最初的教诲。}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "欢迎加入!",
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
				local roster = this.World.getTemporaryRoster();
				_event.m.Dude = roster.create("scripts/entity/tactical/player");
				_event.m.Dude.setStartValuesEx([
					"paladin_background"
				]);
				_event.m.Dude.setTitle("·破誓者");
				_event.m.Dude.getBackground().m.RawDescription = "和许多人一样，%name%被发现时落魄不堪。他嘴边挂着麦酒，耳里充满污垢，身上多少还有点屎尿。但他心里仍然是个执誓者，能在小安瑟姆的恩典下重回信仰，这绝非寻常。当然，往后他仍会一手端着麦酒，一手捧着信仰。不过，偶尔也得容人有点恶习，尤其当这个人和你一样热衷于斩杀渡誓者的时候。";
				_event.m.Dude.getBackground().buildDescription(true);
				_event.m.Dude.m.PerkPoints = 0;
				_event.m.Dude.m.LevelUps = 0;
				_event.m.Dude.m.Level = 1;
				_event.m.Dude.m.XP = this.Const.LevelXP[_event.m.Dude.m.Level - 1];
				local trait = this.new("scripts/skills/traits/drunkard_trait");
				_event.m.Dude.getSkills().add(trait);
				local dudeItems = _event.m.Dude.getItems();

				if (dudeItems.getItemAtSlot(this.Const.ItemSlot.Mainhand) != null)
				{
					dudeItems.getItemAtSlot(this.Const.ItemSlot.Mainhand).removeSelf();
				}

				if (dudeItems.getItemAtSlot(this.Const.ItemSlot.Offhand) != null)
				{
					dudeItems.getItemAtSlot(this.Const.ItemSlot.Offhand).removeSelf();
				}

				if (dudeItems.getItemAtSlot(this.Const.ItemSlot.Head) != null)
				{
					dudeItems.getItemAtSlot(this.Const.ItemSlot.Head).removeSelf();
				}

				if (dudeItems.getItemAtSlot(this.Const.ItemSlot.Body) != null)
				{
					dudeItems.getItemAtSlot(this.Const.ItemSlot.Body).removeSelf();
				}

				local weapons = [
					"weapons/arming_sword",
					"weapons/military_pick",
					"weapons/hand_axe",
					"weapons/pike",
					"weapons/warbrand"
				];
				local item = this.new("scripts/items/" + weapons[this.Math.rand(0, weapons.len() - 1)]);
				item.setCondition(item.getConditionMax() / 3 - 1);
				dudeItems.equip(item);
				item = this.new("scripts/items/helmets/adorned_full_helm");
				item.setCondition(item.getConditionMax() / 3 - 1);
				dudeItems.equip(item);
				item = this.new("scripts/items/armor/adorned_heavy_mail_hauberk");
				item.setCondition(item.getConditionMax() / 3 - 1);
				dudeItems.equip(item);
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

		if (this.World.Assets.getMoney() < 10500)
		{
			return;
		}

		if (this.World.Assets.getStash().getNumberOfEmptySlots() < 3)
		{
			return;
		}

		if (this.World.Assets.getOrigin().getID() == "scenario.paladins" && this.World.getPlayerRoster().getSize() >= this.World.Assets.getBrothersMax())
		{
			return;
		}

		this.m.Score = 5;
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
