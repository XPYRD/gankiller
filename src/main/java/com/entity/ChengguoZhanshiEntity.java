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
 * 成果展示
 */
@TableName("chengguo_zhanshi")
public class ChengguoZhanshiEntity<T> implements Serializable {
	private static final long serialVersionUID = 1L;

	public ChengguoZhanshiEntity() {}
	
	public ChengguoZhanshiEntity(T t) {
		try {
			BeanUtils.copyProperties(this, t);
		} catch (IllegalAccessException | InvocationTargetException e) {
			e.printStackTrace();
		}
	}
	
	@TableId
	private Long id;
	
	private String biaoti;
	
	private String leixing;
	
	private String jianjie;
	
	private String tupian;
	
	private String shipin;
	
	private Integer liulanliang;
	
	private Integer dianzanliang;
	
	private String zhiding;
	
	@JsonFormat(locale="zh", timezone="GMT+8", pattern="yyyy-MM-dd HH:mm:ss")
	@DateTimeFormat
	private Date addtime;

	public Long getId() {
		return id;
	}
	public void setId(Long id) {
		this.id = id;
	}
	public Date getAddtime() {
		return addtime;
	}
	public void setAddtime(Date addtime) {
		this.addtime = addtime;
	}
	public String getBiaoti() {
		return biaoti;
	}
	public void setBiaoti(String biaoti) {
		this.biaoti = biaoti;
	}
	public String getLeixing() {
		return leixing;
	}
	public void setLeixing(String leixing) {
		this.leixing = leixing;
	}
	public String getJianjie() {
		return jianjie;
	}
	public void setJianjie(String jianjie) {
		this.jianjie = jianjie;
	}
	public String getTupian() {
		return tupian;
	}
	public void setTupian(String tupian) {
		this.tupian = tupian;
	}
	public String getShipin() {
		return shipin;
	}
	public void setShipin(String shipin) {
		this.shipin = shipin;
	}
	public Integer getLiulanliang() {
		return liulanliang;
	}
	public void setLiulanliang(Integer liulanliang) {
		this.liulanliang = liulanliang;
	}
	public Integer getDianzanliang() {
		return dianzanliang;
	}
	public void setDianzanliang(Integer dianzanliang) {
		this.dianzanliang = dianzanliang;
	}
	public String getZhiding() {
		return zhiding;
	}
	public void setZhiding(String zhiding) {
		this.zhiding = zhiding;
	}
}
