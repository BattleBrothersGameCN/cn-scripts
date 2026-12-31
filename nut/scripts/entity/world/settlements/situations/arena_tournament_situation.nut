this.arena_tournament_situation <- this.inherit("scripts/entity/world/settlements/situations/situation", {
	m = {},
	function create()
	{
		this.situation.create();
		this.m.ID = "situation.arena_tournament";
		this.m.Name = "锦标赛";
		this.m.Description = "竞技场即将举办一场大型锦标赛。快来参赛，赢取丰厚奖品！";
		this.m.Icon = "ui/settlement_status/settlement_effect_45.png";
		this.m.Rumors = [
			"你看着挺能打的。%settlement%的竞技场正在办锦标赛，你现在去肯定还赶得上报名！",
			"喝完这杯，我就直奔%settlement%看竞技场锦标赛去！一年到头就数这场最过瘾！",
			"听说今年%settlement%竞技场锦标赛的冠军奖品比往年还要丰厚！"
		];
		this.m.IsStacking = false;
		this.m.ValidDays = 5;
	}

	function getAddedString( _s )
	{
		return _s + "现在有" + this.m.Name;
	}

	function getRemovedString( _s )
	{
		return _s + "不再有" + this.m.Name;
	}

	function onAdded( _settlement )
	{
		_settlement.resetRoster(true);
	}

	function onUpdate( _modifiers )
	{
	}

	function onUpdateDraftList( _draftList )
	{
		_draftList.push("gladiator_background");
		_draftList.push("gladiator_background");
		_draftList.push("gladiator_background");
		_draftList.push("gladiator_background");
		_draftList.push("gladiator_background");
		_draftList.push("gladiator_background");
		_draftList.push("gladiator_background");
		_draftList.push("gladiator_background");
		_draftList.push("gladiator_background");
	}

});
