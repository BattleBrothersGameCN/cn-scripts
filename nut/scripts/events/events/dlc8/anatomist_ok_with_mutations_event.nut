this.anatomist_ok_with_mutations_event <- this.inherit("scripts/events/event", {
	m = {
		Anatomist = null
	},
	function create()
	{
		this.m.ID = "event.anatomist_ok_with_mutations";
		this.m.Title = "在途中……";
		this.m.Cooldown = 14.0 * this.World.getTime().SecondsPerDay;
		this.m.Screens.push({
			ID = "A",
			Text = "{[img]gfx/ui/events/event_05.png[/img]{顶着这副新长成的畸形模样过了一阵子，%anatomist%已经接受了现在的自己。他把这些恐怖的伤疤和不断生长的脓疱看作是他走在正确道路上的证明。某种程度上，他是正确的。这些怪异的变化让他打起仗来比以前强得多。这可真不简单，毕竟你本来压根就没指望这帮蠢学究能成为哪怕勉强合格的战士。他之前的恐惧和担忧现在已经完全消失了，取而代之的是重新找回的目标和大干一场的心气。 | %anatomist%不再为满身的伤疤和可怕的长相闷闷不乐了。他似乎接受了现在的模样，也可能只是闻惯了自己浑身上下散发出的恶臭，已经察觉不到了。虽说你每次靠近他都差点被熏吐，但至少他不用再一睁眼就愁眉苦脸了。也许现在他能继续踏上探索科学奥秘的正道了，反正他大概就是这么说的。 | 接受自己是什么样的人很难。说来肤浅，接受自己的长相就更难了。尤其是你这副模样并非天生，全是自己一手造成的。如果是你自己的决定让你陷入了现在的困境，那么你只能为自己的选择而终生忧虑。这样的事你见多了，尤其是在那些丢了耳朵、鼻子、嘴唇，甚至更要紧的部位的佣兵身上。人往往得花上很久才能接受自己的新处境，%anatomist%也不例外。但他总算想开了。那些由他一手造成的可怖伤疤和变异都已消失，至少在他心里是这样。他已准备好继续探索科学，哪怕有朝一日会因此身陷险境。 | %anatomist%已经接受了他的新外貌。起初，喝下那些药水和合剂后身体出现的反应吓得他失魂落魄。你也怪不得他，他那时的确丑得吓人，现在依然如此。但是过了一段时间，你就会意识到生活还要继续下去，如果无法改变，那也无法改变。至少，做这些选择的真正目的是为了满足科学的探究精神。重新认识到这一点似乎让%anatomist%重新找到了自己的人生目标。他依旧丑陋恶心，让你不忍直视，但至少现在他更加快乐了。 | 曾经饱受疾病和毁容之苦的解剖学家%anatomist%现在看起来好多了。也就是说，他总算认清了自己拿这张脸没什么办法。说白了，现在看他一眼照样得有勇气和毅力。不过他想起来了，自己当初之所以追求那些把他变成会走会说话的怪物的合剂、怪药和酊剂，全是为了探索科学。解剖学家现在开心多了。你想，只要别让他靠近镜子，哪怕是最小的一面，他大概就能一直这么开心。 | %anatomist%每调制出一种药剂都要自己灌上一口，这习惯终于让他吃到了苦头。他最后一次饮用时出了大问题，整张脸变得像团肉面糊，浑身长满疙瘩，青一块紫一块，还起了脓疱，直往外流脓。这番变化自然让他大受打击。可他终于想通了。虽说他依然是个货真价实、能走能说的怪物，可他心里已经坦然接受了这一切。人嘛，内在才要紧。最好是这样，因为光是看他一眼你都很难鼓起勇气。 | 解剖学家%anatomist%称他身体的变化为“突变”，这肯定是个学究式的词，意思就是长得像坨屎。有一段时间，他的外表影响了他的日常生活。你怪不得他。这些毛病全是他自找的。自己作孽总比天降横祸更难受，毕竟你心里清楚，当初怎么做就能免遭这份罪。幸运的是，这位解剖学家已经克服了他的沮丧和对自己可怕外表的忧虑。他甚至可能比以往更愿意继续饮用他的药水和合剂。反正他也丑不到哪儿去了。人丑到一定地步，连女人都要回头多看一眼，就像见到一条又老又癞的狗，总忍不住好奇地摸一把。 | 喝下一些可疑药水后，解剖学家%anatomist%的身体开始发生变化，男人到了他这把年纪，身体起变化多半没好事。他毁了容，身上满是疮疤。有一阵子，解剖学家为此消沉得厉害，你都担心他连心里也受了无法挽回的伤。好在人的心气最难打垮。%anatomist%已经接受了自己的新模样。反正也没什么办法可想，如今他把这番遭遇视为必经的试炼，毕竟他也为当初引他来到这片土地的科学事业出了一份力。至于你，只消确保每天清早睁眼见到的头一个人不是他就行了。}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "很高兴你感觉好些了，解剖学家（%anatomist%）",
					function getResult( _event )
					{
						return 0;
					}

				}
			],
			function start( _event )
			{
				_event.m.Anatomist.improveMood(1.0, "接受了自己身上的变异");

				if (_event.m.Anatomist.getMoodState() >= this.Const.MoodState.Neutral)
				{
					this.List.push({
						id = 10,
						icon = this.Const.MoodStateIcon[_event.m.Anatomist.getMoodState()],
						text = _event.m.Anatomist.getName() + this.Const.MoodStateEvent[_event.m.Anatomist.getMoodState()]
					});
				}

				_event.m.Anatomist.getFlags().add("isOkWithMutations");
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

		foreach( bro in brothers )
		{
			if (bro.getBackground().getID() == "background.anatomist" && bro.getFlags().has("gotUpsetAtMutations") && !bro.getFlags().has("isOkWithMutations"))
			{
				anatomistCandidates.push(bro);
			}
		}

		if (anatomistCandidates.len() == 0)
		{
			return;
		}

		this.m.Anatomist = anatomistCandidates[this.Math.rand(0, anatomistCandidates.len() - 1)];
		this.m.Score = 10 * anatomistCandidates.len();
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
	}

	function onClear()
	{
		this.m.Anatomist = null;
	}

});
