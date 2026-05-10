package com.entity.view;

import com.entity.ToupiaoXuanxiangEntity;
import com.baomidou.mybatisplus.annotations.TableName;
import org.apache.commons.beanutils.BeanUtils;
import java.lang.reflect.InvocationTargetException;
import java.io.Serializable;

/**
 * 投票选项
 */
@TableName("toupiao_xuanxiang")
public class ToupiaoXuanxiangView extends ToupiaoXuanxiangEntity implements Serializable {
	private static final long serialVersionUID = 1L;

	public ToupiaoXuanxiangView(){
	}
 
 	public ToupiaoXuanxiangView(ToupiaoXuanxiangEntity toupiaoXuanxiangEntity){
 	try {
			BeanUtils.copyProperties(this, toupiaoXuanxiangEntity);
		} catch (IllegalAccessException | InvocationTargetException e) {
			e.printStackTrace();
		}
 		
	}
}
