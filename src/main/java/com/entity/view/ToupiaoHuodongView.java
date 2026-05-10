package com.entity.view;

import com.entity.ToupiaoHuodongEntity;
import com.baomidou.mybatisplus.annotations.TableName;
import org.apache.commons.beanutils.BeanUtils;
import java.lang.reflect.InvocationTargetException;
import java.io.Serializable;

/**
 * 投票活动
 */
@TableName("toupiao_huodong")
public class ToupiaoHuodongView extends ToupiaoHuodongEntity implements Serializable {
	private static final long serialVersionUID = 1L;

	public ToupiaoHuodongView(){
	}
 
 	public ToupiaoHuodongView(ToupiaoHuodongEntity toupiaoHuodongEntity){
 	try {
			BeanUtils.copyProperties(this, toupiaoHuodongEntity);
		} catch (IllegalAccessException | InvocationTargetException e) {
			e.printStackTrace();
		}
 		
	}
}
