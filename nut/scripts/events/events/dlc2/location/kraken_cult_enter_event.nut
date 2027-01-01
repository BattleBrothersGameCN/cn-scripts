this.kraken_cult_enter_event <- this.inherit("scripts/events/event", {
	m = {
		Replies = [],
		Results = [],
		Texts = [],
		Hides = 0,
		Dust = 0,
		IsPaid = false
	},
	function create()
	{
		this.m.ID = "event.location.kraken_cult_enter";
		this.m.Title = "当你接近时……";
		this.m.Cooldown = 999999.0 * this.World.getTime().SecondsPerDay;
		this.m.IsSpecial = true;
		this.m.Texts.resize(4);
		this.m.Texts[0] = "那么，你是谁？";
		this.m.Texts[1] = "那么，你到底知道些什么？";
		this.m.Texts[2] = "你是个十足的疯子。";
		this.m.Texts[3] = "那么，我能帮上什么忙？";
		this.m.Screens.push({
			ID = "A",
			Text = "[img]gfx/ui/events/event_120.png[/img]{你在沼泽中偶然发现一个女人，她孤身一人，背着行囊，挎篮里装着几卷像是地图的东西。左胯挂着一把匕首，右胯则挂着锅碗瓢盆。附近有一堆被踢散的篝火，还有塞在天鹅绒袜子里的一摞大部头。她和她所有的东西都被泥地中的绿色植物包围着。她站在那里看着你，你也盯着她看。在沼泽中，一个女人独自在外是不寻常的。她迟疑地露出一丝古怪的微笑。%SPEECH_ON%你好。%SPEECH_OFF%你手握剑柄，盯着周围寻找潜伏者。你问她在这条路上做什么，她说你不会相信。你见过的怪事够多了，她就算说出再疯狂的话，你也愿意信上几分。女人点了点头。%SPEECH_ON%好吧，那么过来吧，我给你看看。%SPEECH_OFF%}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "让我们看一眼。",
					function getResult( _event )
					{
						return "B";
					}

				},
				{
					Text = "不用了，我们走。",
					function getResult( _event )
					{
						return 0;
					}

				}
			],
			function start( _event )
			{
				this.World.Flags.set("IsKrakenCultVisited", true);
				this.World.Flags.set("KrakenCultStage", 0);

				if (this.World.State.getLastLocation() != null)
				{
					this.World.State.getLastLocation().setVisited(false);
				}
			}

		});
		this.m.Screens.push({
			ID = "B",
			Text = "[img]gfx/ui/events/event_120.png[/img]{你警告战团要小心湿地中隐藏的无赖，但他们只是笑着说你要是这么欲火难耐，早该在妓院停一停了。无视他们，你朝这位女子走去。你发现她坐在一根原木上，手里转着一个菌盖，她讲话相当诚实。%SPEECH_ON%我在寻找一只怪物，无论是真实还是虚幻，对我来说都是个怪物。明白吗？%SPEECH_OFF%从某种程度上来说，你理解了。并不是所有的怪物都是真实存在的，这沼泽里的娘们说不定就是个疯子。你问她这个所谓的野兽是什么。她吃了蘑菇，然后拿起一本书，朝你扔了过来。你翻到夹着一片树叶的那一页。画上那东西看起来像只章鱼，每条触手都有一艘长船那么大。它正在与整个海军战斗，似乎甚至能赢。这位女子向前倾身，她的青色瘦弱的手像葛藤一样挂在膝盖之间。%SPEECH_ON%我正在寻找的怪物就是克拉肯。%SPEECH_OFF%}",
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
			Text = "[img]gfx/ui/events/event_120.png[/img]{女人向后倾斜身体。她吃了另一个蘑菇，转头用匕首刺向正爬过木头的虫子。她毫不迟疑地从匕首尖上咬下虫子，一边嚼着虫壳一边说道。%SPEECH_ON%换在平时，我才不会多说，早就拿这把匕首冲着你那玩意儿比画了，但我觉得你很愿意帮助我，我从你的眼神中看到了这点。你是个杀手、凶手、色狼、财迷，还是个他妈的疯子。%SPEECH_OFF%女人咽下剩余的虫肉，像吐瓜子壳一样吐出残渣。她点了点头。%SPEECH_ON%我是一位富有贵族的女儿，但我现在显然已经远离了那种生活。%SPEECH_OFF%确实如此。}",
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
			Text = "[img]gfx/ui/events/event_120.png[/img]{她转向书本，盯着它们，仿佛那是坟墓一般。%SPEECH_ON%我父亲拥有这片土地上最大的图书馆之一，在那里我发现了这个沼泽的故事。写下这些故事的人都在不知不觉间重复着彼此的话。十年前。一百年前。一千年前。同样的故事。一个关于人们到这里来，然后消失的故事。没人追根究底，给出的解释也含糊不清。强盗。疾病。一个学者只是说那些人被这个沼泽美景所吸引，然后决定留下来。你相信吗？沼泽里有什么美景？%SPEECH_OFF%你坏笑着说，眼前不就有一位吗。她笑了起来。%SPEECH_ON%我已经好几个月没有看到过自己，但我说真的，陌生人。我已经搜索过这些地方，但我什么都没找到。%SPEECH_OFF%她伸手指着四周的书本。%SPEECH_ON%一共二十起失踪案，人数多达三百。他们身披盔甲，带着马匹，有的跟着商队，有的护送贵人，可我找遍了这地方，连个鬼影都没发现。%SPEECH_OFF%你怀疑如果你在沼泽地里死掉了，也没有人会在乎你，但那么多的故事还是有点可疑的。}}",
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
			Text = "[img]gfx/ui/events/event_120.png[/img]{她耸了耸肩。%SPEECH_ON%也许是吧，但至少我没有雇佣一个充满混蛋的战团。%SPEECH_OFF%你回头看了一眼%companyname%的弟兄们，营地一头有人正在挥拳互殴，在中间有人把沼泽蛇塞进了一个睡觉的佣兵的裤子里，而在较近的一侧，有几个人正指着你们两个，一边捂着自己的下体，一边对着空气做着挺动。你转过头告诉她，他们还不错。就在这时，一个佣兵隔着沼泽扯开嗓子喊道。%SPEECH_ON%跟她讲讲那回大家都他妈死光了，实在没别人了，我们才让你当上队长的事！姑娘们就爱听英雄事迹！%SPEECH_OFF%你微笑着重复了一遍。%SPEECH_ON%老实说，他们还算不错。%SPEECH_OFF%}",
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
		this.m.Screens.push({
			ID = "C",
			Text = "[img]gfx/ui/events/event_120.png[/img]{那个女人在她的背包里翻找，拿出了一枚式样从未见过的纹章戒指。她像弹一枚不值钱的假币似的把它弹给了你。%SPEECH_ON%我还有一堆这样的东西，不过不在这。我可不想让你动了劫财劫色的念头。但如果你帮我做点事，我就会送你一箱子这样的东西。%SPEECH_OFF%你把戒指揣进口袋，问她需要做什么。她回答道。%SPEECH_ON%我也不是完全确定。水手们说克拉肯和鲸鱼是天敌，但是，你看，这附近没有鲸鱼了——我们毕竟是在陆地上。不过有些东西很接近。就是沼泽里的巨魔。我猜想克拉肯经过了漫长的岁月，向内陆迁移，并吞食了它所能找到的食物，就像在海中一样，在这里也找到了一个敌人。给我带来%hides%张巨魔皮，没准儿我就能把这头怪兽从沉睡中引出来。%SPEECH_OFF%苏醒？它会在哪里睡觉呢？你耸了耸肩，想着如果她愿意摆脱这样华美的珠宝，你会非常乐意帮她个忙。}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "我会把兽皮带给你的。",
					function getResult( _event )
					{
						this.World.Flags.set("KrakenCultStage", 1);
						return 0;
					}

				}
			],
			function start( _event )
			{
				if (this.World.State.getLastLocation() != null)
				{
					this.World.State.getLastLocation().setVisited(false);
				}

				if (!_event.m.IsPaid)
				{
					_event.m.IsPaid = true;
					local item = this.new("scripts/items/loot/signet_ring_item");
					this.World.Assets.getStash().add(item);
					this.List.push({
						id = 10,
						icon = "ui/items/" + item.getIcon(),
						text = "你获得了" + this.Const.Strings.getArticle(item.getName()) + item.getName()
					});
				}
			}

		});
		this.m.Screens.push({
			ID = "D",
			Text = "[img]gfx/ui/events/event_120.png[/img]{你把巨魔皮带给那个女人，却发现这里又多了些人。几个男人和女人到处闲逛、在沼泽里乱翻，吃野菌。他们问你是不是来帮忙找克拉肯的。你板着脸反问他们是不是也冲着报酬来的，因为你他妈才不肯跟他们分。然后那位女性叫住了你，向你跑来。她偏过头，像拧脏抹布似的从头发里拧出沼泽的泥水。%SPEECH_ON%那是我要的……没错，就是它们！%SPEECH_OFF%她打了个响指，几个帮手拿走了兽皮。你问这些人是谁。她耸耸肩。%SPEECH_ON%他们刚刚开始到这里来，我猜。他们说他们在这里是天命，我也没理由去挑战这点。不，我也不会向他们支付我欠你的那份报酬。他们光是能待在这儿就很高兴了，远离别处，永远远离一切。%SPEECH_OFF%你挑了挑眉。}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "那么交易完成了？",
					function getResult( _event )
					{
						return "E";
					}

				}
			],
			function start( _event )
			{
				local items = this.World.Assets.getStash().getItems();
				local num = 0;

				foreach( i, item in items )
				{
					if (item == null)
					{
						continue;
					}

					if (item.getID() == "misc.unhold_hide")
					{
						this.List.push({
							id = 10,
							icon = "ui/items/" + item.getIcon(),
							text = "你失去了" + this.Const.Strings.getArticle(item.getName()) + item.getName()
						});
						items[i] = null;
						num = ++num;

						if (num >= _event.m.Hides)
						{
							break;
						}
					}
				}

				_event.m.IsPaid = false;
			}

		});
		this.m.Screens.push({
			ID = "E",
			Text = "[img]gfx/ui/events/event_120.png[/img]{皮革已经交付，你请求应得的报酬。她像打发乞丐一样又扔给你一枚纹章戒指，然后招手示意你到她的书堆旁去。当你走过去时，你看见帮手们正在裁剪巨魔皮。他们似乎正在制作披风。女人开口道。%SPEECH_ON%我认为我们离觉醒更近了。这里的帮手们说他们看到了星星，但我认为他们真正看到的是萤火虫。我自己有时也看到它们。在黑暗中发光的小虫子。我试过捕捉一些，但它们总是一闪而逝。%SPEECH_OFF%好的。你再次要求支付报酬。她的回答是重新打开那本古书，看着那幅水手遭克拉肯袭击的画。%SPEECH_ON%有这么多的帮手，我有更多的时间深入研究书籍，在那段时间里我注意到了一些东西。你在这张图片中看到了什么？现在仔细看看。%SPEECH_OFF%你盯着图片，但耸了耸肩。她用手指一一划过画里的细节，仿佛正随着自己的讲述把它们当场刻画出来。%SPEECH_ON%月光。这场战斗发生在夜间。这里飞翔的是什么？海鸥吗？不，是蝙蝠。这些蝙蝠在大海中心到底在干什么呢？再看这个掌舵的人，他有着长长的耳朵和一件黑色的斗篷。有趣的人物，不是吗？再往后翻几页看这段记载，原话是‘一个流浪汉从斗篷里放出蝙蝠，掩护自己逃跑’。够特别的吧？我想它们叫死灵学者，是古代的生物。我觉得它们并没有遭到克拉肯的伏击，反而是在猎杀克拉肯。%SPEECH_OFF%叹了口气，你问她需要什么。女人拍上那本书。%SPEECH_ON%这要看它们存不存在，我没亲眼见过它们，倒是见过萨满和魔法师摆弄那种古怪的闪光灰烬。也许是诡计，也许不是。给我带来%remains%堆这些夜行者留下的闪光灰烬，没准儿我们就能引出克拉肯了。%SPEECH_OFF%女人兴奋地吃着更多的蘑菇。她停下来，咧嘴一笑，牙齿全成了黑色的菌盖。%SPEECH_ON%当然，到时候你的克朗也就到手了。%SPEECH_OFF%}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "尘归尘，咱们还得去找灰烬。",
					function getResult( _event )
					{
						this.World.Flags.set("KrakenCultStage", 2);
						return 0;
					}

				}
			],
			function start( _event )
			{
				if (this.World.State.getLastLocation() != null)
				{
					this.World.State.getLastLocation().setVisited(false);
				}

				if (!_event.m.IsPaid)
				{
					_event.m.IsPaid = true;
					local item = this.new("scripts/items/loot/signet_ring_item");
					this.World.Assets.getStash().add(item);
					this.List.push({
						id = 10,
						icon = "ui/items/" + item.getIcon(),
						text = "你获得了" + this.Const.Strings.getArticle(item.getName()) + item.getName()
					});
				}
			}

		});
		this.m.Screens.push({
			ID = "F",
			Text = "[img]gfx/ui/events/event_120.png[/img]{你已经在这里待了很长一段时间，本以为这个地方越来越熟悉，但这片沼泽却突然显得诡异而陌生，就像走进一间老卧室却发现有东西被移动了一样。\n\n你发现那个女人站在远处，她的助手们在她身后排成队伍。他们都穿着巨魔皮制成的斗篷，蹲在一团团绿光前，用双手把光团捧起来。每一抹碧光里都隐约映出咧开的笑嘴，随着理智逐渐消散，那些嘴唇间发出轻轻的嘶嘶声。女人的书籍、卷轴和文件散落在周围。一股雾气萦绕着，带来了可怕的气味。你问你的钱在哪里。女人露出了笑容，她的眼睛发黄，嘴唇干燥而开裂，蘑菇碎片散落在她的脸颊上。%SPEECH_ON%佣兵想拿他的克朗！这里什么也没有，只有解脱！逃离世间的一切！%SPEECH_OFF%}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "这是怎么回事？",
					function getResult( _event )
					{
						return "G";
					}

				},
				{
					Text = "我要求立即付款。",
					function getResult( _event )
					{
						return "G";
					}

				}
			],
			function start( _event )
			{
			}

		});
		this.m.Screens.push({
			ID = "G",
			Text = "[img]gfx/ui/events/event_103.png[/img]{你看着其中一名助手突然飘起，绿光中你看到光滑的触手将他向后拖，仿佛大地裂开，成千上万根湿漉漉的枝杈扭曲作响，淌着水珠，一排排的尖牙竞相簇拥，互相撞击，而助手被扔进它的口中，牙龈一阵扭动，剥掉了他的衣服，剔去了他的血肉，扯断了他的四肢，把他彻底碾碎。那名女子又咬了一口蘑菇，然后她的手抚摸着一团团绿光，你能看见每团光下都有触手在蠕动。%SPEECH_ON%加入我们，佣兵！让“万兽之王”享受它的盛宴！%SPEECH_OFF%}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "列队！",
					function getResult( _event )
					{
						this.World.State.getLastLocation().setFaction(this.World.FactionManager.getFactionOfType(this.Const.FactionType.Beasts).getID());
						this.World.Events.showCombatDialog(true, true, true);
						return 0;
					}

				}
			],
			function start( _event )
			{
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
				  // [028]  OP_CLOSE          0      4    0    0
			}
		}

		if (n == 0)
		{
			_to.push({
				Text = $[stack offset 0].m.Texts[3],
				function getResult( _event )
				{
					return "C";
				}

			});
		}
	}

	function onUpdateScore()
	{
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

		if (this.m.Hides == 0)
		{
			local stash = this.World.Assets.getStash().getItems();
			local hides = 0;

			foreach( item in stash )
			{
				if (item != null && item.getID() == "misc.unhold_hide")
				{
					hides = ++hides;
				}
			}

			this.m.Hides = hides + 3;
		}
		else if (this.m.Dust == 0)
		{
			local stash = this.World.Assets.getStash().getItems();
			local dust = 0;

			foreach( item in stash )
			{
				if (item != null && item.getID() == "misc.vampire_dust")
				{
					dust = ++dust;
				}
			}

			this.m.Dust = dust + 3;
		}
	}

	function onPrepareVariables( _vars )
	{
		_vars.push([
			"hides",
			this.m.Hides
		]);
		_vars.push([
			"remains",
			this.m.Dust
		]);
	}

	function onDetermineStartScreen()
	{
		if (!this.World.Flags.get("IsKrakenCultVisited"))
		{
			return "A";
		}
		else if (this.World.Flags.get("KrakenCultStage") == 0)
		{
			return "B";
		}
		else if (this.World.Flags.get("KrakenCultStage") == 1)
		{
			local stash = this.World.Assets.getStash().getItems();
			local hides = 0;

			foreach( item in stash )
			{
				if (item != null && item.getID() == "misc.unhold_hide")
				{
					hides = ++hides;
				}
			}

			if (hides >= this.m.Hides)
			{
				return "D";
			}
			else
			{
				return "C";
			}
		}
		else if (this.World.Flags.get("KrakenCultStage") == 2)
		{
			local stash = this.World.Assets.getStash().getItems();
			local dust = 0;

			foreach( item in stash )
			{
				if (item != null && item.getID() == "misc.vampire_dust")
				{
					dust = ++dust;
				}
			}

			if (dust >= this.m.Dust)
			{
				return "F";
			}
			else
			{
				return "E";
			}
		}
	}

	function onClear()
	{
	}

	function onSerialize( _out )
	{
		this.event.onSerialize(_out);
		_out.writeU8(this.m.Hides);
		_out.writeU8(this.m.Dust);
		_out.writeBool(this.m.IsPaid);
	}

	function onDeserialize( _in )
	{
		this.event.onDeserialize(_in);

		if (_in.getMetaData().getVersion() >= 43)
		{
			this.m.Hides = _in.readU8();
			this.m.Dust = _in.readU8();
			this.m.IsPaid = _in.readBool();
		}
	}

});
