this.missing_kids_event <- this.inherit("scripts/events/event", {
	m = {
		Anatomist = null,
		Cultist = null,
		Hedge = null,
		Killer = null,
		Town = null
	},
	function create()
	{
		this.m.ID = "event.missing_kids";
		this.m.Title = "%townname%里";
		this.m.Cooldown = 9999.0 * this.World.getTime().SecondsPerDay;
		this.m.Screens.push({
			ID = "A",
			Text = "[img]gfx/ui/events/event_31.png[/img]{当你在%townname%的街上漫步时，一群瘦弱的守卫突然像一群老鼠一样从小巷子里冒了出来，跟耗子一样，多得让人心里发毛。你埋头赶路，解剖学家%anatomist%却忍不住傻愣愣地盯着他们，引起了他们的注意。守卫们和他对上了眼，走过来，果然开口就要讹钱。%SPEECH_ON%嘿，旅人们，城里流传着有人在杀孩子的消息。现在我们有理由相信是你们身边这个奇怪的家伙在干这件可怕的事情。%SPEECH_OFF%解剖学家试图为自己辩护，但你知道理性在这里并没有用。你问守卫们想要多少钱，他们说道。%SPEECH_ON%给我们%blackmail%克朗怎么样？这桩可怕至极的杀童案我们就不追究了。要不然，我们就追究到底，把你们俩揍得屁滚尿流。%SPEECH_OFF%}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "好的，我们会“支付罚款”的。",
					function getResult( _event )
					{
						return "B";
					}

				},
				{
					Text = "我们不支付任何费用。",
					function getResult( _event )
					{
						return "C";
					}

				}
			],
			function start( _event )
			{
				if (_event.m.Hedge != null)
				{
					this.Options.push({
						Text = "当你需要那个流浪骑士 %hedgeknight% 的时候，他在哪里？",
						function getResult( _event )
						{
							return "Hedge";
						}

					});
				}

				if (_event.m.Cultist != null)
				{
					this.Options.push({
						Text = "你有什么话要说，邪教徒%cultist%？",
						function getResult( _event )
						{
							return "Cultist";
						}

					});
				}

				if (this.Const.DLC.Unhold && _event.m.Killer != null)
				{
					this.Options.push({
						Text = "在逃杀人犯%killer%成天躲着卫兵，他会做什么？",
						function getResult( _event )
						{
							return "Killer";
						}

					});
				}

				this.Characters.push(_event.m.Anatomist.getImagePath());
			}

		});
		this.m.Screens.push({
			ID = "B",
			Text = "[img]gfx/ui/events/event_31.png[/img]{你支付了金币，他们拿着金币大笑着离开了。%anatomist%解释说，他从没杀过小孩，将来也绝不会杀，除非这事有科学价值。你闭上眼睛，问他要是真有科学价值，他会不会杀小孩。解剖学家嗤笑一声。%SPEECH_ON%我会把他们杀个精光，长官。%SPEECH_OFF%}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "你当然干得出来。",
					function getResult( _event )
					{
						return 0;
					}

				}
			],
			function start( _event )
			{
				this.World.Assets.addMoney(-750);
				this.List.push({
					id = 10,
					icon = "ui/icons/asset_money.png",
					text = "你失去了[color=" + this.Const.UI.Color.NegativeEventValue + "]750[/color]克朗"
				});
				this.Characters.push(_event.m.Anatomist.getImagePath());
			}

		});
		this.m.Screens.push({
			ID = "C",
			Text = "[img]gfx/ui/events/event_31.png[/img]{你告诉他们你得先数一下你有多少钱。你低头看了看你的口袋，说道：%SPEECH_ON%我想我有五个。%SPEECH_OFF%最瘦小的卫兵上前一步，问了句“五个什么？”你一拳打在他脸上，算是回答。在那个男人摔倒之前，其余卫兵已经扑到你和解剖学家身上，拳打脚踢，连踩带跺。他们搜了你的口袋，但你身上没有一枚克朗。最终，他们停了下来，退到一边，一群农民慢慢地聚集在这场骚乱周围。其中一名卫兵拍了拍另一名卫兵，表示是时候走了。卫兵队长盯着你看。%SPEECH_ON%该死，兄弟，你真的能挨打。希望你这顿打挨得值。走吧，我们离开这里。%SPEECH_OFF%你慢慢地站起身，然后帮助%anatomist%站起来。他擦了擦脸上的血。挨揍你倒是习以为常，可你估摸着解剖学家还是头一回。鼻血不住地流，他不停地擦拭。你告诉他把头往后靠，然后带他回到马车旁。解剖学家用尖细的声音说道：%SPEECH_ON%它还在流血。我知道它天生就该这样，可亲眼看见，亲身感受到……有趣。非常有趣。%SPEECH_OFF%}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "相信我，很快就会腻的。",
					function getResult( _event )
					{
						return 0;
					}

				}
			],
			function start( _event )
			{
				this.Characters.push(_event.m.Anatomist.getImagePath());
				local injury = _event.m.Anatomist.addInjury([
					{
						ID = "injury.broken_nose",
						Threshold = 0.0,
						Script = "injury/broken_nose_injury"
					}
				]);
				this.List.push({
					id = 10,
					icon = injury.getIcon(),
					text = _event.m.Anatomist.getName() + " 遭受 " + injury.getNameOnly()
				});
			}

		});
		this.m.Screens.push({
			ID = "Hedge",
			Text = "[img]gfx/ui/events/event_96.png[/img]{流浪骑士%hedgeknight%突然从拐角处出现。卫兵们向后退了一步。他一手拿着苹果啃，另一只手搭在武器的柄头上，就像刽子手把手搭在拉杆上。他居高临下地把卫兵们一个个打量过去，没一个入得了他的眼。他又咬了一口苹果，然后转向你。%SPEECH_ON%队长，这里有什么问题吗？%SPEECH_OFF%一名卫兵迅速走上前，焦虑地微笑着。%SPEECH_ON%啊，没有问题。我们只是，呃，奉命调查一件事。%SPEECH_OFF%流浪骑士把苹果核往肩后一扔，舒舒服服地伸了个懒腰，身上的甲片摩擦碰撞，铿锵作响。他点点头。%SPEECH_ON%那查得怎么样了？%SPEECH_OFF%卫兵们说刚刚查完。流浪骑士咧嘴一笑，说要是闹了误会，耽误了别人的时间，那就该给人家补偿。一个卫兵紧张地咽了口唾沫，掏出一袋钱递给你，为耽误了你的时间赔了不是。这群瘦巴巴的卫兵吓得连连倒退，直到没了踪影。%hedgeknight%叹了口气，说他刚才一直在等你下令。你问他，下令干什么？他拿出另一个苹果，紧紧地捏碎它，然后把其中一块塞进嘴里。%SPEECH_ON%你觉得呢？%SPEECH_OFF%}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "啊……",
					function getResult( _event )
					{
						return 0;
					}

				}
			],
			function start( _event )
			{
				this.World.Assets.addMoney(150);
				this.List.push({
					id = 10,
					icon = "ui/icons/asset_money.png",
					text = "你获得了[color=" + this.Const.UI.Color.PositiveEventValue + "]150[/color]克朗"
				});
				this.Characters.push(_event.m.Anatomist.getImagePath());
				this.Characters.push(_event.m.Hedge.getImagePath());
			}

		});
		this.m.Screens.push({
			ID = "Cultist",
			Text = "[img]gfx/ui/events/event_03.png[/img]{你还没来得及回答，一个小袋子飞到双方中间，一落地便撒出一堆鸡骨头。紧接着传来脚步声，众人都转头去看是谁来了。邪教徒%cultist%走上前，弯腰捡起一根骨头。他转向卫兵，说这里根本没有孩子失踪，他们的说辞全是谎言。一个瘦巴巴的卫兵歪了歪脑袋。%SPEECH_ON%你他妈又是谁？%SPEECH_OFF%邪教徒朝卫兵们走去，骨头在他靴底下咔嚓作响。他凑到其中一人耳边低语起来。等他说完，卫兵往后一仰。%SPEECH_ON%我在考验他的耐心？%SPEECH_OFF%邪教徒点头道。%SPEECH_ON%要是你让本该永无止境的东西走到了尽头，后果将可怕到让你相信，自己曾活在这世上本就是个天大的错误。事实的确如此，一切都是如此。%SPEECH_OFF%卫兵们面面相觑。其中一人奉上几枚克朗，仿佛要借此赎罪。你欣然收下，奇怪的是，这些克朗摸着竟是温热的。%cultist%转过身点了点头，低声念叨着某些远超你理解的存在有着怎样的决心。你低头看看那些骨头，可你不记得战团买过鸡，也不记得进城时路边有过鸡舍。%SPEECH_ON%那些东西看着像——%SPEECH_OFF%解剖学家谈起那些东西像什么时嗓门有点太大，你当即打断他，匆匆撤出这条街，免得这场古怪的骚动再生枝节。}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "咱们赶紧离开这里吧。",
					function getResult( _event )
					{
						return 0;
					}

				}
			],
			function start( _event )
			{
				local initiativeBoost = this.Math.rand(1, 3);
				_event.m.Cultist.getBaseProperties().Initiative += initiativeBoost;
				_event.m.Cultist.getSkills().update();
				this.List.push({
					id = 16,
					icon = "ui/icons/initiative.png",
					text = _event.m.Cultist.getName() + " 获得了 [color=" + this.Const.UI.Color.PositiveEventValue + "]+" + initiativeBoost + "[/color]主动值"
				});
				this.World.Assets.addMoney(75);
				this.List.push({
					id = 10,
					icon = "ui/icons/asset_money.png",
					text = "你获得了[color=" + this.Const.UI.Color.PositiveEventValue + "]75[/color]克朗"
				});
				this.Characters.push(_event.m.Anatomist.getImagePath());
				this.Characters.push(_event.m.Cultist.getImagePath());
			}

		});
		this.m.Screens.push({
			ID = "Killer",
			Text = "[img]gfx/ui/events/event_20.png[/img]{当你张嘴要回答时，突然一名女子尖叫。两派人马看向声音传来的方向，只见一个半裸男子在绳索末端扭动着，脖子扭曲到了最不可能存活的角度。然而要了他命的并非那一坠。他身上早被各式刑具切割得血肉模糊，残缺不全。阳台上有个人影正俯视下方，兜帽深处一双眼睛满是疯狂，底下那抹坏笑更是看不出半分愧疚。卫兵们大喊着追了过去，那人大笑着从阳台上消失了。你听见卫兵追逐凶手的脚步声一路朝%townname%深处远去。没过多久，你便只能听见尸体上的血偶尔滴落的声音，还有巷子里赶来舔血的野狗发出的咂嘴声。%anatomist%仔细端详着尸体。他刚张嘴，在逃杀人犯%killer%就突然出现了。%SPEECH_ON%队长，你好。我觉得你会喜欢这些东西。%SPEECH_OFF%他递给你一些可以附在盔甲上的配件，金属上沾满了鲜血。不用是什么天才也能猜到这东西的来历，不过东西实在不错，值得留下。你告诉他把它擦干净，放到库存中。那人点了点头，长长地吸了一口气，随即咧嘴一笑，长长地呼出了这口气。%SPEECH_ON%大城市的日子真叫人喜欢，你说是不是？%SPEECH_OFF%}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "至少还有人过得很开心。",
					function getResult( _event )
					{
						return 0;
					}

				}
			],
			function start( _event )
			{
				local attachmentList = [
					"mail_patch_upgrade",
					"double_mail_upgrade"
				];
				local item = this.new("scripts/items/armor_upgrades/" + attachmentList[this.Math.rand(0, attachmentList.len() - 1)]);
				this.List.push({
					id = 10,
					icon = "ui/items/" + item.getIcon(),
					text = "你获得了" + item.getName()
				});
				this.World.Assets.getStash().add(item);
				this.Characters.push(_event.m.Anatomist.getImagePath());
				this.Characters.push(_event.m.Killer.getImagePath());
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

		if (this.World.Assets.getMoney() < 900)
		{
			return;
		}

		local towns = this.World.EntityManager.getSettlements();
		local nearTown = false;
		local town;
		local playerTile = this.World.State.getPlayer().getTile();

		foreach( t in towns )
		{
			if (t.isSouthern() || t.getSize() < 2)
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
		local anatomist_candidates = [];
		local cultist_candidates = [];
		local hedge_candidates = [];
		local killer_candidates = [];

		foreach( bro in brothers )
		{
			if (bro.getBackground().getID() == "background.anatomist" && !bro.getSkills().hasSkill("injury.broken_nose"))
			{
				anatomist_candidates.push(bro);
			}
			else if (bro.getBackground().getID() == "background.cultist" || bro.getBackground().getID() == "background.converted_cultist")
			{
				cultist_candidates.push(bro);
			}
			else if (bro.getBackground().getID() == "background.hedge_knight")
			{
				hedge_candidates.push(bro);
			}
			else if (bro.getBackground().getID() == "background.killer_on_the_run")
			{
				killer_candidates.push(bro);
			}
		}

		if (cultist_candidates.len() > 0)
		{
			this.m.Cultist = cultist_candidates[this.Math.rand(0, cultist_candidates.len() - 1)];
		}

		if (hedge_candidates.len() > 0)
		{
			this.m.Hedge = hedge_candidates[this.Math.rand(0, hedge_candidates.len() - 1)];
		}

		if (killer_candidates.len() > 0)
		{
			this.m.Killer = killer_candidates[this.Math.rand(0, killer_candidates.len() - 1)];
		}

		if (anatomist_candidates.len() == 0)
		{
			return;
		}

		this.m.Anatomist = anatomist_candidates[this.Math.rand(0, anatomist_candidates.len() - 1)];
		this.m.Town = town;
		this.m.Score = 8 + anatomist_candidates.len();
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
			"blackmail",
			750
		]);
		_vars.push([
			"cultist",
			this.m.Cultist != null ? this.m.Cultist.getNameOnly() : ""
		]);
		_vars.push([
			"hedgeknight",
			this.m.Hedge != null ? this.m.Hedge.getNameOnly() : ""
		]);
		_vars.push([
			"killer",
			this.m.Killer != null ? this.m.Killer.getNameOnly() : ""
		]);
		_vars.push([
			"townname",
			this.m.Town.getName()
		]);
	}

	function onClear()
	{
		this.m.Anatomist = null;
		this.m.Cultist = null;
		this.m.Hedge = null;
		this.m.Killer = null;
		this.m.Town = null;
	}

});
