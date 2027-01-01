this.helped_caravan_event <- this.inherit("scripts/events/event", {
	m = {
		LastCombatID = 0
	},
	function create()
	{
		this.m.ID = "event.helped_caravan";
		this.m.Title = "战斗之后……";
		this.m.IsSpecial = true;
		this.m.Screens.push({
			ID = "A",
			Text = "[img]gfx/ui/events/event_60.png[/img]{商队的头领来到你跟前，感谢你救了他。 当然，他提供的远远超过语言文字：赠送了一些物品，其中一些是能派上用场的。 | %SPEECH_ON%谢谢你，旅行者，谢谢你！%SPEECH_OFF%商队的商人头领紧握双手，上下摇动着，好像要感谢你和旧神一样。 他还用货品感谢你，给 %companyname% 提供各种各样直接从载重货车上拿下来的奖励。 | 世道如此，陌路相逢还能以善相待，实属难得。可就连最狡猾的商人也明白，既然有人救了他们，免去灭顶之灾，最好还是报答一下救命恩人。商队拿了些货物酬谢你，顺便也减轻了负重。 | 如果你没有来，这支商队肯定会遭殃。 为了答谢你临时提供的“服务”，商队给了你一份像样的报酬。 | %SPEECH_ON%噢，神灵在上！不管你信不信有神，也不管那是哪路神仙，从今往后我可就信他了！%SPEECH_OFF%商人显然处于震惊状态。 像任何一个不安的小贩一样，他会立刻去做他知道该怎么做的事情。%SPEECH_ON%瞧，我们有货可提供，这些怎么样？ 一点心意，请收下，分文不取。%SPEECH_OFF% | 尽管战斗已经结束，被拯救的商人们的歇斯底里还是和刚刚过去的大屠杀一样响亮。%SPEECH_ON%佣兵，佣兵！我们的救主！%SPEECH_OFF%转眼间，商人们就捧着货物一拥而上，感谢你的救命之恩。}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "很高兴能帮上忙。",
					function getResult( _event )
					{
						return 0;
					}

				}
			],
			function start( _event )
			{
				local n = 1;

				if (this.World.Statistics.getFlags().getAsInt("LastCombatKills") > this.Math.rand(11, 14))
				{
					n = ++n;
				}

				for( local i = 0; i < n; i = ++i )
				{
					local item = this.new("scripts/items/" + this.World.Statistics.getFlags().get("LastCombatSavedCaravanProduce"));
					this.World.Assets.getStash().add(item);
					this.List.push({
						id = 10,
						icon = "ui/items/" + item.getIcon(),
						text = "你获得了" + item.getName()
					});
				}
			}

		});
	}

	function isValid()
	{
		if (this.World.Statistics.getFlags().get("LastCombatSavedCaravan") && this.World.Statistics.getFlags().get("LastCombatWasOngoingBattle") && this.World.Statistics.getFlags().get("LastCombatID") > this.m.LastCombatID && this.World.Statistics.getFlags().getAsInt("LastCombatKills") >= this.Math.rand(4, 6))
		{
			this.m.LastCombatID = this.World.Statistics.getFlags().getAsInt("LastCombatID");
			return true;
		}

		return false;
	}

	function onUpdateScore()
	{
		return;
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

	function onSerialize( _out )
	{
		this.event.onSerialize(_out);
		_out.writeU32(this.m.LastCombatID);
	}

	function onDeserialize( _in )
	{
		this.event.onDeserialize(_in);

		if (_in.getMetaData().getVersion() >= 54)
		{
			this.m.LastCombatID = _in.readU32();
		}
	}

});
