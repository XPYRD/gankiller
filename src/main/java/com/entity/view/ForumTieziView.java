package com.entity.view;

import com.entity.ForumTieziEntity;
import com.baomidou.mybatisplus.annotations.TableName;
import org.apache.commons.beanutils.BeanUtils;
import java.lang.reflect.InvocationTargetException;
import java.io.Serializable;

/**
 * 论坛帖子
 */
@TableName("forum_tiezi")
public class ForumTieziView extends ForumTieziEntity implements Serializable {
	private static final long serialVersionUID = 1L;

	public ForumTieziView(){
	}
 
 	public ForumTieziView(ForumTieziEntity forumTieziEntity){
 	try {
			BeanUtils.copyProperties(this, forumTieziEntity);
		} catch (IllegalAccessException | InvocationTargetException e) {
			e.printStackTrace();
		}
 		
	}
}
