this.goblin_city_destroyed_event <- this.inherit("scripts/events/event", {
	m = {},
	function create()
	{
		this.m.ID = "event.location.goblin_city_destroyed";
		this.m.Title = "战斗之后";
		this.m.Cooldown = 999999.0 * this.World.getTime().SecondsPerDay;
		this.m.IsSpecial = true;
		this.m.Screens.push({
			ID = "A",
			Text = "[img]gfx/ui/events/event_119.png[/img]{地精先锋被击败后，你率领军队进攻城市进行洗劫。小个子的地精惨遭杀戮，有的被剥了头皮，有的被砍掉了脑袋。更多的地精像蚂蚁一样在你周围匆忙行走，每个地精都扛着一些东西，比如人类的头骨或宝藏。其中一个扛着一根旗杆四处狂奔，杆上的旗帜还燃着火，另一个则舞动着狼的头颅。你的士兵翻倒茅棚和棚屋，踹倒简陋的棚架，任何呼吸着的东西都被杀死。\n\n你们又盯上了地精用作城市核心的古堡，打算大肆搜刮一番。你进入大厅，发现一个盲地精在那里爬行，脖子上挂着一串人类大腿骨串成的花环。这个绿皮朝你的方向吱哇乱叫，毫无疑问感知到了你的存在，尽管它脸上痛苦的扭曲意味着它也感受到了它的同族被消灭的痛苦。你将这绿皮开膛破肚，让它在石地上死去。你的佣兵们冲在前头，闯进一间满是长老的议事厅，一阵疯狂砍杀，将长老们屠戮殆尽。残肢翻飞，断指四散，鲜血溅上了墙壁和桌面。\n\n你走到城堡的院子里。这里你发现一堆死去的人，有些被肢解，有些被烧焦，还有一个被塞进了一支火把，仿佛那人的胸腔是个火盆。在尸体之后你看见了狼骑兵的狼舍。你放火烧了狼笼，并把它们的驯兽师扔进火里跟它们一起烧死。一只狼逃了出来，身上披着火焰的斗篷，在城市里奔跑，狂吠着、嚎叫着寻找救助。你看着火焰迅速燃烧茅屋和草房。趁你自己还没被这片火海吞噬，你下令士兵撤退，看着整个城市毁于一旦。收拾完这群野蛮的家伙，你开始清点战利品。}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "那是谁？",
					function getResult( _event )
					{
						return "B";
					}

				}
			],
			function start( _event )
			{
			}

		});
		this.m.Screens.push({
			ID = "B",
			Text = "[img]gfx/ui/events/event_119.png[/img]{你数着战利品，策划这次地精屠杀战略的陌生人又出现了。他全身淋满了地精的血和内脏，你甚至看不清他的肤色。他手中拿着几张头皮和一个袋子，耳朵和鼻子从袋口探出来，鲜血从袋底滴下来。他点了点头。%SPEECH_ON%旅行者，一切都好，一切都好。我们做得很好。%SPEECH_OFF%你问他是不是放火的。他点了点头。%SPEECH_ON%地精把后卫部队交错布置在城墙和矿道构成的迷宫里。我关闭他们的逃生通道，把他们全部困在两堵墙之间，关闭出口，关闭入口，然后放火烧掉一切。他们很快就死光了。看来你们这边也很顺利。这些战利品你自己留着吧，我用不上。%SPEECH_OFF%他转身离开。你朝这个疯狂的勇士大喊，询问他开价多少才能加入战团。这次他又回过头来了。%SPEECH_ON%嘿，嘿，哈哈，哈哈哈！旅行者！这个笑话，啊。真逗。真有意思。真的。不过，直到杀光最后一个地精，我都不会停手。%SPEECH_OFF%也罢，人各有志。但你还是很好奇。你问他外面还有多少城市。%SPEECH_ON%23个，哦，对不起，你问的是总共有多少个？我已经摧毁了23个，但还有，啊，两个，三个，嗯。我打赌有四千个。旅途愉快，旅行者。%SPEECH_OFF%这次他永远地离开了。你回头看着%companyname%，弟兄们难得意见一致，巴不得刚才什么都没听到。}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "才这么几座，嗯？",
					function getResult( _event )
					{
						return 0;
					}

				}
			],
			function start( _event )
			{
				this.World.Flags.set("IsGoblinCityDestroyed", true);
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
	}

	function onDetermineStartScreen()
	{
		return "A";
	}

	function onClear()
	{
	}

});
