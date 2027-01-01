this.ancient_statue_event <- this.inherit("scripts/events/event", {
	m = {},
	function create()
	{
		this.m.ID = "event.location.ancient_statue";
		this.m.Title = "当你接近时……";
		this.m.Cooldown = 999999.0 * this.World.getTime().SecondsPerDay;
		this.m.IsSpecial = true;
		this.m.Screens.push({
			ID = "A",
			Text = "[img]gfx/ui/events/event_116.png[/img]{一座城堡大小的金人静静地坐在他的石头王座上，威仪赫赫，哪怕是个死物，也让人觉得他理当君临这片土地。也许这世界会变得更好，这尊沉默的金人如此威风，做起君王来准比你常遇见的那帮臭虫强。雕像的大部分坐落在一个由方石盘旋铺就的巨大圆盘上。如果它们是棺材的话，只消两块就能装下整个%companyname%。%randombrother%抬起头盔。%SPEECH_ON%如果这不是我见过的最大的东西，我就不知道是什么了。%SPEECH_OFF%%randombrother2%冷笑并伸手去抓住雇佣兵的裤裆。%SPEECH_ON%我还以为女人们说那个小虫子是有史以来最大的东西呢！%SPEECH_OFF%当众人大笑时，你走前一步仰望着这座金质亮闪闪的雕像。你不太喜欢跪拜，但这里你有这种冲动。雕像正以坚定的权威注视着这个世界，双手分别放在两侧，一只手按在插入地面的剑上，另一只手摊开，仿佛在衡量着公正。你对着金色的光辉点点头。雕像上连一道窃贼留下的刮痕都没有，看来它那肃穆的威仪至今仍能以某种超凡的力量震慑世人。但这是没有道理的。任何聪明人都会从雕像的小腿上偷走一部分黄金。一些雇佣兵问能不能尝试着收集一些金子给自己。}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "这并没有什么害处。",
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
			Text = "[img]gfx/ui/events/event_116.png[/img]{这座雕像太巨大了，或许仅凭迷信就让那些小贼畏缩了。你没有理由放弃这么好的东西，眼前这座几乎取之不尽的金山无非是造了个“漂亮”的形状。去他妈的历史和艺术吧。你让士兵们去拿。他们拿起手头的工具迅速开始工作，但%randombrother%刚碰到雕像，便浑身一软，瘫倒在雕像旁。另一名雇佣兵去帮他，碰触到那巨大的脚趾，也倒在了同伴身上。就在战团众人开始惊慌失措时，这两名雇佣兵重新站起来，开始尖叫着谈论惊人的景象——不属于这世间的奇观，未来的景象！\n\n受到这种激励，战团高高兴兴地撞向雕像，他们撞在巨大脚趾上，像哑剧演员突然撞到真正的墙一样倒下。这是你见过的最荒谬的事情了，但每个人都会重新站起来，讲述出极好听的故事。你耸耸肩，走到雕像前，站在它的大脚趾和大脚趾甲前。士兵们敦促你往前走。你叹了口气，伸出手去触摸脚趾甲。什么也没有发生。你把拳头塞进趾甲与金肉之间的缝隙里。两只手恨恨地按在脚趾上，就像欠你钱似的。什么也没有。那好吧。看来该动手捞金子了。你拔出剑……}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "到了淘金的时候啦。",
					function getResult( _event )
					{
						return "C";
					}

				}
			],
			function start( _event )
			{
			}

		});
		this.m.Screens.push({
			ID = "C",
			Text = "[img]gfx/ui/events/event_116.png[/img]{你挥剑砍去，剑锋才碰到黄金，天地间的光辉就迎面闪过，仿佛你一剑砍在太阳上，砍得它鲜血直流。剑在黑暗中继续向前，就像夜空中的一颗星，它在现实中开辟了一个全新的世界，就像你割开了魔术师的布片，露出了一个庄严的房间，靠角落的柱子旁有着华美的丝绸窗帘。剑继续向前，直到猛然撞上一杆长矛。你低头看到一个身穿镀金盔甲、双眼赤红的男人咬牙架矛格挡。他踩着地砖向右一滑，任你的剑势落向地面，随即将长矛绕背一转，挺矛刺来。你张开手臂，欺近杀手身前，用腋窝夹住矛杆，顺势向前一刺，剑锋从肩甲下方直入心脏。这个男子的红色眼睛变成了纯白色，他失去了意识，从剑上滑落下来。\n\n他落地的一瞬间，你迅速环顾四周。远处靠墙摆着一张大床，四角的大理石雕成了或男或女的人像，一个个俯首面向一轮旭日般的图案。床上有一位胡子蓄得密密麻麻，双眼黯淡疲惫的老人，他看着你，眼神很熟悉。他微微一笑，笑意却很快就消失了。他喊了一声，但你听不懂他说的话。一个影子从房间的另一侧滑过来，你转身看到一个带着火热目光的巨大骑士，手持一把双手剑冲了过来。}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "格挡！",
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
			ID = "D",
			Text = "[img]gfx/ui/events/event_116.png[/img]{你后退一步，横剑屈膝，准备迎接冲击。杀手的巨剑猛击你的剑，世界轰然崩塌，你依旧僵在格挡的姿势，感觉时空如狂风般从身侧掠过，无尽的苦难、尖叫、生与死也一同飞逝。在极远的距离，有一点光亮急速靠近，直到你回到体内，剑撞击雕像，反弹力度之大，使其脱手飞出，最终刺在地面上。男人们相互看着，你走过去取回了自己的剑。%SPEECH_ON%我想您把它弄坏了，长官。%SPEECH_OFF%%randombrother%一边说，一边在雕像的小脚趾上摸来摸去。你告诉他和其他人收拾行装，是时候离开这个地方了。看着雕像，你发现它如今通体都是锈迹斑斑的青铜。你想问其中一名雇佣兵它之前是否是金色的，但你已经知道答案。你转而注视着雕像的头。那张脸。那张熟悉至极的脸。}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "咱们别再琢磨这事了。",
					function getResult( _event )
					{
						return 0;
					}

				}
			],
			function start( _event )
			{
				local brothers = this.World.getPlayerRoster().getAll();

				foreach( bro in brothers )
				{
					bro.improveMood(1.5, "被一座宏伟的古代雕像深深震撼");

					if (bro.getMoodState() >= this.Const.MoodState.Neutral)
					{
						this.List.push({
							id = 10,
							icon = this.Const.MoodStateIcon[bro.getMoodState()],
							text = bro.getName() + this.Const.MoodStateEvent[bro.getMoodState()]
						});
					}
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
	}

	function onDetermineStartScreen()
	{
		return "A";
	}

	function onClear()
	{
	}

});
