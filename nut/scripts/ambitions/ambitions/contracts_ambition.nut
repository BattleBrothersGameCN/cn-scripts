this.contracts_ambition <- this.inherit("scripts/ambitions/ambition", {
	m = {
		ContractsToComplete = 0
	},
	function create()
	{
		this.ambition.create();
		this.m.ID = "ambition.contracts";
		this.m.Duration = 21.0 * this.World.getTime().SecondsPerDay;
		this.m.ButtonText = "我们要把自己打造成一支可靠的佣兵团。\n让我们一次次接受考验，毋庸置疑地证明这一点！";
		this.m.UIText = "完成更多合同";
		this.m.TooltipText = "再完成8份任意类型的合同，证明你们绝对值得信赖。";
		this.m.SuccessText = "[img]gfx/ui/events/event_62.png[/img]出发的时候，全世界都看到了你的本来面目：武装起来的野心。人人都有梦想，其中差不多有一半人身上还带着家伙。如果你回过头好好审视过去的自己，你不特别，不杰出，甚至不是多么危险。可你熬过来了。你吃过闭门羹，讨价还价谈飞了好买卖，还挨过唾沫。好家伙，多少唾沫啊。这世道冷得要命，你偏要靠自己活出点热乎劲儿来。你做到了。\n\n刚完成的合同和即将到手的合同，一份接一份，几乎分不清了。%companyname%已经习惯了打胜仗，你有充分的理由为自己的指挥感到自豪。";
		this.m.SuccessButtonText = "我们正为自己打响名号。";
	}

	function getUIText()
	{
		local d = 8 - (this.m.ContractsToComplete - this.World.Contracts.getContractsFinished());
		return this.m.UIText + " (" + this.Math.min(8, d) + "/8)";
	}

	function onUpdateScore()
	{
		if (!this.Const.DLC.Desert)
		{
			return;
		}

		if (this.World.Ambitions.getDone() < 1)
		{
			return;
		}

		if (this.World.Contracts.getContractsFinished() >= 15)
		{
			this.m.IsDone = true;
			return;
		}

		this.m.ContractsToComplete = this.World.Contracts.getContractsFinished() + 8;
		this.m.Score = 1 + this.Math.rand(0, 5);
	}

	function onCheckSuccess()
	{
		if (this.World.Contracts.getContractsFinished() >= this.m.ContractsToComplete)
		{
			return true;
		}

		return false;
	}

	function onSerialize( _out )
	{
		this.ambition.onSerialize(_out);
		_out.writeU16(this.m.ContractsToComplete);
	}

	function onDeserialize( _in )
	{
		this.ambition.onDeserialize(_in);
		this.m.ContractsToComplete = _in.readU16();
	}

});
