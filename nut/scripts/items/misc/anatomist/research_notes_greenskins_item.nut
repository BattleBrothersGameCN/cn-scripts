this.research_notes_greenskins_item <- this.inherit("scripts/items/item", {
	m = {},
	function create()
	{
		this.item.create();
		this.m.ID = "misc.research_notes_greenskins";
		this.m.Name = "绿皮研究笔记";
		this.m.Description = "一套整理得井井有条的目击报告、实验日志和研究日记，详尽记录了各类绿皮标本的身体构造。";
		this.m.Icon = "misc/inventory_anatomists_book_01.png";
		this.m.SlotType = this.Const.ItemSlot.None;
		this.m.ItemType = this.Const.Items.ItemType.Misc | this.Const.Items.ItemType.Quest;
		this.m.Value = 0;
	}

	function getTooltip()
	{
		local result = [
			{
				id = 1,
				type = "title",
				text = this.getName()
			},
			{
				id = 2,
				type = "description",
				text = this.getDescription()
			}
		];
		result.push({
			id = 66,
			type = "text",
			text = this.getValueString()
		});

		if (this.getIconLarge() != null)
		{
			result.push({
				id = 3,
				type = "image",
				image = this.getIconLarge(),
				isLarge = true
			});
		}
		else
		{
			result.push({
				id = 3,
				type = "image",
				image = this.getIcon()
			});
		}

		result.push({
			id = 11,
			type = "text",
			icon = "ui/icons/papers.png",
			text = "记录着战团对兽人和地精身体构造的研究成果"
		});
		local buffAcquisitions = [
			{
				flag = "isGoblinGruntPotionDiscovered",
				creatureName = "地精",
				potionName = "健步药剂"
			},
			{
				flag = "isGoblinOverseerPotionDiscovered",
				creatureName = "地精督军",
				potionName = "死神之眼药剂"
			},
			{
				flag = "isGoblinShamanPotionDiscovered",
				creatureName = "地精萨满",
				potionName = "十指抹油药剂"
			},
			{
				flag = "isOrcYoungPotionDiscovered",
				creatureName = "兽人青年",
				potionName = "动力学家药剂"
			},
			{
				flag = "isOrcBerserkerPotionDiscovered",
				creatureName = "兽人狂战士",
				potionName = "血腥玫瑰药剂"
			},
			{
				flag = "isOrcWarriorPotionDiscovered",
				creatureName = "兽人战士",
				potionName = "铁头药剂"
			},
			{
				flag = "isOrcWarlordPotionDiscovered",
				creatureName = "兽人军阀",
				potionName = "力量真言药剂"
			}
		];

		foreach( buff in buffAcquisitions )
		{
			if (this.World.Statistics.getFlags().get(buff.flag))
			{
				result.push({
					id = 15,
					type = "text",
					icon = "ui/icons/special.png",
					text = "" + buff.creatureName + ": " + buff.potionName
				});
			}
			else
			{
				result.push({
					id = 15,
					type = "text",
					icon = "ui/icons/special.png",
					text = "" + buff.creatureName + ": ???"
				});
			}
		}

		return result;
	}

});
