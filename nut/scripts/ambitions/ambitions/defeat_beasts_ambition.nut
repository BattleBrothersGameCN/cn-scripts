this.defeat_beasts_ambition <- this.inherit("scripts/ambitions/ambition", {
	m = {
		BeastsToDefeat = 0
	},
	function create()
	{
		this.ambition.create();
		this.m.ID = "ambition.defeat_beasts";
		this.m.Duration = 99999.0 * this.World.getTime().SecondsPerDay;
		this.m.ButtonText = "野兽困扰着文明边缘的村庄。\n猎杀它们赚钱正是应有之义！";
		this.m.UIText = "击败游荡兽群";
		this.m.TooltipText = "在战斗中击败5群流浪野兽，如恐狼或食尸鬼，通过合同或自己寻找均可。";
		this.m.SuccessText = "[img]gfx/ui/events/event_56.png[/img]解决了又一群野兽后，你思考起了祖先的本性。如今你们训练有素、全副武装，走南闯北，身经百战，可这世上的野兽依然危险如初。你的祖先，他们拥有什么？没有文明的庇护，没有城市照亮黑夜、点燃勇气，没有地图划出舒适的领地。然而…他们活了下来。他们靠的是什么？是怎么做到的？也许，在过去人类构成了威胁，野兽把人类作为怪物看待。又或许，在比远古时代更早的岁月里，野兽也有过自己的城市。自古以来，这个世界上人与兽的力量本就此消彼长。如果是这样的话，那么你就不应该沉湎于过去，而是着眼于未来的岁月…";
		this.m.SuccessButtonText = "人类和野兽都应该听说我们的大名。";
	}

	function getUIText()
	{
		local d = 5 - (this.m.BeastsToDefeat - this.World.Statistics.getFlags().getAsInt("BeastsDefeated"));
		return this.m.UIText + " (" + this.Math.min(5, d) + "/5)";
	}

	function onUpdateScore()
	{
		if (!this.Const.DLC.Desert)
		{
			return;
		}

		if (this.World.Ambitions.getDone() < 1 && this.World.Assets.getOrigin().getID() != "scenario.beast_hunters")
		{
			return;
		}

		this.m.BeastsToDefeat = this.World.Statistics.getFlags().getAsInt("BeastsDefeated") + 5;
		this.m.Score = 1 + this.Math.rand(0, 5);
	}

	function onCheckSuccess()
	{
		if (this.World.Statistics.getFlags().getAsInt("BeastsDefeated") >= this.m.BeastsToDefeat)
		{
			return true;
		}

		return false;
	}

	function onSerialize( _out )
	{
		this.ambition.onSerialize(_out);
		_out.writeU16(this.m.BeastsToDefeat);
	}

	function onDeserialize( _in )
	{
		this.ambition.onDeserialize(_in);
		this.m.BeastsToDefeat = _in.readU16();
	}

});
