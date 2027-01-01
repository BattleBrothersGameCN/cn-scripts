this.gladiators_intro_event <- this.inherit("scripts/events/event", {
	m = {},
	function create()
	{
		this.m.ID = "event.gladiators_scenario_intro";
		this.m.IsSpecial = true;
		this.m.Screens.push({
			ID = "A",
			Text = "[img]gfx/ui/events/event_147.png[/img]{杀死一个人本是小事一桩，可生手总觉得人命硬得很。街上行凶的人被当场抓住时，双臂紧绷，双手仍死死扼着受害者的喉咙，叫嚷着怎么还不死。一位母亲失了理智，拿火钩一遍遍打她丈夫，炉火熄了好久，他却还在喘气。百无聊赖的维齐尔想不通，手下的行刑人怎么连个罪犯都对付不了。他们割下那疯子最要紧的部件时，他还在嘲笑他们。\n\n但是对于角斗士来说，一个人不仅仅是一个人，他还是一个武器的使用者。 剑，斧，矛，三叉戟等等。 一旦突破了这些看得见摸得着的防御，他就只剩下一身再熟悉不过的血肉。了结他的性命不是一番苦斗，而是种娱乐。娱乐！拿身上每一寸皮肉作赌注的较量，以及人群的狂欢。 这些都是你喜爱的事物。 让哲学家们继续谈论事物生死存亡的本质吧。 当你把剑猛插进一些蠢货的脖子中时，不仅有鲜血喷涌到了你的锋刃之上，亦有人群喷涌出对你的成就的欢呼赞美之声！ 这是世界上最美妙的声音！ 追随而来的女人们，个个欲火焚身，她们甚至不等你清理干净内脏就要开干？荣耀啊。\n\n但是事情也渐渐变得枯燥。 已经发生多少场战斗？ 你数不清了。有过多少挑战？ 你甚至连一次都说不出。 一次都没有！%g1%，%g2%，和 %g3% 都同意，是你太优秀了。 要说实话的话他们也同样很棒。 不过你们四个都同意：你们应该离开竞技场在整个世界塑造冠军之魂。\n\n角斗士们有一些奢侈的癖好，特别是香薰浴和刻有他们名字的珠宝首饰，所以当你为他们在舒适的城邦之外的奢华生活方式提供资金时，请准备好为他们支付一笔可观的费用。 事实也会如此。 你的三个实力过硬却称不上旷世无双的战友将展现他们的武力，而你也将面临一项新的挑战：学习如何管理战士（水平都比不上你）和他们的需求。}",
			Image = "",
			Banner = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "应该很容易。",
					function getResult( _event )
					{
						return 0;
					}

				}
			],
			function start( _event )
			{
				this.Banner = "ui/banners/" + this.World.Assets.getBanner() + "s.png";
			}

		});
	}

	function onUpdateScore()
	{
		return;
	}

	function onPrepare()
	{
		this.m.Title = "角斗士";
	}

	function onPrepareVariables( _vars )
	{
		local brothers = this.World.getPlayerRoster().getAll();
		_vars.push([
			"g1",
			brothers[0].getName()
		]);
		_vars.push([
			"g2",
			brothers[1].getName()
		]);
		_vars.push([
			"g3",
			brothers[2].getName()
		]);
	}

	function onClear()
	{
	}

});
