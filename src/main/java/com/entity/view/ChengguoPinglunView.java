package com.entity.view;

import com.entity.ChengguoPinglunEntity;
import com.baomidou.mybatisplus.annotations.TableName;
import org.apache.commons.beanutils.BeanUtils;
import java.lang.reflect.InvocationTargetException;
import java.io.Serializable;

/**
 * 成果评论
 */
@TableName("chengguo_pinglun")
public class ChengguoPinglunView extends ChengguoPinglunEntity implements Serializable {
	private static final long serialVersionUID = 1L;

	public ChengguoPinglunView(){
	}
 
 	public ChengguoPinglunView(ChengguoPinglunEntity chengguoPinglunEntity){
 	try {
			BeanUtils.copyProperties(this, chengguoPinglunEntity);
		} catch (IllegalAccessException | InvocationTargetException e) {
			e.printStackTrace();
		}
 		
	}
}
