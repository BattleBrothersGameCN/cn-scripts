this.oathtakers_skull_event <- this.inherit("scripts/events/event", {
	m = {
		Oathtaker = null
	},
	function create()
	{
		this.m.ID = "event.oathtakers_skull";
		this.m.Title = "在途中……";
		this.m.Cooldown = 14.0 * this.World.getTime().SecondsPerDay;
		this.m.Screens.push({
			ID = "A",
			Text = "{[img]gfx/ui/events/event_183.png[/img]{你发现%oathtaker%伸出手掌，托着小安瑟姆的颅骨，双眼紧盯着那对眼窝。他不时点头，喃喃自语地祈祷。感觉到你的存在后，执誓者转过身来。%SPEECH_ON%我本来很担心，不过就算置身混沌的汪洋，我们身边也有小安瑟姆。他是我的勇气之源，哪怕要我游进世间最辽阔的大海，我也坚信他能带我平安渡过。我应该把小安瑟姆的教诲讲给其他人听听。%SPEECH_OFF%他绝对应该这样做。 | 执誓者们正在篝火旁享用美食。%oathtaker%将小安瑟姆的颅骨放在一个树桩上。他偶尔转身，手里拿着一勺肉筋，似乎在考虑要不要喂点东西给那张只剩骨头的嘴。每逢这种时候，你总有些不自在。可也不知为什么，只要这颗小小的颅骨在场，执誓者们心情就会变好，所以这些既像小姑娘过家家又阴森瘆人的怪癖，你也就随他们去了。 | %oathtaker%正翻阅着一本毛毡封皮、夹着镀金书签的书。在他身边，小安瑟姆的颅骨搁在一根行将燃尽的蜡烛旁。你问他在读什么。他抬起头来。%SPEECH_ON%我在研读小安瑟姆亲笔记下的誓言。还记得那位少年的至理名言吧，墨水是最牢靠的记性。要想恪守誓言，明智的做法就是别只靠自己的脑子，还得时常重读原文，让记忆的泉水常流常新。这也是小安瑟姆的教诲之一。你要是照他的嘱咐常读经文，自然就知道了。%SPEECH_OFF%有点刻薄，但他并没有错。 | 你看到%oathtaker%正在清洗小安瑟姆的颅骨。为了测试这个人对初代执誓者的信仰，你问了一个你已经知道答案的问题：安瑟姆是怎么死的？执誓者挺直身子，瞪着你，显然真的觉得受到了冒犯。%SPEECH_ON%队长，他怎么死的，何时、为何而死，乃至死于谁手，都不重要。兴许根本就没人杀他。重要的是，他当时正在践行最终之路的誓言，而我们也与他同在，直到最后。我们不仅是执誓者，还是最后的执誓者。%SPEECH_OFF%他转过身来，轻轻拍掉一只虫子，然后开始清理颅骨，仿佛虫子爬过就亵渎了圣骨。%SPEECH_ON%队长，咱们经历的这一切何等伟大，可我有时觉得你就是来凑热闹的。%SPEECH_OFF%至少在把你的钱袋子填得更鼓这件事上，这的确是段伟大的经历。好在能看出你玩世不恭这一面的，似乎只有那颗据说颇有灵性的颅骨。执誓者往骨头上啐了口唾沫，正卖力地擦亮它，小安瑟姆空洞的眼窝直盯着你。 | %oathtaker%跪在小安瑟姆的颅骨前。%SPEECH_ON%小安瑟姆，请在誓言中赐予我力量，我无法独自完成，单凭队长的帮助也是不够的。%SPEECH_OFF%你差点脱口告诉他，他可不是孤身一人，他还有%companyname%，你这个队长也不是吃干饭的。转念一想，这会儿恐怕不适合讲这些实在话。男人突然跳了起来点了点头。%SPEECH_ON%小安瑟姆，谢谢你的指引。%SPEECH_OFF%你希望自己也能够从这颗颅骨中得到指导，但是你从颅骨上得到的只有一个空洞的凝视。 | 战团经历了起起伏伏，但小安瑟姆仍被视为其最重要的信仰支柱。你承认，有时你会带着一点轻蔑地看着这颗颅骨。明明带领战团的是你，带得还相当不错，可战团立下的不少功劳都归了这颗颅骨。弟兄们遇事求助，也常常越过队长，直接去找颅骨。%oathtaker%就是这样的例子，他最近一直过得不顺，但他没有和你谈话，相反他抱起了小安瑟姆，寻求一些关于誓言的建议。你有时真想抄起初代执誓者的脑袋，像扔石头一样拿去湖上打水漂。 | 对最虔诚的执誓者而言，小安瑟姆的颅骨是一切的准绳。知识、指引，乃至更多的东西，都源自这件默不作声的白骨容器。%oathtaker%这几天诸事不顺，心情很是低落，因此获准保管颅骨。尽管只是短暂地保管了一会儿，他也重拾了对誓言的信仰。 | 你把小安瑟姆的颅骨放在一根棍子上开始转动，骨头随着转动咯咯作响，那空洞的咔嗒声实在好玩得要命。%oathtaker%从灌木丛中走过来，询问了一些事情，你立即抓住颅骨并放下。执誓者看着你、棍子、颅骨，然后又看着你。他清了清嗓子，解释了他最近几天经历了一些困难。为了给他点指引，也为了偷个懒，你把小安瑟姆的颅骨递给他，叫他从初代执誓者身上汲取活力，重拾信仰，重振勇气。那人恭敬地点点头。%SPEECH_ON%小安瑟姆虽是初代执誓者，可我还是觉得，队长，你的智慧远超你的年纪。我一开始就该去找安瑟姆的！%SPEECH_OFF% | 你把小安瑟姆的颅骨放在树墩上，并往眼窝里扔小鹅卵石。一块石子从眼眶中穿过，你挥舞着拳头庆祝。就在此时，%oathtaker%走了过来。他看着你，看着握紧的拳头和小安瑟姆。执誓者点了点头。%SPEECH_ON%即使像你这样的怀疑者都能从小安瑟姆那里获得勇气，初代执誓者的能力一定超出了我的想象。我就不打扰你了，这样你就可以从小安瑟姆那里获得更多指引。%SPEECH_OFF%你向他点了点头表示感谢，等他走后又玩了起来。但不幸的是，石子却一个接一个地弹在安瑟姆的脑袋上而咔嗒作响。看来你已经没了刚才的手感。 | 你手中握着一根粗大的树枝，将石头扔到空中然后猛力击飞到远处。每一声撞击都低沉悦耳，而石头飞舞的景象更加令人满意。当你俯身捡起另一块石头时，你发现小安瑟姆的颅骨就在那里，向你瞪视着。你自然而然地将它举起，在手中称量着。它是如此轻盈。你将它扔到空中，然后用树枝猛击，碎骨旋转着飞向四面八方，细细的骨粉弥漫在你周围，仿佛你施展了一场魔术。忽然，你觉得腰侧一动，眼前的世界陡然消失。你睁眼一看，%oathtaker%正用脚趾戳你。你眨眨眼睛，发现自己刚才在篝火旁睡着了。执誓者把一颗颅骨放在你身边，点了点头。%SPEECH_ON%队长，我向小安瑟姆求教，已经得到了指引。见你睡梦中满头是汗，我想或许你也需要和初代执誓者独处片刻。%SPEECH_OFF%他转身走了，留下你独自面对颅骨。它看着你，仿佛什么都知道。知道得未免太多了。你把颅骨转过去，让它看向别处，自己接着睡。 | %oathtaker%这几天过得很不顺利。你把小安瑟姆的颅骨带给他，告诉他要坐在那里冥想，反思誓言。这个男人点头，几分钟后他就带着颅骨来到你面前。%SPEECH_ON%你是对的，队长。我偏离了正道，但通过初代执誓者的指引，我又找回了它。%SPEECH_OFF% | 小安瑟姆的颅骨看起来有点破烂了。草屑、泥巴，还有几只虫子，全都黏在骨头上。%oathtaker%过来问一些无聊的库存问题。你打断他，把颅骨递给他，告诉他去清洗。他点点头，盯着颅骨看，就像看着一磅纯金一样。他在十分钟内完成了工作，等他回来时，已经神清气爽。据他自己说，和小安瑟姆独处的时间使他恢复了活力，并让他想起了他最初加入执誓者的原因。这很好，但最重要的是，他忘记和你谈论库存，这太好了。}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "你开心就好。",
					function getResult( _event )
					{
						return 0;
					}

				}
			],
			function start( _event )
			{
				_event.m.Oathtaker.improveMood(1.35, "小安瑟姆使他重拾了对誓言的信仰");

				if (_event.m.Oathtaker.getMoodState() >= this.Const.MoodState.Neutral)
				{
					this.List.push({
						id = 10,
						icon = this.Const.MoodStateIcon[_event.m.Oathtaker.getMoodState()],
						text = _event.m.Oathtaker.getName() + this.Const.MoodStateEvent[_event.m.Oathtaker.getMoodState()]
					});
				}

				this.Characters.push(_event.m.Oathtaker.getImagePath());
			}

		});
	}

	function onUpdateScore()
	{
		if (!this.Const.DLC.Paladins)
		{
			return;
		}

		if (this.World.Assets.getOrigin().getID() != "scenario.paladins")
		{
			return;
		}

		local brothers = this.World.getPlayerRoster().getAll();
		local candidates = [];
		local haveSkull = false;

		foreach( bro in brothers )
		{
			if (bro.getBackground().getID() == "background.paladin" && bro.getMoodState() < this.Const.MoodState.Neutral)
			{
				candidates.push(bro);
			}

			local item = bro.getItems().getItemAtSlot(this.Const.ItemSlot.Accessory);

			if (item != null && (item.getID() == "accessory.oathtaker_skull_01" || item.getID() == "accessory.oathtaker_skull_02"))
			{
				haveSkull = true;
			}
		}

		if (!haveSkull)
		{
			local stash = this.World.Assets.getStash().getItems();

			foreach( item in stash )
			{
				if (item != null && (item.getID() == "accessory.oathtaker_skull_01" || item.getID() == "accessory.oathtaker_skull_02"))
				{
					haveSkull = true;
					break;
				}
			}
		}

		if (!haveSkull)
		{
			return;
		}

		if (candidates.len() == 0)
		{
			return;
		}

		this.m.Oathtaker = candidates[this.Math.rand(0, candidates.len() - 1)];
		this.m.Score = 5 * candidates.len();
	}

	function onPrepare()
	{
	}

	function onPrepareVariables( _vars )
	{
		_vars.push([
			"oathtaker",
			this.m.Oathtaker.getName()
		]);
	}

	function onClear()
	{
		this.m.Oathtaker = null;
	}

});
