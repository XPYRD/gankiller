package com.entity.view;

import com.entity.SysIntegrationLogEntity;
import com.baomidou.mybatisplus.annotations.TableName;
import org.apache.commons.beanutils.BeanUtils;
import java.lang.reflect.InvocationTargetException;
import java.io.Serializable;

/**
 * 系统集成日志
 */
@TableName("sys_integration_log")
public class SysIntegrationLogView extends SysIntegrationLogEntity implements Serializable {
	private static final long serialVersionUID = 1L;

	public SysIntegrationLogView(){
	}
 
 	public SysIntegrationLogView(SysIntegrationLogEntity sysIntegrationLogEntity){
 	try {
			BeanUtils.copyProperties(this, sysIntegrationLogEntity);
		} catch (IllegalAccessException | InvocationTargetException e) {
			e.printStackTrace();
		}
 		
	}
}
