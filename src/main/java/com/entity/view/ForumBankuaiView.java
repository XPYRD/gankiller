package com.entity.view;

import com.entity.ForumBankuaiEntity;
import com.baomidou.mybatisplus.annotations.TableName;
import org.apache.commons.beanutils.BeanUtils;
import java.lang.reflect.InvocationTargetException;
import java.io.Serializable;

/**
 * 论坛板块
 */
@TableName("forum_bankuai")
public class ForumBankuaiView extends ForumBankuaiEntity implements Serializable {
	private static final long serialVersionUID = 1L;

	public ForumBankuaiView(){
	}
 
 	public ForumBankuaiView(ForumBankuaiEntity forumBankuaiEntity){
 	try {
			BeanUtils.copyProperties(this, forumBankuaiEntity);
		} catch (IllegalAccessException | InvocationTargetException e) {
			e.printStackTrace();
		}
 		
	}
}
