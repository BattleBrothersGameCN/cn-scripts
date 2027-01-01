this.anatomist_joins_event <- this.inherit("scripts/events/event", {
	m = {
		Dude = null
	},
	function create()
	{
		this.m.ID = "event.anatomist_joins";
		this.m.Title = "在途中……";
		this.m.Cooldown = 30.0 * this.World.getTime().SecondsPerDay;
		this.m.Screens.push({
			ID = "A",
			Text = "[img]gfx/ui/events/event_184.png[/img]{一位身穿灰色布衣的男人向你走来。他没有武器和盔甲，只带着卷轴和纸张，以及一条挂满小药瓶的斜肩带和几个塞满怪异肉块和皮毛的小袋。他向你打招呼。%SPEECH_ON%啊，%companyname%啊。我一直在寻找像你们这样具备……特质的人。你们看，我是一名解剖学家，而且——%SPEECH_OFF%你打断了他。你没工夫听这些沉迷于稀奇古怪玩意儿的人唠叨。你直截了当地告诉他，要么加入，要么走人。 | 你碰到一个人正跪在一条死狗旁边。他用一根长棍探了探狗鼻子，点点头。%SPEECH_ON%正如你看到的，我是一位有名的解剖学家。%SPEECH_OFF%他像个阴森森的提线木偶一样仰起头，说%companyname%治学勤勉，已经渐渐有了名气，而他想入伙。 | 你在石头上发现了一件外套、一条裤子和一双靴子。旁边有几条斜肩带、成沓的纸和古怪的图画。环顾四周，你看到一个人在池塘里嬉戏。他一看到你就吓了一跳，伸手一指。%SPEECH_ON%不要碰那个！嘿，你，别碰任何东西！%SPEECH_OFF%他笨手笨脚地蹚水上岸，两腿溅起阵阵水花。好在你看到他某些部位的毛发浓密得出奇，裆毛给水一浸，倒像是围了块灰毡兜裆布。你拔出剑，那个男人停了下来。%SPEECH_ON%且慢动剑，旅人。我看出来了，你有一颗求知的心，我也是！亲爱的仗剑旅人，我正急需与你我旗鼓相当的同伴。你说我加入你们，怎么样？%SPEECH_OFF%你尽量只看他脖子以上的部分，可一阵劲风吹来，你听见他裆下水珠四溅，就跟落水狗甩毛似的。你往下一瞥，顿时后悔莫及。 | 你遇到一个坐在石头上的男人。他对面的石板上层层叠叠摆着解剖过的动物。小狗、小猫、一只疑似青蛙的东西、某种啮齿动物，还有……一只鸭子。他跳了起来。%SPEECH_ON%旅人，瞧，这是我研究的结果。可我还有许多研究都差得远呢。我可以看出你是一个有好奇心的人，虽然毫无疑问是个蛮子。我想向你提供我的服务，可我得事先声明，我在这些动物身上取得的成果只属于我一个人。%SPEECH_OFF%他伸出胳膊护住那些解剖过的动物，好像你会对它们产生任何兴趣一样。}",
			Banner = "",
			Characters = [],
			Options = [
				{
					Text = "行，我们收下你了。",
					function getResult( _event )
					{
						return "B";
					}

				},
				{
					Text = "我们不需要你的帮助。",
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
					"anatomist_background"
				]);
				this.Characters.push(_event.m.Dude.getImagePath());
			}

		});
		this.m.Screens.push({
			ID = "B",
			Text = "[img]gfx/ui/events/event_184.png[/img]{这个人轻轻地鞠了一躬。%SPEECH_ON%啊，和智识同我相当的人待在一起真是太好了，不过我得提醒他们，有些人比其他人更加平等，如果他们希望阅读我的作品，他们可以提交请求。%SPEECH_OFF%嗯，当然。}",
			Banner = "",
			Characters = [],
			Options = [
				{
					Text = "上车吧。",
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
			Text = "[img]gfx/ui/events/event_184.png[/img]{那人点点头。%SPEECH_ON%情有可原。想当初我碰上比我聪明的人，也是心生嫉妒，人家怎么帮忙我都不肯领情。那么，先生，祝您一路顺风，早日迎头赶上我和我的研究成果！%SPEECH_OFF%}",
			Banner = "",
			Characters = [],
			Options = [
				{
					Text = "行，你也给老子滚。",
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

		if (this.World.Assets.getOrigin().getID() != "scenario.anatomists")
		{
			return;
		}

		if (this.World.getPlayerRoster().getSize() >= this.World.Assets.getBrothersMax())
		{
			return;
		}

		local brothers = this.World.getPlayerRoster().getAll();
		local numAnatomists = 0;

		foreach( bro in brothers )
		{
			if (bro.getBackground().getID() == "background.anatomist")
			{
				numAnatomists++;
			}
		}

		local comebackBonus = numAnatomists < 3 ? 8 : 0;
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
