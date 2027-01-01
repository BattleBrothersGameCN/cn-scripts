this.oathtakers_skull_cracked_event <- this.inherit("scripts/events/event", {
	m = {
		Oathtaker = null
	},
	function create()
	{
		this.m.ID = "event.oathtakers_skull_cracked";
		this.m.Title = "在途中……";
		this.m.Cooldown = 9999.0 * this.World.getTime().SecondsPerDay;
		this.m.Screens.push({
			ID = "A",
			Text = "{[img]gfx/ui/events/event_183.png[/img]{%oathtaker%双手颤抖，捧着小安瑟姆的颅骨冲进帐篷。%SPEECH_ON%裂了！%SPEECH_OFF%你从座位上跳起来，凑近端详小安瑟姆的圣骨。颅骨后面有一条细缝向下延伸。起初看着不太严重，可你把小指伸进去一撬，骨头就裂开了。你俩倒吸一口凉气，把颅骨放回桌上。毫无疑问，只需再付出一点点力气就可以把颅骨掰成两半。%SPEECH_ON%我们该怎么办？怎样修复它？%SPEECH_OFF%你仔细地思考这个问题。上次发生这样的事时，小安瑟姆的下颌骨断裂脱落，执誓者也随之分裂。一派仍是执誓者，另一派则成了那群野蛮的亵渎者，渡誓者。你不会让这种事情再次发生。}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "修理它。",
					function getResult( _event )
					{
						return this.Math.rand(1, 100) <= 50 ? "B" : "C";
					}

				}
			],
			function start( _event )
			{
				this.Characters.push(_event.m.Oathtaker.getImagePath());
			}

		});
		this.m.Screens.push({
			ID = "B",
			Text = "{[img]gfx/ui/events/event_183.png[/img]{你取出一根细绳，缠上常春藤，涂满树脂。接着你轻轻撬开小安瑟姆颅骨上的裂缝，用手指沿着缝隙又抹了一层树脂。%oathtaker%紧张地盯着。觉得差不多了，你便沿着裂缝塞进细绳，把骨片重新合拢，让它们紧紧咬住绳子和黏糊糊的常春藤。你退后一步，看着你的作品。%oathtaker%吞了口口水。%SPEECH_ON%我……我觉得没人会注意到的。%SPEECH_OFF%你倒有些担心，与其让他们看见某个鬼鬼祟祟的修骨匠企图蒙混过关的手艺，还不如让他们看见那道没人动过的裂缝。无论如何，事情办完了，小安瑟姆的荣誉也保住了。%oathtaker%擦了擦额头上的汗水。%SPEECH_ON%我相信这是一次考验，队长，小安瑟姆已经带领我们度过了难关。他的力量在我体内流动，无法用言语来描述我此时的荣誉之感。%SPEECH_OFF%什么？小安瑟姆生前大概就不懂黏稠的树脂和常春藤，如今成了一颗不会说话的颅骨，想必懂得更少了。不过……就由着%oathtaker%这么想吧，虽说这番解释把你的功劳都抹去了。}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "我当初真该去做个入殓师。",
					function getResult( _event )
					{
						return 0;
					}

				}
			],
			function start( _event )
			{
				local resolveBoost = this.Math.rand(2, 4);
				_event.m.Oathtaker.getBaseProperties().Bravery += resolveBoost;
				this.List.push({
					id = 16,
					icon = "ui/icons/bravery.png",
					text = _event.m.Oathtaker.getName() + " 获得了 [color=" + this.Const.UI.Color.PositiveEventValue + "]+" + resolveBoost + "[/color] 决心"
				});

				if (!_event.m.Oathtaker.getSkills().hasSkill("trait.determined"))
				{
					local trait = this.new("scripts/skills/traits/determined_trait");
					_event.m.Oathtaker.getSkills().add(trait);
					this.List.push({
						id = 10,
						icon = trait.getIcon(),
						text = _event.m.Oathtaker.getName() + "现在变得坚定了。"
					});
				}

				_event.m.Oathtaker.improveMood(1.0, "对小安瑟姆的信仰愈发坚定");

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
		this.m.Screens.push({
			ID = "C",
			Text = "{[img]gfx/ui/events/event_183.png[/img]{你示意%oathtaker%噤声，叫他把帐帘拉上。你接过颅骨放在桌上，立刻动手修补。不巧，你手上才稍一用力，裂缝就变宽了，甚至还有几块碎骨崩飞出去，散落得不知去向。你像被烫着似的松开了手，安瑟姆的恩典磕在桌上，发出空洞的响声。%oathtaker%望着你。%SPEECH_ON%这下怎么办？咱们该怎么办？要不挑块最好的拿上，跑出去另立门户？%SPEECH_OFF%你嗤之以鼻，问这蠢货到底当你是执誓者还是渡誓者。他咽了口唾沫，答道是前者。这还差不多。既然如此，就只有一个办法了，宣称颅骨开裂是小安瑟姆的旨意，昭示着%companyname%还配不上真正的执誓者之名。他同意了。你果真把颅骨和上面新添的几道裂纹展示给了其他弟兄。\n\n起初，他们见了裂缝都很害怕，可很快便认同了你的说法。小安瑟姆的感召力日渐衰微，原因不在初代执誓者本人，而在于你们这些最后的执誓者都没能恪守誓言！你们所有人都必须更加努力，走好真正的执誓者之路！弟兄们振臂欢呼，小安瑟姆颅骨上的裂缝让他们重拾了信念。}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "好一招补救。",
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
					if (bro.getBackground().getID() == "background.paladin")
					{
						bro.worsenMood(0.25, "深信自己恪守誓言还不够尽心");

						if (this.Math.rand(1, 100) <= 33)
						{
							bro.getBaseProperties().Bravery += 1;
							this.List.push({
								id = 16,
								icon = "ui/icons/bravery.png",
								text = _event.m.Oathtaker.getName() + " 获得了 [color=" + this.Const.UI.Color.PositiveEventValue + "]+1[/color] 决心"
							});
						}

						if (this.Math.rand(1, 100) <= 20 && !bro.getSkills().hasSkill("trait.deathwish"))
						{
							local trait = this.new("scripts/skills/traits/deathwish_trait");
							bro.getSkills().add(trait);
							this.List.push({
								id = 10,
								icon = trait.getIcon(),
								text = bro.getName() + "获得了视死如归。"
							});
						}
					}

					bro.improveMood(0.75, "下定决心加倍努力践行誓言");

					if (bro.getMoodState() >= this.Const.MoodState.Neutral)
					{
						this.List.push({
							id = 10,
							icon = this.Const.MoodStateIcon[bro.getMoodState()],
							text = bro.getName() + this.Const.MoodStateEvent[bro.getMoodState()]
						});
					}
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

		if (this.World.getTime().Days < 40)
		{
			return;
		}

		local brothers = this.World.getPlayerRoster().getAll();
		local candidates = [];
		local haveSkull = false;

		foreach( bro in brothers )
		{
			if (bro.getBackground().getID() == "background.paladin")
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
