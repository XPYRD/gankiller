package com.dao;

import com.entity.ToupiaoHuodongEntity;
import com.baomidou.mybatisplus.mapper.BaseMapper;
import java.util.List;
import com.baomidou.mybatisplus.mapper.Wrapper;
import com.baomidou.mybatisplus.plugins.pagination.Pagination;
import org.apache.ibatis.annotations.Param;
import com.entity.view.ToupiaoHuodongView;

/**
 * 投票活动
 */
public interface ToupiaoHuodongDao extends BaseMapper<ToupiaoHuodongEntity> {
	List<ToupiaoHuodongView> selectListView(@Param("ew") Wrapper<ToupiaoHuodongEntity> wrapper);
	List<ToupiaoHuodongView> selectListView(Pagination page,@Param("ew") Wrapper<ToupiaoHuodongEntity> wrapper);
	ToupiaoHuodongView selectView(@Param("ew") Wrapper<ToupiaoHuodongEntity> wrapper);
}
