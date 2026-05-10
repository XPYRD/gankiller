package com.entity;

import com.baomidou.mybatisplus.annotations.TableId;
import com.baomidou.mybatisplus.annotations.TableName;
import com.fasterxml.jackson.annotation.JsonFormat;
import org.springframework.format.annotation.DateTimeFormat;
import java.io.Serializable;
import java.util.Date;
import org.apache.commons.beanutils.BeanUtils;
import java.lang.reflect.InvocationTargetException;

/**
 * 投票记录
 */
@TableName("toupiao_jilu")
public class ToupiaoJiluEntity<T> implements Serializable {
	private static final long serialVersionUID = 1L;

	public ToupiaoJiluEntity() {}
	
	public ToupiaoJiluEntity(T t) {
		try {
			BeanUtils.copyProperties(this, t);
		} catch (IllegalAccessException | InvocationTargetException e) {
			e.printStackTrace();
		}
	}
	
	@TableId
	private Long id;
	
	private Long huodong_id;
	
	private Long xuanxiang_id;
	
	private Long yonghu_id;
	
	private String toupiaoshijian;
	
	@JsonFormat(locale="zh", timezone="GMT+8", pattern="yyyy-MM-dd HH:mm:ss")
	@DateTimeFormat
	private Date addtime;

	public Long getId() {
		return id;
	}
	public void setId(Long id) {
		this.id = id;
	}
	public Long getHuodong_id() {
		return huodong_id;
	}
	public void setHuodong_id(Long huodong_id) {
		this.huodong_id = huodong_id;
	}
	public Long getXuanxiang_id() {
		return xuanxiang_id;
	}
	public void setXuanxiang_id(Long xuanxiang_id) {
		this.xuanxiang_id = xuanxiang_id;
	}
	public Long getYonghu_id() {
		return yonghu_id;
	}
	public void setYonghu_id(Long yonghu_id) {
		this.yonghu_id = yonghu_id;
	}
	public String getToupiaoshijian() {
		return toupiaoshijian;
	}
	public void setToupiaoshijian(String toupiaoshijian) {
		this.toupiaoshijian = toupiaoshijian;
	}
	public Date getAddtime() {
		return addtime;
	}
	public void setAddtime(Date addtime) {
		this.addtime = addtime;
	}
}
