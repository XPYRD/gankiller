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
 * 投票选项
 */
@TableName("toupiao_xuanxiang")
public class ToupiaoXuanxiangEntity<T> implements Serializable {
	private static final long serialVersionUID = 1L;

	public ToupiaoXuanxiangEntity() {}
	
	public ToupiaoXuanxiangEntity(T t) {
		try {
			BeanUtils.copyProperties(this, t);
		} catch (IllegalAccessException | InvocationTargetException e) {
			e.printStackTrace();
		}
	}
	
	@TableId
	private Long id;
	
	private Long huodong_id;
	
	private String biaoti;
	
	private String tupian;
	
	private String miaoshu;
	
	private Integer piaoshu;
	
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
	public String getBiaoti() {
		return biaoti;
	}
	public void setBiaoti(String biaoti) {
		this.biaoti = biaoti;
	}
	public String getTupian() {
		return tupian;
	}
	public void setTupian(String tupian) {
		this.tupian = tupian;
	}
	public String getMiaoshu() {
		return miaoshu;
	}
	public void setMiaoshu(String miaoshu) {
		this.miaoshu = miaoshu;
	}
	public Integer getPiaoshu() {
		return piaoshu;
	}
	public void setPiaoshu(Integer piaoshu) {
		this.piaoshu = piaoshu;
	}
	public Date getAddtime() {
		return addtime;
	}
	public void setAddtime(Date addtime) {
		this.addtime = addtime;
	}
}
