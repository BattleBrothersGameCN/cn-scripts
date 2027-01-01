this.ancient_temple_enter_event <- this.inherit("scripts/events/event", {
	m = {
		Volunteer = null,
		Dude = null
	},
	function create()
	{
		this.m.ID = "event.location.ancient_temple_enter";
		this.m.Title = "当你接近时……";
		this.m.Cooldown = 999999.0 * this.World.getTime().SecondsPerDay;
		this.m.IsSpecial = true;
		this.m.Screens.push({
			ID = "A",
			Text = "[img]gfx/ui/events/event_111.png[/img]{神庙入口只露出一半，余下的早已沉入地下，仿佛在犹豫究竟该当棺材还是陵墓。露出的檐壁上有一幅石雕，刻着几张被掀翻的桌子和一群仓皇逃窜的有钱人，追赶他们的似乎是一具披甲执鞭的骷髅。有些雇佣兵似乎不太愿意进去，但你认为有其他人也有和他们一样的感觉，所以这个地方就没有被破坏。\n\n你点燃了火炬，拿出佣兵的勇气和强盗的决心往里走。备齐物资后，你俯下身，双腿跨过土坎，跳到神庙下方的台阶上。靴子落地的脆响在大理石厅堂间回荡，你朝前挥动火炬，仿佛想目送回声远去。回头看去，从土坎与神庙顶端间透进来的光线勾勒出你的同伴们的身影，就像是一群满意地完成工作的掘墓人。%volunteer% 摇了摇头说也要跟着你一起行动。其余成员则共同同意守卫外围。}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "我们要进去了。",
					function getResult( _event )
					{
						return "B";
					}

				},
				{
					Text = "别管那些遗迹了，咱们继续赶路。",
					function getResult( _event )
					{
						if (this.World.State.getLastLocation() != null)
						{
							this.World.State.getLastLocation().setVisited(false);
						}

						return 0;
					}

				}
			],
			function start( _event )
			{
				this.Characters.push(_event.m.Volunteer.getImagePath());
			}

		});
		this.m.Screens.push({
			ID = "B",
			Text = "[img]gfx/ui/events/event_111.png[/img]{大厅的墙上铺满了巨幅的战争题材镶嵌画，画幅之大足以描绘整场战役，单单一场战斗哪用得着这么大阵仗。其中一幅沿着大厅延伸，似乎望不到尽头。画中披甲的士兵正践踏着一大群貌似野蛮人的家伙，他们密密麻麻地挤作一团，已经分辨不出人形，看起来与虫群无异。你手中的火把在黑暗中忽明忽暗，橙色的火光使画里的战场活了过来。角落里还刻画了以正义之名施加的酷刑和暴行。步调一致的大军对上溃不成军的乌合之众，仿佛是秩序与混乱在交锋，尽管秩序肯定会胜出，但正是混乱本身推动着胜利的到来。\n\n%volunteer%吹了声口哨。你看到他手中的火把在远处闪烁着，犹如一团鬼火。你跑过去，发现他手中拿着一个装有奇怪液体的小瓶子。佣兵把火把挥向了墙上的一处凹陷。一根大理石柱子居中，柱底是一群骷髅。%SPEECH_ON%我在那个基座上发现了瓶子。那儿还有两个，但是它们在门后面。%SPEECH_OFF%你问佣兵为什么他没有告诉你那些骸骨。他耸了耸肩。%SPEECH_ON%他们没呼吸，那我就不在乎了。要不要试着把另外两瓶也弄到手？%SPEECH_OFF%}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "让我们开始吧。",
					function getResult( _event )
					{
						return "C";
					}

				}
			],
			function start( _event )
			{
				this.Characters.push(_event.m.Volunteer.getImagePath());
				this.World.Assets.getStash().makeEmptySlots(1);
				local item;
				item = this.new("scripts/items/tools/holy_water_item");
				this.World.Assets.getStash().add(item);
				this.List.push({
					id = 10,
					icon = "ui/items/" + item.getIcon(),
					text = "你获得了" + this.Const.Strings.getArticle(item.getName()) + item.getName()
				});
			}

		});
		this.m.Screens.push({
			ID = "C",
			Text = "[img]gfx/ui/events/event_111.png[/img]{你发现下一瓶药水放在一扇齐胸高的闸门后。瓶子本身被一个没有翅膀的石像鬼的爪子托住，它从天花板上悬垂而下。在大门前的石板上有几个字形，但这些文字非常古老，即使不是这样你也不确定能不能很好地读懂它们。突然，一个洪亮的声音在头顶上响起。%SPEECH_ON%田里有一群鸟，这时来了个猎人。猎人拉开弓，大喊起来，仿佛在痛苦中。几只鸟飞了起来。猎人杀了它们。更多的鸟飞了起来，猎人同样击杀它们，又一边收拾鸟尸一边哭起来。更多的鸟闻声飞起。猎人边哭边杀，搭箭都快来不及了，还得停下来抹眼泪。一只鸟转向他的朋友，并说他应该去安慰那个人。这只鸟的朋友回答了什么？%SPEECH_OFF%}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "别管他的眼泪，盯着他的手！",
					function getResult( _event )
					{
						return "D";
					}

				},
				{
					Text = "必须拯救一个处于崩溃边缘的人。",
					function getResult( _event )
					{
						return "D";
					}

				},
				{
					Text = "啁啾。 啁啾啁啾啁啾？",
					function getResult( _event )
					{
						return "D";
					}

				},
				{
					Text = "什么？",
					function getResult( _event )
					{
						return "D";
					}

				}
			],
			function start( _event )
			{
				this.Characters.push(_event.m.Volunteer.getImagePath());
			}

		});
		this.m.Screens.push({
			ID = "D",
			Text = "[img]gfx/ui/events/event_111.png[/img]{声音沉默了一会儿，然后又回来了。%SPEECH_ON%答对了！%SPEECH_OFF%古老的机关猛地一动，闸门向下滑去，石像鬼也降到伸手可及的地方。这个守护药瓶的石像神色自若，目不转睛地盯着前方。你抓住瓶子，紧紧地抱在怀里，仿佛巨大的石头结构会活过来把它拿回去一样。你挥舞着火炬大喊要求知道谁在说话。声音笑了，但仅此而已。%volunteer%看着你耸了耸肩。%SPEECH_ON%宝贝不是到手了吗？再试着拿一瓶也无妨吧？%SPEECH_OFF%}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "不妨看看。",
					function getResult( _event )
					{
						return "G";
					}

				},
				{
					Text = "看起来很危险。 让我们现在出去吧。",
					function getResult( _event )
					{
						return "F";
					}

				}
			],
			function start( _event )
			{
				this.Characters.push(_event.m.Volunteer.getImagePath());
				this.World.Assets.getStash().makeEmptySlots(1);
				local item;
				item = this.new("scripts/items/tools/holy_water_item");
				this.World.Assets.getStash().add(item);
				this.List.push({
					id = 10,
					icon = "ui/items/" + item.getIcon(),
					text = "你获得了" + this.Const.Strings.getArticle(item.getName()) + item.getName()
				});
			}

		});
		this.m.Screens.push({
			ID = "F",
			Text = "[img]gfx/ui/events/event_111.png[/img]{你摇了摇头。能拿到第一瓶药水纯属巧合，多半是另一个盗贼失手留下的。你很幸运。拿第二瓶时又冒出个声音，净问些狗屁不通的问题。够了。你命令%volunteer%离开神庙，自己也赶紧带着两瓶药水走人。你还算明智，知道见好就收。\n\n外面，你看到%companyname%的弟兄们正在对着一具还淌着鲜血的尸体又踢又戳。他们说，你在底下的时候，那个男人从神庙里跑了出来。一个佣兵递来一张纸条。上面画着瓶子，还画着瓶里的药水如何消灭僵尸，就像把滚烫的铁水浇在蚂蚁身上。%volunteer%笑道。%SPEECH_ON%好吧，我想这解释了这些是干什么的了。%SPEECH_OFF% 你点了点头，问死者身上是否还有其他东西。另一个雇佣兵耸了耸肩。%SPEECH_ON%他从你进去的地方走出来，说‘全副武装的汉子啊，钢铁为伴的勇士啊，我有个谜语给你猜’，然后我就杀了他。他似乎很危险。%SPEECH_OFF%}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "也许是回答一个谜语的最好方法。",
					function getResult( _event )
					{
						return 0;
					}

				}
			],
			function start( _event )
			{
				this.Characters.push(_event.m.Volunteer.getImagePath());
			}

		});
		this.m.Screens.push({
			ID = "G",
			Text = "[img]gfx/ui/events/event_111.png[/img]{最后一个瓶子在另一个门后面，从建筑角度看，这个门令人不安。这道闸门用的可不是普通石栏，而是扭曲的铁刺，表面满是炉渣留下的坑疤。门也远不及胸，只到你的小腿。瓶子却搁在更里头的高处，你得从墙下伸进手去，再朝上够才能拿到它。声音回来了。%SPEECH_ON%一切都从我而来，一切最终都将是我。当人类走过这片大地时，我会跟随他的脚步。%SPEECH_OFF%你默然站着，看着%volunteer%。他耸了耸肩。}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "有灰尘。",
					function getResult( _event )
					{
						return "H";
					}

				},
				{
					Text = "你去死吧！",
					function getResult( _event )
					{
						return "I";
					}

				},
				{
					Text = "%volunteer%，帮我把那扇门踹开！",
					function getResult( _event )
					{
						return "J";
					}

				}
			],
			function start( _event )
			{
				this.Characters.push(_event.m.Volunteer.getImagePath());
			}

		});
		this.m.Screens.push({
			ID = "H",
			Text = "[img]gfx/ui/events/event_111.png[/img]{你刚说完，大门便砰然上升。你默默地看着剩下的缝隙。%volunteer%蹲下来，把手伸到门顶下面，试图拿到瓶子。他用手指刮着它的玻璃，闸门的尖刺在卡槽里咯咯作响，活像一头百般不情愿让人刷牙的熊。男人终于用两根手指掐住了瓶子，并反手接住了它。他站起来，把瓶子递给你。%SPEECH_ON%很简单，对吧？%SPEECH_OFF%你点了点头，随后举着火炬转过身去，大声追问是谁在说话。没有回答。在黑暗中进行了简短的搜索，没有发现藏身之处，但找到了一些零碎的纸条和画有图案的笔记。这些页面似乎表明僵尸只要沾上一点瓶里的药水就会毙命。还有张黏糊糊的纸，上面粗粗地画了个女人。你并不在乎谁在这里，你把瓶子拿出来回到了%companyname%。他们一听到你的声音就拔出剑，但看到你的脸后就羞怯地把剑又插回了鞘中。%SPEECH_ON%对不起，队长，还以为您有点儿死了呢。还在走。就是个会走的死人。%SPEECH_OFF%}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "好吧，现在咱们有专治这毛病的药水了。",
					function getResult( _event )
					{
						return 0;
					}

				}
			],
			function start( _event )
			{
				this.Characters.push(_event.m.Volunteer.getImagePath());
				this.World.Assets.getStash().makeEmptySlots(1);
				local item;
				item = this.new("scripts/items/tools/holy_water_item");
				this.World.Assets.getStash().add(item);
				this.List.push({
					id = 10,
					icon = "ui/items/" + item.getIcon(),
					text = "你获得了" + this.Const.Strings.getArticle(item.getName()) + item.getName()
				});
			}

		});
		this.m.Screens.push({
			ID = "I",
			Text = "[img]gfx/ui/events/event_111.png[/img]{你话一出口，闸门就猛地向上一抬。你注视着剩下的缝隙。%volunteer%蹲下，从门缝下伸进手臂，向上去够小瓶。他的指尖擦过玻璃瓶，闸门的尖刺在卡槽里咯咯作响。突然又传来那个声音。%SPEECH_ON%叫、叫我去死？你才该去死呢，呃，伙计！%SPEECH_OFF%说完，卡扣一松，闸门落下，尖刺扎进了%volunteer%的手臂。他惨叫一声，你赶紧跪下去使劲把闸门拉起来。它比预想的还重，一松手就砰地落死了，令人胆寒。地上这儿是佣兵手臂上扯下来的一条皮肉，那儿是从血管里喷涌出来的鲜血。你包扎伤口，帮他向出口走去，同时挥舞着火炬驱赶任何潜在的伏击者。在离开时，你停下来看了看你们在第一瓶药水旁发现的骷髅。你用小瓶滴了一滴，抹在你的手指上，没有反应。接着你把手指放在骨头上，骨头便嘶嘶作响，冒起烟来。%volunteer%笑了。%SPEECH_ON%这就是为什么你是队长，先生。这种直觉可以带你走得更远！%SPEECH_OFF%你再也没有听到神秘声音，又怕说出来让人当成疯子，便没向%companyname%的弟兄们提起出谜人。\n\n%volunteer%的伤不至于要他的命。能拿到这几瓶古老的药水，付这点代价也算值了。}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "不过，真庆幸付出代价的是别人。",
					function getResult( _event )
					{
						return 0;
					}

				}
			],
			function start( _event )
			{
				this.Characters.push(_event.m.Volunteer.getImagePath());
				local injury = _event.m.Volunteer.addInjury([
					{
						ID = "injury.pierced_arm_muscles",
						Threshold = 0.25,
						Script = "injury/pierced_arm_muscles_injury"
					}
				]);
				this.List.push({
					id = 10,
					icon = injury.getIcon(),
					text = _event.m.Volunteer.getName() + " 遭受 " + injury.getNameOnly()
				});
				_event.m.Volunteer.worsenMood(1.0, "在探索一座古墓时受了伤");
				this.World.Assets.getStash().makeEmptySlots(1);
				local item;
				item = this.new("scripts/items/tools/holy_water_item");
				this.World.Assets.getStash().add(item);
				this.List.push({
					id = 10,
					icon = "ui/items/" + item.getIcon(),
					text = "你获得了" + this.Const.Strings.getArticle(item.getName()) + item.getName()
				});
			}

		});
		this.m.Screens.push({
			ID = "J",
			Text = "[img]gfx/ui/events/event_111.png[/img]{你受够了这些狗屎事。无论发出这声音的是个古人还是个小丑，你都要彻底弄清楚。你向后退了一步，用靴子猛踢大门。第一下就将门轨弄成了倒 V 形，第二下门便断成了两截。很快，那个尖细的声音又回来了。%SPEECH_ON%喂、喂！你不能这么干！%SPEECH_OFF%你清理了锈迹斑斑的碎片和锋利的尖刺，蹲下身去看药瓶。这时一个男人跳进了放药瓶的小屋，像只摔下悬崖的小鹿似的着了地，把药瓶撞了下来。你眼睁睁看着瓶子落地，伴着一声令人心疼的脆响摔得粉碎。你抓住了他的脚，硬把他从闸门的尖刺间拖了出来。%volunteer%用剑抵住他的喉咙，他颤抖着把双手举在身前。%SPEECH_ON%我、我、我没别的意思。真的什么也没想干。什么都没有。%SPEECH_OFF%你询问他是谁，问他是不是在第一个药瓶旁边杀了那些人。%SPEECH_ON%我叫%idiot%，那、那、那些家伙不是骷髅，他们是行尸走肉，然后他们闻到了瓶子里的东西就像喝醉了一样晕过去了。听我说，先生，我真没什么恶意！只是想开个小玩笑，没别的意思。饶、饶我一命，叫我干什么都行！呃，差不多什么都行。%SPEECH_OFF%他看起来很担心。你看着 %volunteer%，他耸了耸肩。}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "好吧，很好。 你可以加入我们。",
					function getResult( _event )
					{
						this.World.getTemporaryRoster().clear();
						return "K";
					}

				},
				{
					Text = "不，没门。",
					function getResult( _event )
					{
						this.World.getTemporaryRoster().clear();
						return "L";
					}

				}
			],
			function start( _event )
			{
				local roster = this.World.getTemporaryRoster();
				_event.m.Dude = roster.create("scripts/entity/tactical/player");
				_event.m.Dude.setStartValuesEx([
					"cripple_background"
				]);
				_event.m.Dude.getSprite("head").setBrush("bust_head_12");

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

				this.Characters.push(_event.m.Volunteer.getImagePath());
				this.Characters.push(_event.m.Dude.getImagePath());
			}

		});
		this.m.Screens.push({
			ID = "K",
			Text = "[img]gfx/ui/events/event_111.png[/img]{在黑暗中，这个人的眼睛闪闪发光，每一次的瞥视都像落下的余烬。%SPEECH_ON%你是认真的吗？我可以加入你们？太好了！%SPEECH_OFF%他慢慢地站了起来，仿佛生怕自己一起身太快，你反悔得更快。他伸出一只手，但你没有握。%SPEECH_ON%我叫%idiot%。我只有一半脑子，另一半都是木头和木浆。我可是个人柴啊。开玩笑的。人柴，柴火的柴。懂了吗？%SPEECH_OFF%你看着%volunteer%，后者将剑刺入这个人的胸膛。傻瓜低头看到刺穿心脏的剑，脸一下子僵住了。%SPEECH_ON%嘿，我想你杀了我。%SPEECH_OFF%%volunteer%点了点头。%SPEECH_ON%是啊。我杀了你。你还有几秒钟时间。有遗言吗？%SPEECH_OFF%这个谜语人思考了一会儿。%SPEECH_ON%好吧，我没有准备任何话，不过……既然……你……问了……%SPEECH_OFF%最后一个字刚出口，他便死在了剑上。佣兵清理了血迹，并搜寻了尸体，只在他的口袋里找到了发霉的老鼠骨头。当他放开尸体的时候，它发出空洞的撞击声。你蹲下来摸摸这个人的头骨，发现他说的并不是玩笑，它真的有一半是木头做的！你看着%volunteer%，后者耸耸肩。%SPEECH_ON%他要是拉出一坨金子来我也不会在意，我可不想忍受他的嘴巴。再说，看看他的眼睛！这傻瓜跟蝙蝠一样，什么也看不见。%SPEECH_OFF%出谜人的双眼灰白无神。谁知道他在这个寺庙里待了多长时间呢。}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "啊，好吧。 这两个瓶子是我们的了。",
					function getResult( _event )
					{
						return 0;
					}

				}
			],
			function start( _event )
			{
				this.Characters.push(_event.m.Volunteer.getImagePath());
			}

		});
		this.m.Screens.push({
			ID = "L",
			Text = "[img]gfx/ui/events/event_111.png[/img]{你没有时间理这个傻瓜。你任由他溜走，听着他的脚步声在黑暗中窸窣回荡，犹如蝙蝠在熟悉的洞穴里扑扇翅膀。不久之后，你听见他跑到了出口。他刚一露面，%companyname%的弟兄们就在一阵呼喝和一声短促的惨叫中把他砍翻了。等你回到地面，你发现雇佣兵正在踢打这个笨蛋的尸体并抢走任何值钱的东西，大多只是一堆拙劣的谜语。\n\n%volunteer%笑了笑，把看起来很神奇的瓶子放进了物品栏。你命令士兵准备再次出发。}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "总的来说，这趟还算成功。",
					function getResult( _event )
					{
						return 0;
					}

				}
			],
			function start( _event )
			{
				this.Characters.push(_event.m.Volunteer.getImagePath());
			}

		});
	}

	function onUpdateScore()
	{
	}

	function onPrepare()
	{
		local brothers = this.World.getPlayerRoster().getAll();
		local candidates = [];

		foreach( bro in brothers )
		{
			if (!bro.getSkills().hasSkillOfType(this.Const.SkillType.Injury))
			{
				candidates.push(bro);
			}
		}

		if (candidates.len() != 0)
		{
			this.m.Volunteer = candidates[this.Math.rand(0, candidates.len() - 1)];
		}
		else
		{
			this.m.Volunteer = brothers[this.Math.rand(0, brothers.len() - 1)];
		}
	}

	function onPrepareVariables( _vars )
	{
		_vars.push([
			"volunteer",
			this.m.Volunteer != null ? this.m.Volunteer.getNameOnly() : ""
		]);
		_vars.push([
			"idiot",
			this.m.Dude != null ? this.m.Dude.getNameOnly() : ""
		]);
	}

	function onDetermineStartScreen()
	{
		return "A";
	}

	function onClear()
	{
		this.m.Volunteer = null;
		this.m.Dude = null;
	}

});
