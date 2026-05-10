package com.entity.view;

import com.entity.ToupiaoJiluEntity;
import com.baomidou.mybatisplus.annotations.TableName;
import org.apache.commons.beanutils.BeanUtils;
import java.lang.reflect.InvocationTargetException;
import java.io.Serializable;

/**
 * 投票记录
 */
@TableName("toupiao_jilu")
public class ToupiaoJiluView extends ToupiaoJiluEntity implements Serializable {
	private static final long serialVersionUID = 1L;

	public ToupiaoJiluView(){
	}
 
 	public ToupiaoJiluView(ToupiaoJiluEntity toupiaoJiluEntity){
 	try {
			BeanUtils.copyProperties(this, toupiaoJiluEntity);
		} catch (IllegalAccessException | InvocationTargetException e) {
			e.printStackTrace();
		}
 		
	}
}
