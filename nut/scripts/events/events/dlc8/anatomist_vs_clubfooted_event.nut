this.anatomist_vs_clubfooted_event <- this.inherit("scripts/events/event", {
	m = {
		Anatomist = null,
		Clubfooted = null
	},
	function create()
	{
		this.m.ID = "event.anatomist_vs_clubfooted";
		this.m.Title = "露营时……";
		this.m.Cooldown = 9999.0 * this.World.getTime().SecondsPerDay;
		this.m.Screens.push({
			ID = "A",
			Text = "[img]gfx/ui/events/event_05.png[/img]{你发现解剖学家%anatomist%正盯着%clubfoot%那只怪脚看。说得具体点，这脚活像一袋锤子。那玩意儿又丑又恶心，自然也让他难以尽到佣兵的全部职责。奇怪的是，据说这只脚颇受女人们欢迎，不过这只是未经证实的传闻。不管怎样，解剖学家向你提出了建议。%SPEECH_ON%这人的畸形足其实算不上什么罕见的毛病。年幼时很容易矫正，可年纪越大，矫正的手术就越难做。幸运的是，我是一位受过训练的解剖学家，在这个问题上拥有极其丰富的知识。如果你允许我，我愿试着替他治治，这倒霉的毛病本不必跟着他一辈子。%SPEECH_OFF%%clubfoot%自己点头表示，如果你认为这是最好的办法，他就准备试一试。}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "动手吧，拿出你的本事来。",
					function getResult( _event )
					{
						return this.Math.rand(1, 100) <= 50 ? "B" : "C";
					}

				},
				{
					Text = "不，风险太大了。",
					function getResult( _event )
					{
						return "E";
					}

				}
			],
			function start( _event )
			{
				this.Characters.push(_event.m.Anatomist.getImagePath());
				this.Characters.push(_event.m.Clubfooted.getImagePath());
			}

		});
		this.m.Screens.push({
			ID = "B",
			Text = "[img]gfx/ui/events/event_05.png[/img]{你同意了%anatomist%的建议。他和那位畸形足患者，一个走，一个跛，动身去做手术。自然地，你也跟了上去。你看着%anatomist%把%clubfoot%的脚放在凳子上。他拿出一块早已被咬出深深牙印的木头，然后拿出一瓶液体，拔开塞子，将液体涂抹在木头上，自己先喝了一口，然后把剩下的递给了他的病人。%clubfoot%喝完液体，咬着木头。接下来是一连串恶心的折腿、打石膏、换石膏的过程。%anatomist%拿起手术刀切了下去，一边动手一边咧嘴狂笑。%clubfoot%早就晕了过去。\n\n最后，%clubfoot%的腿被折腾得不成样子，裹满了石膏。%anatomist%说手术很成功，但是康复期会相当漫长。以后得给脚反复换石膏，每换一次就把脚再掰正一点，终归能矫正过来。神志不清的%clubfoot%望着自己的脚笑了。%SPEECH_ON%值得的，队长。不论对我，还是对%companyname%，都值得。%SPEECH_OFF%这个尽职尽责又药劲十足的佣兵随即向后一倒，打着呼噜睡着了。}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "走吧走吧，兄弟，你的人生你做主。",
					function getResult( _event )
					{
						return 0;
					}

				}
			],
			function start( _event )
			{
				_event.m.Clubfooted.getSkills().removeByID("trait.clubfooted");
				this.List.push({
					id = 10,
					icon = "ui/traits/trait_icon_23.png",
					text = _event.m.Clubfooted.getName() + "不再患有畸形足"
				});
				local injury = _event.m.Clubfooted.addInjury([
					{
						ID = "injury.broken_leg",
						Threshold = 0.0,
						Script = "injury/broken_leg_injury"
					}
				]);
				this.List.push({
					id = 11,
					icon = injury.getIcon(),
					text = _event.m.Clubfooted.getName() + " 遭受 " + injury.getNameOnly()
				});
				injury = _event.m.Clubfooted.addInjury([
					{
						ID = "injury.cut_achilles_tendon",
						Threshold = 0.0,
						Script = "injury/cut_achilles_tendon_injury"
					}
				]);
				this.List.push({
					id = 12,
					icon = injury.getIcon(),
					text = _event.m.Clubfooted.getName() + " 遭受 " + injury.getNameOnly()
				});
				_event.m.Clubfooted.improveMood(1.0, "他的畸形足被治愈了。");
				this.Characters.push(_event.m.Anatomist.getImagePath());
				this.Characters.push(_event.m.Clubfooted.getImagePath());
			}

		});
		this.m.Screens.push({
			ID = "C",
			Text = "[img]gfx/ui/events/event_05.png[/img]{你不情愿地让解剖学家%anatomist%开始工作。你本想跟他和%clubfoot%一起进帐篷，可为了治脚先把脚掰断这事，你怎么想都觉得……站不住脚。于是你去干自己最喜欢的活儿，清点物资。安安静静记下什么东西有多少，还需要多少，战团消耗这些东西有多快，实在妙趣横生。\n\n没有什么比清点物资更叫人快活了。唯一能搅了这份兴致的，恐怕就是%clubfoot%突然从你特意避开的那顶帐篷里发出的凄厉惨叫。尖叫声响彻四周，你跑进帐篷，发现%anatomist%站在一旁擦拭额上的汗水。%SPEECH_ON%你好，队长。总之，让我这样总结一下。正如你所看到的，发生了一些无法预料的并发症。当然，他会康复，你不必担心，不过那只畸形足还是老样子。事实证明，呃，我的疗法对它不太管用。%SPEECH_OFF%你看着%clubfoot%。他现在已经昏迷，他的腿在膝盖以下扭曲得像一块抹布。解剖学家恭敬地点点头。%SPEECH_ON%别担心这个，我会解决的。只需要这个人停止尖叫和动来动去，我好好喘口气，就行了。你想看吗？%SPEECH_OFF%解剖学家抓起那人的脚，那只脚在他手里软塌塌地晃荡着，活像一团面。你摇了摇头，赶快离开帐篷。}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "哎呀呀。",
					function getResult( _event )
					{
						return 0;
					}

				}
			],
			function start( _event )
			{
				local injury = _event.m.Clubfooted.addInjury([
					{
						ID = "injury.broken_leg",
						Threshold = 0.0,
						Script = "injury/broken_leg_injury"
					}
				]);
				this.List.push({
					id = 10,
					icon = injury.getIcon(),
					text = _event.m.Clubfooted.getName() + " 遭受 " + injury.getNameOnly()
				});
				injury = _event.m.Clubfooted.addInjury([
					{
						ID = "injury.traumatized",
						Threshold = 0.0,
						Script = "injury_permanent/traumatized_injury"
					}
				]);
				this.List.push({
					id = 11,
					icon = injury.getIcon(),
					text = _event.m.Clubfooted.getName() + " 遭受 " + injury.getNameOnly()
				});
				_event.m.Clubfooted.worsenMood(this.Const.MoodChange.PermanentInjury, "被疯子拿来做实验");
				this.Characters.push(_event.m.Anatomist.getImagePath());
				this.Characters.push(_event.m.Clubfooted.getImagePath());
			}

		});
		this.m.Screens.push({
			ID = "E",
			Text = "[img]gfx/ui/events/event_05.png[/img]{你好奇地看着%anatomist%。%SPEECH_ON%我这儿是养赛马的地方吗？他要想养好那只坏脚，大可以体体面面地告老还乡。咱们可不需要这些稀奇古怪的实验，只有旧神才知道最后会弄出什么结果。%SPEECH_OFF%解剖学家清清嗓子，说手术相当简单，却又说漏了嘴，提到做完手术能取得多么重大的科研成果，可见他根本没在替%clubfoot%着想。你告诉他这事没得商量。}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "一拐一拐地走吧。",
					function getResult( _event )
					{
						return 0;
					}

				}
			],
			function start( _event )
			{
				_event.m.Anatomist.worsenMood(1.0, "被剥夺了研究机会");

				if (_event.m.Anatomist.getMoodState() < this.Const.MoodState.Neutral)
				{
					this.List.push({
						id = 10,
						icon = this.Const.MoodStateIcon[_event.m.Anatomist.getMoodState()],
						text = _event.m.Anatomist.getName() + this.Const.MoodStateEvent[_event.m.Anatomist.getMoodState()]
					});
				}

				this.Characters.push(_event.m.Anatomist.getImagePath());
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

		local brothers = this.World.getPlayerRoster().getAll();
		local anatomistCandidates = [];
		local clubfootedCandidates = [];

		foreach( bro in brothers )
		{
			if (bro.getBackground().getID() == "background.anatomist")
			{
				anatomistCandidates.push(bro);
			}
			else if (bro.getBackground().getID() != "background.anatomist" && bro.getSkills().hasSkill("trait.clubfooted"))
			{
				clubfootedCandidates.push(bro);
			}
		}

		if (clubfootedCandidates.len() == 0 || anatomistCandidates.len() == 0)
		{
			return;
		}

		this.m.Clubfooted = clubfootedCandidates[this.Math.rand(0, clubfootedCandidates.len() - 1)];
		this.m.Anatomist = anatomistCandidates[this.Math.rand(0, anatomistCandidates.len() - 1)];
		this.m.Score = 5 * clubfootedCandidates.len();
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
			"clubfoot",
			this.m.Clubfooted.getName()
		]);
	}

	function onClear()
	{
		this.m.Anatomist = null;
		this.m.Clubfooted = null;
	}

});
