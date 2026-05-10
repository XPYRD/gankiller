package com.dao;

import com.entity.ChengguoPinglunEntity;
import com.baomidou.mybatisplus.mapper.BaseMapper;
import java.util.List;
import com.baomidou.mybatisplus.mapper.Wrapper;
import com.baomidou.mybatisplus.plugins.pagination.Pagination;
import org.apache.ibatis.annotations.Param;
import com.entity.view.ChengguoPinglunView;

/**
 * 成果评论
 */
public interface ChengguoPinglunDao extends BaseMapper<ChengguoPinglunEntity> {
	List<ChengguoPinglunView> selectListView(@Param("ew") Wrapper<ChengguoPinglunEntity> wrapper);
	List<ChengguoPinglunView> selectListView(Pagination page,@Param("ew") Wrapper<ChengguoPinglunEntity> wrapper);
	ChengguoPinglunView selectView(@Param("ew") Wrapper<ChengguoPinglunEntity> wrapper);
}
