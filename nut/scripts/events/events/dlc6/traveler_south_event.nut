this.traveler_south_event <- this.inherit("scripts/events/event", {
	m = {},
	function create()
	{
		this.m.ID = "event.traveler_south";
		this.m.Title = "在路上……";
		this.m.Cooldown = 14.0 * this.World.getTime().SecondsPerDay;
		this.m.Screens.push({
			ID = "A",
			Text = "[img]gfx/ui/events/event_171.png[/img]{你遇到一位在沙漠中漫游的男子，身旁跟着家中几位年轻人。 他欢迎你坐在篝火边并问你是否想听听沙漠和南方的故事。}",
			Image = "",
			List = [],
			Options = [
				{
					Text = "很高兴和你们一起烤火。",
					function getResult( _event )
					{
						return "B";
					}

				},
				{
					Text = "不，你离远点。",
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
			Text = "[img]gfx/ui/events/event_26.png[/img]{男人接着开始说起了古代帝国－至少他所了解的部分。%SPEECH_ON%很难说那究竟是什么，你知道吗？ 很难说之前到底发生了什么。 我曾有幸一窥%randomcitystate%的藏书，里面的发现着实让我吃了一惊。 你知道我们最古老的文献是什么吗？古代文献。 你知道这些古代文献都写了些什么吗？更多的古代文献。 我们不清楚我们的时间线到底可以追溯到多久远以前。 我们只活在此时此地。兴许未来某天，我们自己也会成为后人眼里的谜。至于那些对我们来说还是谜的事物呢？%SPEECH_OFF%他的手指像剪刀一样在空中剪了一下。%SPEECH_ON%早就烟消云散了。%SPEECH_OFF% | 他用一个拨火棍挑动着营火。%SPEECH_ON%他们说伊夫利特产自人们的残酷。 当我们对他人作恶时有一股力量，一股看不见的力量，被我们压迫着。 当我们大举攻伐杀戮时，这股力量会沿着整条接缝弯曲。可当我们对某一个人犯下令人发指的恶行时，它便会断裂，留下一个窟窿。窟窿里就会钻出一种纠正错误的力量，我们称之为伊夫利特。它要弥补这一切，真真切切地用那些胆敢撕开裂口之人的尸体，去修补这些看不见的力量。%SPEECH_OFF%他把拨火棍放在一边。他苦笑着。%SPEECH_ON%他们是这么说的。%SPEECH_OFF% | 尽管是个老人，但他还是像年轻人那样四肢灵活地交叉着双腿。 他无疑在许多篝火边坐过。他的语气像面前的营火一样温暖。%SPEECH_ON%我在这片沙漠经历过了许多个夏天。 但是我的儿子们，不幸先我而去的儿子们，他们会问，我们怎么在不同的季节分辨时间？ 用什么来标记经历的每一年？%SPEECH_OFF%他举起一根布满皱纹的手指，指向上方。 他向你眨了眨眼。%SPEECH_ON%星象。它们划过天际的规律只要人们愿意关注就可以察觉。 我还想过，那些星星也许是另一个世界里的生灵，那个世界匪夷所思，兴许就是我们的死后归宿。当然，这只是道听途说，咱们旅人私下聊聊罢了，是吧？%SPEECH_OFF% | 男人端起一只看不出做工和材质的杯子，抿了口饮料。 他闻着饮料并再次品了一口之后把它放下并伸展身体。%SPEECH_ON%你知道的，我倒有点盼着走到镀金之路的尽头。 它对我很好，这么些年，但我看得出来我在这可怕世界的灾难之间行走，我越早离开越好。 我怕待得太久，这世界迟早会发现我拿着凭据蒙混过关了。明明账上写着我该受苦，我却白白过了这么多年好日子。%SPEECH_OFF%你问他为什么这么想。他耸耸肩。%SPEECH_ON%直觉。你也有的，逐币者，我毫不怀疑。 不然，同你一样的人都一步步踏入恐怖和灾祸，最后送了命，你又是怎么走到今天的？ 这个世界上的某个地方有个记录者，一个了不得的账房先生，或许是镀金者，或许是什么别的，但生活并不意味着无尽的好事。 在某个时间点，总有一天，会摊上一场大祸。%SPEECH_OFF% | 你一坐下，老人就向后仰靠着好像你们是老朋友一样开始说。%SPEECH_ON%看到你在这很有趣，逐币者，你这身行头，简直像个盗匪。 你我都只是活在这简单世道里的寻常人。 但我想你也同样注意到一个更伟大的过去。 有一种感觉，那就是在我们之前有一个很长很长的历史。%SPEECH_OFF%你点头。很显然。那人点头回应。%SPEECH_ON%这很好。这展示了你的探索天性，即使只是了解到许多人和物在我们之前走过这些沙地。 许多…许多人甚至没有考虑到这一点。 他们只活在当下。 在某种程度上，我嫉妒他们。 以自己的身份存在，而且只以自己的身份存在，整个世界就在你脚下，那该是什么滋味啊。%SPEECH_OFF%他后躺并盯着天空。%SPEECH_ON%我想大多数人都不相信他们会死。%SPEECH_OFF% | 你坐下来，老人向后靠着，手里拿着一本半是卷轴、半是装订书册的书。 他读起来，时不时抬头。 你拿不准他说的是书里的内容，还是他天生就能一心二用。%SPEECH_ON%你知道古代帝国是怎么陷落的吗？ 他们说是因为大地的一次大爆炸。%SPEECH_OFF%他用他的手模仿沙地中爆炸的样子。%SPEECH_ON%一次火山喷发。不过那看起来太过简单了，不是吗？ 一座火山灭掉了整个帝国？%SPEECH_OFF%你回应道你最好的佣兵也可能被后脚踝的一个小割伤致残。 不再能好好走路，转向，甚至只是支撑，整个人也就从脚底下开始垮了。 那个老人盯着你看。%SPEECH_ON%嗯，很有道理。 或许这座火山摧毁了这个帝国对自己的最后一点控制。 在那之后...谁知道发生了什么呢。 混沌，也许吧。那可爱的小东西。%SPEECH_OFF% | 你坐下了然后那个人几乎马上就开始说话了。%SPEECH_ON%我听说一个异端教派在活动。有关什么“达库尔”。 好吧，我要说的是：听起来，他们倒是一群当真的人。%SPEECH_OFF%你问他是否知道谣言以外的东西。他耸耸肩。%SPEECH_ON%只知道那是一种死亡崇拜，它不是起源于这里。 至少你不会听到南方人承认这个达库尔玩意是从这儿开始的。 不，不，一定是那些北方无赖想出了一个像这个死亡之神这样可怕的想法。%SPEECH_OFF%他促狭地一笑。你猜这事跟他本人没什么利害关系，他只是想试探你的反应。 | %SPEECH_ON%是的是的，坐下吧。%SPEECH_OFF%你坐下来，然后那人就说起来了。%SPEECH_ON%沙漠的其中一个怪异现象是它会同时保存和抹去所有东西。 你能理解我在说什么吗？ 如果你死了，沙子会把你整个淹没，但是你，你的尸体，永远不会真的消失。 它会被淹没。 如果我们开始向沙漠底下挖我们肯定会找到尸体，宝藏，有的人甚至说整座城市。%SPEECH_OFF%你对此难以置信，但是他竖起了根手指。%SPEECH_ON%啧啧啧，不要这么不假思索地否定，逐币者。 这是个饥饿的世界而且，愿我的道路金光闪耀，我们如今所知的这些城市完全可能很快就会消失。%SPEECH_OFF%}",
			Image = "",
			List = [],
			Options = [
				{
					Text = "愿你的道路永远被镀上金光。",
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
	}

	function onUpdateScore()
	{
		if (!this.Const.DLC.Desert)
		{
			return;
		}

		local currentTile = this.World.State.getPlayer().getTile();

		if (!currentTile.HasRoad)
		{
			return;
		}

		if (currentTile.SquareCoords.Y >= this.World.getMapSize().Y * 0.2)
		{
			return;
		}

		local towns = this.World.EntityManager.getSettlements();

		foreach( t in towns )
		{
			if (t.getTile().getDistanceTo(currentTile) <= 6)
			{
				return;
			}
		}

		this.m.Score = 10;
	}

	function onPrepare()
	{
	}

	function onPrepareVariables( _vars )
	{
	}

	function onClear()
	{
	}

});
