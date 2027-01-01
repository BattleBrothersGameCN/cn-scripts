this.melon_thief_event <- this.inherit("scripts/events/event", {
	m = {
		Other = null,
		Dude = null,
		Town = null
	},
	function create()
	{
		this.m.ID = "event.melon_thief";
		this.m.Title = "%townname%里";
		this.m.Cooldown = 999999.0 * this.World.getTime().SecondsPerDay;
		this.m.Screens.push({
			ID = "A",
			Text = "[img]gfx/ui/events/event_43.png[/img]你看见了一群闹哄哄的村民从前方走来。 他们醉醺醺地抬着一棵砍倒的树，就像一群蚂蚁抬着和它们身形相差巨大的甲虫。 一个蒙着眼、戴着镣铐的男人跨坐在树干上。 当人群慢慢靠近，浓烈的酒味从那些村民身上传来，那感觉就和直面从不断翻滚的沼泽冲出来的臭气一般。\n\n %otherbro% 询问这乱哄哄的人群他们要去哪里。 一个蓄着胡须的汉子突然转向你们，脚跟和脚尖同时着地，猛地刹住脚步，就像一个不协调的木偶。%SPEECH_ON%哦！我们要去给他浇沥青、粘羽毛，就是这个，这个，呃…%SPEECH_OFF%那闹哄哄的人群里面有人大喊着“偷水果的色鬼！”。 那大汉打了个响指。%SPEECH_ON%没错！这个偷瓜贼就要受到，呃……应有的惩罚了。%SPEECH_OFF%",
			Image = "",
			List = [],
			Options = [
				{
					Text = "一个偷瓜贼？",
					function getResult( _event )
					{
						return "B";
					}

				},
				{
					Text = "好吧，这和我们没有任何关系。",
					function getResult( _event )
					{
						return 0;
					}

				}
			],
			function start( _event )
			{
			}

		});
		this.m.Screens.push({
			ID = "B",
			Text = "[img]gfx/ui/events/event_43.png[/img]那名大汉身体似乎因为醉酒而不断摇摆。 他胡子上的啤酒沫都足够灌醉一个小姑娘了。他指了指前方。%SPEECH_ON%这个…就是这个人没错！ 偷了一个瓜－哦，他不仅仅偷了瓜！ 不，他还把那瓜狠狠干了一通！ 当抓住他的时候我们发现在他身边全是他自己弄出来的污水！ 我指的是从他生殖器官里面溢出来的污水！%SPEECH_OFF%你无法理解那个汉子在说什么，你让那个男人解释－这次慢慢地解释。 他甩了甩手似乎不想和你这样的白痴再解释什么。%SPEECH_ON%还有什么好说的？ 他把瓜给干了，就这么回事！ 这种淫行，嗯，这……这可不是寻常法度能管得了的！ 现在滚到一边，陌生人，我们还得去收集羽毛，再给他好好浇上一层沥青，粘满羽毛。要是沥青还有剩，没准再浇一层！%SPEECH_OFF%人群里面的人不断欢呼。",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "你有什么要说的，瓜人？",
					function getResult( _event )
					{
						return "C";
					}

				},
				{
					Text = "跟瓜乱搞？%otherbro%，给这蠢货浇上沥青！",
					function getResult( _event )
					{
						return "H";
					}

				},
				{
					Text = "好吧。不是我们的事。",
					function getResult( _event )
					{
						return 0;
					}

				}
			],
			function start( _event )
			{
			}

		});
		this.m.Screens.push({
			ID = "C",
			Text = "[img]gfx/ui/events/event_43.png[/img]你问那个被绑在树上的男人有什么想要说的，如果有的话。 他耸耸肩说。%SPEECH_ON%一个男人和一个瓜之间发生的事是他们的事情，和别人无关。 没有伤害，没有违法。%SPEECH_OFF%那个汉子用棍子狠狠地抽打了那个人。%SPEECH_ON%别胡扯，直接告诉这个家伙，告诉他你干了什么！%SPEECH_OFF%瓜人叹了口气，点了点头。%SPEECH_ON%好吧，既然没得谈了，我又被架在这上头，连沥青味儿都闻着了，那我就实话实说好了。 我上了一个瓜并且真的很舒服。%SPEECH_OFF%人群中发出骂声和嘘声，而你的士兵们却在彼此之间开怀大笑。",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "我们不能让你们往他身上浇沥青。",
					function getResult( _event )
					{
						return "D";
					}

				},
				{
					Text = "跟瓜乱搞？%otherbro%，去帮忙给这蠢货浇上沥青！",
					function getResult( _event )
					{
						return "H";
					}

				},
				{
					Text = "好吧。不是我们的事。",
					function getResult( _event )
					{
						return 0;
					}

				}
			],
			function start( _event )
			{
			}

		});
		this.m.Screens.push({
			ID = "D",
			Text = "[img]gfx/ui/events/event_43.png[/img]你制止住了那名大汉。%SPEECH_ON%让这个男人走。%SPEECH_OFF%那个人询问你是否是真的要保护这个水果狂。 你点头并且告诉他和一个瓜通奸，的确令人费解又恶心，但是这件事情始终没有对别人造成伤害。 一个喝醉了的农民用拇指指了指身后。%SPEECH_ON%你在说什么？上周我们才把老本特利拖到棚子后头教训了一顿，就因为他扭断了那只可怜鸭子的脖子。%SPEECH_OFF%那个农民皱着眉头喝下了手里面最后一点酒。 他嘟哝着说他真的很想念那只鸭子。 也许是你没把话说清楚，但已经厌倦了和这些白痴胡闹，你拔出剑来把束缚着偷瓜贼的绳子砍断让他自由。 你把剑指向人群，他们便醉醺醺地四散而逃，跌跌撞撞地沿路返回，像在起伏的湖面上打水漂的石子。",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "滚，你们这帮蠢货，快滚！",
					function getResult( _event )
					{
						return "E";
					}

				}
			],
			function start( _event )
			{
			}

		});
		this.m.Screens.push({
			ID = "E",
			Text = "[img]gfx/ui/events/event_43.png[/img]这个“偷瓜贼”靠近你。 他用绳子和布条把裤子系好。%SPEECH_ON%所以，呃，很感激你把我从这可怕的命运中拉出来，我应该怎么报答你？ 我已经厌倦这个镇子上的一切。%SPEECH_OFF%你告诉他佣兵这行可不是说干就能干的好差事。 他抬起自己的手。%SPEECH_ON%听着，要是你怕我糟蹋你们的瓜果，我拿我妈的坟发誓，一定把我那根钻瓜的家伙好好关在裤裆里。%SPEECH_OFF%",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "非常好。欢迎加入%companyname%！",
					function getResult( _event )
					{
						this.World.getPlayerRoster().add(_event.m.Dude);
						this.World.getTemporaryRoster().clear();
						_event.m.Dude.onHired();
						return 0;
					}

				},
				{
					Text = "不，我们可不想每吃一口都得反复检查食物。",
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
					"thief_background"
				]);
				_event.m.Dude.setTitle("西瓜小偷");
				_event.m.Dude.getSprite("head").setBrush("bust_head_03");
				_event.m.Dude.getBackground().m.RawDescription = "%name%只不过是个普通的偷瓜贼 —— 别人问起来你总是这么说。";
				_event.m.Dude.getBackground().buildDescription(true);
				_event.m.Dude.improveMood(1.0, "用瓜满足了自己的需要");
				_event.m.Dude.worsenMood(0.5, "差点被浇上沥青、粘满羽毛");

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

				this.Characters.push(_event.m.Dude.getImagePath());
			}

		});
		this.m.Screens.push({
			ID = "H",
			Text = "[img]gfx/ui/events/event_43.png[/img]%otherbro% 点了点头。%SPEECH_ON%这是我的荣幸！农民们让开，让一个真正的男人来为你们展示一下。%SPEECH_OFF%这个佣兵拿起沥青桶并且把里面的东西全部浇在这个水果通奸者身上。 随着滚烫的液体滋滋作响那个人开始惨叫并且一股浓烈的气味也随着烟雾升腾起来。 你看见 %otherbro% 抓了几只鸡－已经被拔了毛，光秃秃的－并且开始用它们抽打那个偷瓜贼，就像个怒气冲冲的修士挥着链子上的香炉。 那个浑身沥青的男人哀嚎着，一部分是因为痛苦，一部分是因为疑惑。 这些农民，也很疑惑，勉强欢呼起来。 当完成了惩罚，%otherbro% 放下了这些鸡，这时鸡不过是一堆耷拉下来的肉并且上面都是沥青。 他擦了擦前额。%SPEECH_ON%真他妈过瘾，先生。%SPEECH_OFF%",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "他大概没明白我的意思，不过这样也行。",
					function getResult( _event )
					{
						return 0;
					}

				}
			],
			function start( _event )
			{
				this.Characters.push(_event.m.Other.getImagePath());
				_event.m.Other.improveMood(0.5, "施以了应有的惩罚");

				if (_event.m.Other.getMoodState() >= this.Const.MoodState.Neutral)
				{
					this.List.push({
						id = 10,
						icon = this.Const.MoodStateIcon[_event.m.Other.getMoodState()],
						text = _event.m.Other.getName() + this.Const.MoodStateEvent[_event.m.Other.getMoodState()]
					});
				}
			}

		});
	}

	function onUpdateScore()
	{
		if (!this.World.getTime().IsDaytime)
		{
			return;
		}

		if (this.World.getPlayerRoster().getSize() >= this.World.Assets.getBrothersMax())
		{
			return;
		}

		local towns = this.World.EntityManager.getSettlements();
		local nearTown = false;
		local town;
		local playerTile = this.World.State.getPlayer().getTile();

		foreach( t in towns )
		{
			if (!t.isMilitary() && !t.isSouthern() && t.getSize() <= 1 && t.getTile().getDistanceTo(playerTile) <= 4 && t.isAlliedWithPlayer())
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

		foreach( b in brothers )
		{
			candidates.push(b);
		}

		this.m.Other = candidates[this.Math.rand(0, candidates.len() - 1)];
		this.m.Town = town;
		this.m.Score = 10;
	}

	function onPrepare()
	{
	}

	function onPrepareVariables( _vars )
	{
		_vars.push([
			"otherbro",
			this.m.Other != null ? this.m.Other.getName() : ""
		]);
		_vars.push([
			"townname",
			this.m.Town.getName()
		]);
	}

	function onClear()
	{
		this.m.Other = null;
		this.m.Dude = null;
		this.m.Town = null;
	}

});
