this.goblin_city_enter_event <- this.inherit("scripts/events/event", {
	m = {},
	function create()
	{
		this.m.ID = "event.location.goblin_city_enter";
		this.m.Title = "当你接近时……";
		this.m.Cooldown = 999999.0 * this.World.getTime().SecondsPerDay;
		this.m.IsSpecial = true;
		this.m.Screens.push({
			ID = "A",
			Text = "[img]gfx/ui/events/event_119.png[/img]{%randombrother%摇了摇头。%SPEECH_ON%咱们竟容这等景象出现在世上。愿旧神怜悯咱们。%SPEECH_OFF%地精城市被隔离在对峙的山脉之间。说地精在山脉周围建城就像是说一个士兵拿敌人的胸膛当剑鞘一样。这些叽叽喳喳的绿皮族并没有为这片土地增色添彩，相反却亵渎了这里，砍伐原有的树木以建矿井，用锈迹斑斑的窝棚和简屋搭出一座迷宫，竖立邪教图腾，挖出简陋的祭祀坑，还把用不着的木材堆成山，仿佛不明目张胆地糟蹋一番，就还没把这片山地毁坏到家。\n\n不过，在地精这堆破烂建筑的后面，倒真有个城中心，几座塔楼与周围的破屋格格不入。这里显然是地精占来的古代遗迹，那里的建筑石雕不同于你所见过的任何建筑，肯定也不在绿皮族能力之内。在城墙上徘徊的地精站得笔直，显得非常自豪，仿佛走进了这样神圣的地方。堡垒里似乎住着地位更高的贵族，那些地精衣着讲究，还有仆人忙前忙后。跟在人类那里一样，这意味着有不少好东西可抢。\n\n难得一见的是四处跑动的地精幼崽。如果那真是绿皮族的家庭，那么这里的战斗将是残酷的。这些小虫子不仅仅要保卫他们的狂野和贪婪，同时也要保卫超越自身恶行的部分，而那将使他们变得更加脆弱。}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "有什么计划吗？",
					function getResult( _event )
					{
						return "B";
					}

				},
				{
					Text = "让我们现在离开吧。",
					function getResult( _event )
					{
						return 0;
					}

				}
			],
			function start( _event )
			{
				this.World.Flags.set("IsGoblinCityVisited", true);

				if (this.World.State.getLastLocation() != null)
				{
					this.World.State.getLastLocation().setVisited(false);
				}
			}

		});
		this.m.Screens.push({
			ID = "B",
			Text = "[img]gfx/ui/events/event_119.png[/img]{观察了城市一段时间后，你知道不能直接攻打它。地精实在太多，仗着人多势众，说不定连家眷都会来凑热闹，一起把你们杀光。到头来，你只会给全城的地精多添些屠杀人类的经验。所以你选择等待和思考。然后那个人走过来了。\n\n他穿着轻便的盔甲，用缀满树叶的兜帽遮住底下的金属，腰间挂着好几把剑，撞得叮当作响，背上一杆长矛与一柄斧头交叉斜挂。他停下脚步，肩带上的药瓶碰出一串脆响。你看不到他的脸，更看不到他的眼睛，他刚经历过一场厮杀，身上还滴着血。%SPEECH_ON%尽管他们行为残暴，样貌也很凶残，但地精从某种意义上来说，是个文明的族群。面对毫无来由的野蛮暴行，他们会有所反应。如果你希望引出他们，那么你必须像兽人一样行事。我原打算在野外尽可能多地杀他们的掠夺队、斥候之类的家伙，不过大量摧毁他们的营地也一样管用。双管齐下，准能吓破他们的胆。因为他们最怕的就是横冲直撞的兽人，必定想先下手为强，把兽人消灭掉。%SPEECH_OFF%那个人点了点头，好像你已经同意了某些事情一样。%SPEECH_ON%所以，旅行者，你可以选择你想让这个城市被摧毁的方式。是屠杀他们的掠夺队和斥候，还是烧毁他们前线的据点？你选哪样，剩下的那样就由我一个人去干。等咱们的行动见了成效，就在这里碰头。%SPEECH_OFF%}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "我们要杀掉他们的侦察兵和掠夺队伍。",
					function getResult( _event )
					{
						return "C";
					}

				},
				{
					Text = "我们要铲除他们的前哨。",
					function getResult( _event )
					{
						return "D";
					}

				}
			],
			function start( _event )
			{
			}

		});
		this.m.Screens.push({
			ID = "C",
			Text = "[img]gfx/ui/events/event_119.png[/img]{你告诉他%companyname%会屠杀在野外的地精。他点了点头。%SPEECH_ON%啊，旅行者，这是个好选择。这些队伍一旦失踪，就会动摇绿皮的信心。他们天生就擅长侦察和劫掠，连干这行的都失踪了，准会让他们打心眼里发慌。前哨的守军会撤回城里散播流言，到时候就会有一支远征军开出城去。你在野外对付他们，我会去摧毁大批营地。依我的经验，消灭大约%goblinkillcount%支地精队伍就够了。%SPEECH_OFF%他走了，但是你大声问他是谁，或许一起合作会是个更好的想法。他完全忽视了你，走了。}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "等歼灭%goblinkillcount%支地精队伍后我们就回来。",
					function getResult( _event )
					{
						return 0;
					}

				}
			],
			function start( _event )
			{
				this.World.Flags.set("IsGoblinCityScouts", true);
				this.World.Flags.set("GoblinCityCount", 0);
			}

		});
		this.m.Screens.push({
			ID = "D",
			Text = "[img]gfx/ui/events/event_119.png[/img]{你告诉陌生人%companyname%将负责摧毁营地，他点头赞许。%SPEECH_ON%很好，旅行者，太好了！地精经常派出掠夺队，等他们回去发现老巢烧成了灰，就会回到这里，散播营地被毁的消息，随后再随军出城。很好。我们有一个计划，根据我的经验，你只要摧毁大约%goblinpostcount%座营地就够了。你拿下他们的哨所，我拿下他们的队伍。%SPEECH_OFF%他向前走去，但你喊道询问他是谁，或者也许一起行动会更好。他完全无视你，走开了。}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "我们会在五个前哨点被清除之后返回。",
					function getResult( _event )
					{
						return 0;
					}

				}
			],
			function start( _event )
			{
				this.World.Flags.set("IsGoblinCityOutposts", true);
				this.World.Flags.set("GoblinCityCount", 0);
			}

		});
		this.m.Screens.push({
			ID = "E",
			Text = "[img]gfx/ui/events/event_119.png[/img]{你回到了城市，但你之前遇见的陌生人已经不见了。不过，你看到了一支庞大的地精军队正浩浩荡荡地开出城去。他们脚步一致，发出尖锐的嘈杂声。他们的领袖骑在备了鞍的狼背上，战旗左右摇摆，宛如一支准备出海的舰队。城门口站着地精家庭，他们手里拿着骨头朝前方的行军队伍投掷。有时候你会看到狗或人的断肢被抛下来，哪个地精接到了就像举战利品一样高高举起，周围的队伍欢呼着。整支军队经过需要一个小时的时间，城门口的地精们也逐渐散去，留下了一些守卫。\n\n留下的地精虽说还能让你们打一场硬仗，却不足以挡住%companyname%。}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "准备进攻。",
					function getResult( _event )
					{
						if (this.World.State.getLastLocation() != null)
						{
							this.World.State.getLastLocation().setAttackable(true);
							this.World.State.getLastLocation().m.IsShowingDefenders = true;
						}

						this.World.Events.showCombatDialog(true, true, true);
						return 0;
					}

				},
				{
					Text = "暂且撤退。",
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
			ID = "F",
			Text = "[img]gfx/ui/events/event_119.png[/img]{地精城仍受大量绿皮卫兵的保护。你记得%companyname%还得再消灭几支巡逻队和斥候小队，才能把大军引出城。}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "等歼灭%goblinkillcount%支地精队伍后我们就回来。",
					function getResult( _event )
					{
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
			}

		});
		this.m.Screens.push({
			ID = "G",
			Text = "[img]gfx/ui/events/event_119.png[/img]{地精城仍然由一群小绿皮护卫。你记得%companyname%还需要再摧毁他们几处营地和前哨站，才能把大军引出城。}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "等摧毁%goblinpostcount%座前哨站后我们就回来。",
					function getResult( _event )
					{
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
			}

		});
	}

	function onUpdateScore()
	{
	}

	function onPrepare()
	{
	}

	function onPrepareVariables( _vars )
	{
		_vars.push([
			"goblinkillcount",
			"10"
		]);
		_vars.push([
			"goblinpostcount",
			"5"
		]);
	}

	function onDetermineStartScreen()
	{
		if (!this.World.Flags.get("IsGoblinCityVisited"))
		{
			return "A";
		}
		else if (this.World.Flags.get("IsGoblinCityOutposts") && this.World.Flags.get("GoblinCityCount") >= 5 || this.World.Flags.get("IsGoblinCityScouts") && this.World.Flags.get("GoblinCityCount") >= 10)
		{
			return "E";
		}
		else if (this.World.Flags.get("IsGoblinCityScouts"))
		{
			return "F";
		}
		else if (this.World.Flags.get("IsGoblinCityOutposts"))
		{
			return "G";
		}
		else
		{
			return "A";
		}
	}

	function onClear()
	{
	}

});
