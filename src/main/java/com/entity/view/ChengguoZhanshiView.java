package com.entity.view;

import com.entity.ChengguoZhanshiEntity;
import com.baomidou.mybatisplus.annotations.TableName;
import org.apache.commons.beanutils.BeanUtils;
import java.lang.reflect.InvocationTargetException;
import java.io.Serializable;

/**
 * 成果展示
 */
@TableName("chengguo_zhanshi")
public class ChengguoZhanshiView extends ChengguoZhanshiEntity implements Serializable {
	private static final long serialVersionUID = 1L;

	public ChengguoZhanshiView(){
	}
 
 	public ChengguoZhanshiView(ChengguoZhanshiEntity chengguoZhanshiEntity){
 	try {
			BeanUtils.copyProperties(this, chengguoZhanshiEntity);
		} catch (IllegalAccessException | InvocationTargetException e) {
			e.printStackTrace();
		}
 		
	}
}
