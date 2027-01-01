this.traveler_event <- this.inherit("scripts/events/event", {
	m = {},
	function create()
	{
		this.m.ID = "event.traveler";
		this.m.Title = "在路上……";
		this.m.Cooldown = 14.0 * this.World.getTime().SecondsPerDay;
		this.m.Screens.push({
			ID = "A",
			Text = "%terrainImage%{你看见一个旅行者踟蹰而来，没精打采地低声念念有词像个丢了翅膀的石像鬼。 他的手杖在前方戳戳点点，你甚至在很远就能听到路上石头被敲击的声音。 你命令你的人暂时停下等待，让这个陌生人靠近前来。\n\n等他终于靠近了，他抬头看来。 刚开始，你就只能看见他的鼻子，他的其余部分都藏在斗篷里。 他小心翼翼地嗅了嗅，像只在怪异的死胡同前停下的瞎鼹鼠。 你正准备问问他是否有什么麻烦的时候，他揭开了斗篷，展示了身形。 你面前是一个疲倦的家伙。 步履蹒跚。睡眠不足使他的眼角满是皱纹。 他微笑的时候脸上满是不正常的潮红。 他问他是否可以和你的队伍在一起待一段时间。 | 一个旅行者在路旁拦住了你的队伍。 他说他是在去 %randomtown% 的路上但是他需要休息。 接下来的问题显而易见：他想知道他是否可以和你的队伍一起过夜。 | 一个旅行者推着一车家当迎面而来。 等他离你不远，你举起你的手示意他不要再继续靠近。 他声明他只是个流浪者而且他只是想去 %randomtown%。 在展示了自己手无寸铁之后，他问自己能不能和你的战团一起过夜。 | 一个吹着口哨的人沿着道路缓步而来，身旁一条欢快的狗吐着舌头直喘气。 看到你的队伍，他把手杖戳进泥地里双手撑在上面。 聊了些天气之类的客套话，尤其是乌云压城山雨欲来之类的话。 他问他能不能跟你们这群佣兵一起躲一下雨。 一个奇怪的请求，对于挣血钱的人来说很少遇到这种请求。 | 一个人肩上的铁锹随着脚步上下颠动，另一只手还拎着一袋泥土。 你问他在干什么，他说他刚刚埋葬了他的兄弟并且正准备回 %randomtown%。这个袋子装着他的血亲长眠之地的泥土。 值得尊敬。这个人看起来疲惫不堪，确实如一个刚刚亲手埋葬了自己兄弟的人那样疲惫。 也许觉察到了你同情的目光，他问是否可以和你的战团在一起待一会儿。 | 你看见一个奇怪的人沿路蹒跚而行。 他穿着一个长斗篷而且一个肩膀上还勒着一个小背包。 他的眼睛盯着地面一直到看到你的脚才抬头。 看到你的战团，这个人很奇怪地毫不紧张。 事实上，他对你的出现非常乐于接受并且询问他是否可以和你们佣兵一起度过一个夜晚以便明天继续前往 %randomtown%。 | 一个拿草叉的人走过一片绝收的农田。他的脚蹭过死气沉沉的土地，扬起一蓬蓬灰烬，随风飘散。 当他走到路上来的时候，你拦住他问他来自何方。 原来他是个想回家的短工。这儿的地都旱干了，连活儿也没得干了。 舔舔干裂的嘴唇，这人想知道他能不能和你的战团一起过夜。 他肯定是需要休息一下，无论如何。 | 一个人携带一大桶工具与你的战团不期而遇。 路上一个人撞见一整团佣兵，怎么看都凶多吉少。陌生人看得明白，放下家什，举起双手。\n\n你告诉他别紧张并且问他去哪里。 他解释道他是一个来自 %randomtown% 的石匠，但是他在那里的工作已经做完了。 他只是要回农庄与家人团聚，从这里还得走上整整一天。 看上去又渴又累，这个人问是否可以和你的战团一起过夜休息以恢复体力继续前行。 | 一个身影出现在地平线，在热浪中模糊又闪烁。 那个身影看起来暂停了，毫无疑问也看到你了。 你没怎么担心，带着队员继续前进并且很快遇到了一个携带着几个装满零碎东西背包的男人。 他坐在地上并且即使你靠近了也没站起来。 他解释说他连续多日赶路，现在需要好好睡上一夜。 很自然地，他问可不可以跟你战团的人一起过夜。 | 你遇到一个虚弱疲惫的男人。 他解释说他在寻找他丢失的狗，但是他已经快要放弃了。 在掉头回家之前，他大声自言自语起来，说不知能不能在你的战团歇上一夜，养足精神再找一天。 | 你在路边发现一个被秃鹰追踪的人。 他并没有受伤，只是精疲力尽。 他用沙哑的嗓子询问是否可以和你战团的人一起度过夜晚。}",
			Image = "",
			List = [],
			Options = [
				{
					Text = "今晚到我们的篝火边坐坐吧。",
					function getResult( _event )
					{
						this.World.Assets.removeRandomFood(3);
						local n = this.Math.rand(1, 18);

						switch(n)
						{
						case 1:
							return "B1";

						case 2:
							return "C1";

						case 3:
							return "D1";

						case 4:
							return "E1";

						case 5:
							return "F1";

						case 6:
							return "G1";

						case 7:
							return "H1";

						case 8:
							return "I1";

						case 9:
							return "J1";

						case 10:
							return "K1";

						case 11:
							return "L1";

						case 12:
							return "M1";

						case 13:
							return "N1";

						case 14:
							return "O1";

						case 15:
							return "P1";

						case 16:
							return "Q1";

						case 17:
							return "R1";

						case 18:
							return "S1";
						}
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
			ID = "B1",
			Text = "[img]gfx/ui/events/event_26.png[/img] 你们围坐在火堆旁，东拉西扯地聊了许久。即便旅行者离开多时，他说的几句话依然在你脑海里挥之不去。%SPEECH_ON%男人从出生那天起就被请上战争的筵席。 正是自己的母亲陪着自己打了人生第一场战斗，而人生的最后一场战斗中也会哭喊自己母亲的名字。 要是我们能像发现他人的邪恶一样发现自身的邪恶就好了，那样的话当有人召唤战争时大家都会充耳不闻。 可悲的是，人们一反躬自省就浑身不自在。更可悲的是，一听见战争的召唤，大家的耳朵就比任何时候都灵。%SPEECH_OFF%",
			Image = "",
			List = [],
			Options = [
				{
					Text = "那声召唤，我得回应，旅人。",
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
			ID = "C1",
			Text = "[img]gfx/ui/events/event_26.png[/img]你们围坐在火堆旁，东拉西扯地聊了许久。即便旅行者离开多时，他说的几句话依然在你脑海里挥之不去。%SPEECH_ON%几个月前，我差点儿就爬到一座山的山顶了。我这辈子还没上过那么高的地方！ 我跟一个探险队一块儿去的。 有个比我聪明的家伙觉得值得跑这一趟，好拿他那大望远镜观测天象。我呢，往下一看，才知道这片大地被人折腾成了什么样。城镇和道路东一块西一块，像粗糙的补丁上长出的小痣。货车像蚂蚁一样来回穿梭，贩卖着从人、牲畜和土地上搜刮来的东西。林子里到处是空地，从前那儿可都是树。%SPEECH_OFF%",
			Image = "",
			List = [],
			Options = [
				{
					Text = "人类确实在大地上留下了印记。",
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
			ID = "D1",
			Text = "[img]gfx/ui/events/event_26.png[/img]你们围坐在火堆旁，东拉西扯地聊了许久。即便旅行者离开多时，他说的几句话依然在你脑海里挥之不去。%SPEECH_ON%感谢你们提供的鱼，先生们，但是我不得不拒绝。请听我解释。 前些天我想给一位亲戚挖个坑。他死了嘛，通常需要在地上挖个坑的人都这样。是位远房表亲，住得倒近，就在我家隔壁。他得了种怪病，谁也说不上来是什么病。不过就他一个人得了，我想大伙儿应该没事。他死的时候浑身发绿。 你们知道那是个什么疾病吗？%SPEECH_OFF%",
			Image = "",
			List = [],
			Options = [
				{
					Text = "我不知道。",
					function getResult( _event )
					{
						return "D2";
					}

				}
			],
			function start( _event )
			{
			}

		});
		this.m.Screens.push({
			ID = "D2",
			Text = "[img]gfx/ui/events/event_26.png[/img]%SPEECH_ON%不知道？我靠。唉算了我继续说，我得给他挖个墓穴，我敢肯定他不打算自己亲自挖。 我越挖越深直到我发现了一块大石头。 镐重重地敲打在石头上，镐柄断成两截，镐头也碎成了粉。我说，去他娘的，都挖这么深了，哪能就这么算了？石头，给我滚开！ 但是我发现这块石头里面有骨头。 不是在上面，是在里面。 看起来很奇怪，但肯定是骨头不会错的。 只要死的不是自己，死亡这东西还真是一眼就认得出。\n\n不管怎么说，那个骷髅似乎在盯着我看，审视着我，对我说“你这货在这儿干什么？” 于是我赶紧爬出洞穴狂奔回家，我远方表亲的尸体就这么扛在肩膀上就好像是我在盗尸一样。 我不胜困扰。没法安眠。 我总觉得身下躺着好几百号人，有的年头久得都跟石头长到一块儿去了。 死人啊。一直往下挖。 什么都没有只有死人，我是说往下挖一直都是死人没别的！ 我当时都不知该怎么办了。你要是没看出来，我到现在还犯嘀咕呢。%SPEECH_OFF%",
			Image = "",
			List = [],
			Options = [
				{
					Text = "是的，有一点。",
					function getResult( _event )
					{
						return "D3";
					}

				}
			],
			function start( _event )
			{
			}

		});
		this.m.Screens.push({
			ID = "D3",
			Text = "[img]gfx/ui/events/event_26.png[/img]%SPEECH_ON%后来我决定不埋葬我的远方表亲了。 我把他的遗体烧了，剩下那堆还在冒烟的东西就扔进了池塘。 我对自己喃喃自语，“表哥，你不会变成石头的”。\n\n但是后来我发现骨头被冲到岸边，有条大肚子鱼卡在他的肋骨中间。估摸着是贪吃，把自个儿关进笼子了。我把鱼拿在手里，这么说来，手里也算捧着我表哥吧。那鱼软塌塌的，跟所有离了水的鱼一样，眼珠子往外鼓。 但这时有一只狗跑过从我手里一口抢走了鱼。 它一口就吞了，我猜是知道自个儿干了坏事。这就是我表哥一部分身子的去向。怕地下那些饿石头吃了他，才没让他入土，结果进了那位鱼老爷的肚子。鱼老爷呢，偏又把自己献给了一条正气凛然的狗。 所以现在你知道我为啥不吃鱼了吧。%SPEECH_OFF%",
			Image = "",
			List = [],
			Options = [
				{
					Text = "嗯。非常有趣的故事。",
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
			ID = "E1",
			Text = "[img]gfx/ui/events/event_26.png[/img] 你们围坐在火堆旁，东拉西扯地聊了许久。即便旅行者离开多时，他说的几句话依然在你脑海里挥之不去。%SPEECH_ON%我参加了东部战役。 我赶着辎重车，运过数不清的铠甲、武器、马匹、粮食，要什么有什么。见鬼，算算那都十年前的事了吧。 那大概是最后一次人类全部精诚团结万众一心，我估计那些绿皮怪物也是一样。 难怪两军一交锋就拼了个两败俱伤。如今这乱世里，只剩下流言、迷信，还有陌生人之间的闲谈。%SPEECH_OFF%",
			Image = "",
			List = [],
			Options = [
				{
					Text = "愿你能一路顺风，旅行者。",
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
			ID = "F1",
			Text = "[img]gfx/ui/events/event_26.png[/img]你们坐在火堆旁，东拉西扯地谈了很多，但确实有这样一些话，即便旅行者走后依然在你的脑海里挥之不去。%SPEECH_ON%十年前，我参加了万名之战，兽人与人类的决战，后来成了那个时代的代名词。我当时是骑兵的一员，被部署在战场的南翼，那里除了泥潭就是沼泽，根本不适合骑兵作战，但我们的指挥官才不管那些，坚持让我们推进。兽人的长枪直接刺穿了他的马，连他一起扎了个透心凉。把骑兵带到那种烂泥地里……真是糟糕透了。我听说北翼的情况稍好一些，不过这已无关紧要——谁也没能赢下那场该死的战斗。%SPEECH_OFF%",
			Image = "",
			List = [],
			Options = [
				{
					Text = "愿你能一路顺风，旅行者。",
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
			ID = "G1",
			Text = "[img]gfx/ui/events/event_26.png[/img] 你们围坐在火堆旁，东拉西扯地聊了许久。即便旅行者离开多时，他说的几句话依然在你脑海里挥之不去。%SPEECH_ON%你看过绿皮一刀砍掉一匹马的脑袋吗？ 相当震撼。不过我也看过一匹马踢掉兽人的牙齿并且发疯似的把这家伙踩进泥里。 也许我们忘记了，我觉得是这样，马其实比咱们还好战。它们当然胆小、好奇，可也凶暴得很。听说只要放任不管，它们就常常自相残杀，连对方的马驹、马驹的马驹都不放过。偏偏女人既爱男人又爱马，真他娘的怪。%SPEECH_OFF%",
			Image = "",
			List = [],
			Options = [
				{
					Text = "愿你能一路顺风，旅行者。",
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
			ID = "H1",
			Text = "[img]gfx/ui/events/event_26.png[/img]你们坐在火堆旁，东拉西扯地谈了很多，但确实有这样一些话，即便旅行者走后依然在你的脑海里挥之不去。%SPEECH_ON%啊，万名之战啊。嗯，我参加了。先锋队。中央前线。不，我可不想再提起它了。%SPEECH_OFF%",
			Image = "",
			List = [],
			Options = [
				{
					Text = "愿你能一路顺风，旅行者。",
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
			ID = "I1",
			Text = "[img]gfx/ui/events/event_26.png[/img]你们坐在火堆旁，东拉西扯地谈了很多，但确实有这样一些话，即便旅行者走后依然在你的脑海里挥之不去。%SPEECH_ON%万名之战？谁没参加过呢？我敢说半个世界都曾经向那里进军。我和步兵并肩战斗。或者确切地说，我是一位领主的步行护卫。直到兽人放出他们的狂战士之前，我都很好地保护了他。打那以后，大伙儿都只顾着保命了，可这活儿实在不好干。我以前总会吹牛，说自己是怎么英勇作战杀出重围的。现在我不想吹了。其实我的领主被一链子抽碎了脸，坐骑翻倒，正好把我压在底下。那匹可怜的马吓得心脏都停了，当场就死了。%SPEECH_OFF%",
			Image = "",
			List = [],
			Options = [
				{
					Text = "接下来发生了什么？",
					function getResult( _event )
					{
						return "I2";
					}

				}
			],
			function start( _event )
			{
			}

		});
		this.m.Screens.push({
			ID = "I2",
			Text = "[img]gfx/ui/events/event_26.png[/img] 旅行者停了下来，眼睛盯着篝火。 他用手杖探了探边缘。%SPEECH_ON%那场仗的事，我就记到这儿。等我醒来，积水已经快淹到鼻子了。 我昏迷中差点被淹死。 我从马尸底下挣扎着钻了出来，爬到了诸神才知道的什么地方。 兽人和人类到处都是，死透的，快要死的，快被淹死的。 惨叫呻吟。不知道是谁发出来的。 我还记得那些泥浆。 我还记得我深陷其中。 一个力大如牛的姑娘把我救了出来。 她把我扔进一辆货车而我最后看见的是战场。啊对不起。 我必须停止这个话题。谢谢你让我和你们一起过夜。%SPEECH_OFF%",
			Image = "",
			List = [],
			Options = [
				{
					Text = "愿你能一路顺风，旅行者。",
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
			ID = "J1",
			Text = "[img]gfx/ui/events/event_26.png[/img]你们坐在火堆旁，东拉西扯地聊了许久，但确实有这样一些话，即便旅行者走后依然在你的脑海里挥之不去。%SPEECH_ON%我带领一支战团参加了万名之战。这可是正义的事业。人类对兽人！哇，多么壮观。我的人有一半都死在了战场上，但是他们的牺牲拯救了整个大陆！我很怀念那段日子。谁又不是呢？%SPEECH_OFF%",
			Image = "",
			List = [],
			Options = [
				{
					Text = "一个高尚的故事，陌生人。",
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
			ID = "K1",
			Text = "[img]gfx/ui/events/event_26.png[/img] 你们围坐在火堆旁，东拉西扯地聊了许久。即便旅行者离开多时，他说的几句话依然在你脑海里挥之不去。%SPEECH_ON%在 %randomtown%，他们审过一个当爹的。两兄弟弄翻了他的车，他就把人家兄弟俩给杀了。看样子他尝到了甜头，后来又杀了好几个。 总共算起来，他至少杀了七个人。 自然，他们绞死了这个人。 但是后来有一天我遇到了那人的儿子而他告诉我那天的绞刑只是一个文书错误。 他说他爹为人正派，一点私心都没有，死在他爹手上的人全是活该。 更令人奇怪的是，这年轻人现在是个镇长！ 可我记得清清楚楚，那男人就这么活生生宰了七个人！就这么宰了！我上回进镇时，他们却把那吊长了脖子的家伙的遗骨迁进了正经公墓。见鬼，我还看见墓碑上摆着花呢。 我也不知道这种事情到底该信谁的。%SPEECH_OFF%",
			Image = "",
			List = [],
			Options = [
				{
					Text = "人总爱看自己好的一面。",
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
			ID = "L1",
			Text = "[img]gfx/ui/events/event_26.png[/img] 你们围坐在火堆旁，东拉西扯地聊了许久。即便旅行者离开多时，他说的几句话依然在你脑海里挥之不去。%SPEECH_ON%你们不是这一块儿唯一的雇佣兵战团。 我相信你们也知道，我也没有威胁的意思，但我只想告诉你一件事。\n\n两周前，有两三支和你们差不多的战团在十字路口碰了头。显然路不够宽，容不下这么多人，于是他们就打起来了。 就算有人活下来，活的人也不够把死尸运走。 我喜欢你的手下们。 他们都是好人。 可你们出门在外千万得小心。你们要杀的可不止掠夺者、强盗，还有诸神才知道的什么鬼东西。佣兵，杀人这行也有同行抢生意啊。%SPEECH_OFF%",
			Image = "",
			List = [],
			Options = [
				{
					Text = "我们会小心的。",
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
			ID = "M1",
			Text = "[img]gfx/ui/events/event_26.png[/img] 你们围坐在火堆旁，东拉西扯地聊了许久。即便旅行者离开多时，他说的几句话依然在你脑海里挥之不去。%SPEECH_ON%有一天一个小男孩偷了我的午饭，但是他得手之后不但不跑还就在我面前开始吃我的午饭。 我说，“把午饭还给我你这个臭流氓”，但是他说不。 我伸手去抢，别看他那腿细得像鸡爪，躲起来可比猫还快。我说，不对，我问他为什么非得当着我的面吃。你想想，这不是折磨人吗？ 他说“因为我饿”。 我就说了，“那我也饿啊，赶紧还给我”。 很自然地，他还是说不行。 那我自然就趁他转身时给了他一石头。他脚下一慢，我就拿回了午饭。 \n\n 但是那边来了一个镇长的步兵护卫说叫我别动手。 我就问他为什么不能，他说“因为那是镇长的儿子”。 他也没惩罚我，只是警告我不要再犯。 我就跟他说，我这样说的，“告诉那个孩子以后别再盗窃了”。 他们说早就说过了，只不过我看上去比那个孩子更容易听话，就是这么个事儿。 狗娘养的小镇！我拿自己的卵蛋发誓，那地方山没几座，山炮倒多得很。%SPEECH_OFF%",
			Image = "",
			List = [],
			Options = [
				{
					Text = "复仇，是最甜的香料。",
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
			ID = "N1",
			Text = "[img]gfx/ui/events/event_26.png[/img] 你们围坐在火堆旁，东拉西扯地聊了许久。即便旅行者离开多时，他说的几句话依然在你脑海里挥之不去。%SPEECH_ON%万名之战的战场上，人死得很怪。兽人杀人跟人类不一样，快得很。从活着到死去，几乎就一眨眼的工夫。战事平息后，我仔细看了看它们的杰作。残肢遍地，整条腿、整条胳膊，还有从意想不到的地方被劈开的躯干。全是一击毙命。一挥手，脑袋飞了！身子瘫下去，僵住了。 大部分的尸体都是那个样子，就好像他们吓坏了只好尴尬地坐在原地不动一样。 大部分尸体早就不成人形了。 一个人死掉后就应该像是在睡眠的样子，你知道吗？%SPEECH_OFF%",
			Image = "",
			List = [],
			Options = [
				{
					Text = "嗯。",
					function getResult( _event )
					{
						return "N2";
					}

				}
			],
			function start( _event )
			{
			}

		});
		this.m.Screens.push({
			ID = "N2",
			Text = "[img]gfx/ui/events/event_26.png[/img]他继续道。%SPEECH_ON%有几个人倒还蒙了恩，死得慢些，有工夫做个准备，找个舒服的姿势，平静下来，蜷成一团，来这世上时是什么模样，走时也差不多。 但是我要说一个人，拦腰被斩断了，但却没死。 是我亲自找到他的。我叫他闭上眼，心想也许他睡着了，死神就醒了。可他没睡。 他只是不停地呼吸，说话。 说他小时候养的小鸡，说他爸爸杀鸡的时候他有多难过。 又说到一个姑娘，一个妻子，一个母亲。其实他说起了两位母亲。%SPEECH_OFF%这个男人停了下来，盯着篝火。 他抬头看着你。%SPEECH_ON%我从来没想过半截人可以坚持这么久。%SPEECH_OFF%",
			Image = "",
			List = [],
			Options = [
				{
					Text = "愿你的旅途顺利，陌生人。",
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
			ID = "O1",
			Text = "[img]gfx/ui/events/event_26.png[/img] 你们围坐在火堆旁，东拉西扯地聊了许久。即便旅行者离开多时，他说的几句话依然在你脑海里挥之不去。%SPEECH_ON%几个月前我看见一个人被雷劈了。他的名字叫 %randomname%。 他那张嘴就是个锯木厂，满口全是木头牙。咱们以前总打趣说他拿白蚁当牙使！ 不管怎么说，我发现他的脑袋在燃烧，咧开的嘴里面还在喷火，他的皮肉焦黑发紫，一条条卷了下来。 他身边的土地都被烤焦了，浓烟滚滚火花四溅。 不过他还活着。 我赶紧跑去找人帮忙，身后忽然又是一声可怕的巨响。 这狗日的雷电又劈了他一次！ 诸神这下可把他劈了个透！%SPEECH_OFF%",
			Image = "",
			List = [],
			Options = [
				{
					Text = "好吧，愿他安息。",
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
			ID = "P1",
			Text = "[img]gfx/ui/events/event_26.png[/img] 你坐在火旁。 旅行者谈到一些无聊的消息。%SPEECH_ON%他们在 %randomtown% 绞死了个女人。我没看见她掉下去那一下，倒是看见她在绞架上晃悠了。听说她趁一个男人熟睡时把他的脑袋砸扁了。真是个婊子。%SPEECH_OFF%",
			Image = "",
			List = [],
			Options = [
				{
					Text = "有趣。",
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
			ID = "Q1",
			Text = "[img]gfx/ui/events/event_26.png[/img] 你坐在火旁。 旅行者谈到了犯罪及其惩罚。%SPEECH_ON%在 %randomtown%，他们绞死了一个杀了商人的男孩。据说男孩扔了块石头把商人从货车上砸了下来，跑过去想抢东西。可商人没晕，拔出了匕首，男孩也拔出了自己的。我猜到头来还站着的是那男孩，当然了，现在他也只能吊在那里晃啊晃了。 关于行刑有人说这孩子在绞架上又踢又蹬坚持了很久，甚至死透了还在抽搐着又蹬又踹。 也许他冰冷的双脚只是想寻找一点温暖。%SPEECH_OFF%",
			Image = "",
			List = [],
			Options = [
				{
					Text = "有趣。",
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
			ID = "R1",
			Text = "[img]gfx/ui/events/event_26.png[/img] 你坐在火旁。 你们东拉西扯了半天，旅行者却有些坐立不安，你问他有什么心事。%SPEECH_ON%我听说有些墓地里的坟都空了。他们在 %randomtown% 绞死了个盗墓的，可还是接二连三地发现空坟。 说实在的，我可不是迷信的人，但照我听来的说法，死者正从地下爬出来呢。%SPEECH_OFF%",
			Image = "",
			List = [],
			Options = [
				{
					Text = "这只是道听途说。 你没什么好怕的。",
					function getResult( _event )
					{
						return "R2";
					}

				},
				{
					Text = "你听说的是真的。",
					function getResult( _event )
					{
						return "R3";
					}

				}
			],
			function start( _event )
			{
			}

		});
		this.m.Screens.push({
			ID = "R2",
			Text = "[img]gfx/ui/events/event_26.png[/img] %SPEECH_ON%呼。嗯，我想你说得对。 死者出来遛弯了是吧？ 哈哈！我会把这种故事留给小朋友。%SPEECH_OFF%",
			Image = "",
			List = [],
			Options = [
				{
					Text = "的确。",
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
			ID = "R3",
			Text = "[img]gfx/ui/events/event_26.png[/img] %SPEECH_ON%愿旧神怜悯我吧。要是我那该死的丈母娘也从坟里爬了出来，她可半点都不会怜悯我。%SPEECH_OFF%",
			Image = "",
			List = [],
			Options = [
				{
					Text = "想想都可怕。",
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
			ID = "S1",
			Text = "[img]gfx/ui/events/event_26.png[/img] 你坐在火旁。 那个长相有些对不住人的家伙一边盯着火堆一边说。%SPEECH_ON%我听说有钱人有一种东西能让他们看到自己长什么样子。 镜子！对，就是这个东西。 真希望我也有一个。 我已经有…呃…我从来就没看过自己长啥样子。 也许只有在对着池塘的时候能看到一点模糊的影子吧，我觉得。%SPEECH_OFF%",
			Image = "",
			List = [],
			Options = [
				{
					Text = "有些东西最好还是不要被看到。",
					function getResult( _event )
					{
						return "S2";
					}

				},
				{
					Text = "我这里恰好有一面镜子。",
					function getResult( _event )
					{
						return "S3";
					}

				}
			],
			function start( _event )
			{
			}

		});
		this.m.Screens.push({
			ID = "S2",
			Text = "[img]gfx/ui/events/event_26.png[/img] 这人皱起了眉头。%SPEECH_ON%哦，可真谢谢你啊，佣兵，这下我心里舒服多了。你个狗娘养的。%SPEECH_OFF%",
			Image = "",
			List = [],
			Options = [
				{
					Text = "不用客气。",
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
			ID = "S3",
			Text = "[img]gfx/ui/events/event_26.png[/img] 这个男人盯着镜子就像在目睹自己的死亡。 他搓着下巴转动着脑袋，拼命地试图寻找到一个不让人失望的角度。%SPEECH_ON%我老妈要不是天底下最大的骗子，我就天打雷劈！瞧这张丑脸！%SPEECH_OFF%他递还镜子并且因为那丑脸而忍不住地笑起来。%SPEECH_ON%好吧， 我想我再也不用疑惑为什么女人都离我远远的了。%SPEECH_OFF%",
			Image = "",
			List = [],
			Options = [
				{
					Text = "不用客气。",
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
		local currentTile = this.World.State.getPlayer().getTile();

		if (!currentTile.HasRoad)
		{
			return;
		}

		if (this.Const.DLC.Wildmen && currentTile.SquareCoords.Y > this.World.getMapSize().Y * 0.7)
		{
			return;
		}

		if (this.Const.DLC.Desert && currentTile.SquareCoords.Y < this.World.getMapSize().Y * 0.2)
		{
			return;
		}

		this.m.Score = 15;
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
