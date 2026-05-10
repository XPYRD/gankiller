package com.dao;

import com.entity.ChengguoZhanshiEntity;
import com.baomidou.mybatisplus.mapper.BaseMapper;
import java.util.List;
import com.baomidou.mybatisplus.mapper.Wrapper;
import com.baomidou.mybatisplus.plugins.pagination.Pagination;
import org.apache.ibatis.annotations.Param;
import com.entity.view.ChengguoZhanshiView;

/**
 * 成果展示
 */
public interface ChengguoZhanshiDao extends BaseMapper<ChengguoZhanshiEntity> {
	List<ChengguoZhanshiView> selectListView(@Param("ew") Wrapper<ChengguoZhanshiEntity> wrapper);
	List<ChengguoZhanshiView> selectListView(Pagination page,@Param("ew") Wrapper<ChengguoZhanshiEntity> wrapper);
	ChengguoZhanshiView selectView(@Param("ew") Wrapper<ChengguoZhanshiEntity> wrapper);
}
