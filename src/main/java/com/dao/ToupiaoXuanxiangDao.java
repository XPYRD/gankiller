package com.dao;

import com.entity.ToupiaoXuanxiangEntity;
import com.baomidou.mybatisplus.mapper.BaseMapper;
import java.util.List;
import com.baomidou.mybatisplus.mapper.Wrapper;
import com.baomidou.mybatisplus.plugins.pagination.Pagination;
import org.apache.ibatis.annotations.Param;
import com.entity.view.ToupiaoXuanxiangView;

/**
 * 投票选项
 */
public interface ToupiaoXuanxiangDao extends BaseMapper<ToupiaoXuanxiangEntity> {
	List<ToupiaoXuanxiangView> selectListView(@Param("ew") Wrapper<ToupiaoXuanxiangEntity> wrapper);
	List<ToupiaoXuanxiangView> selectListView(Pagination page,@Param("ew") Wrapper<ToupiaoXuanxiangEntity> wrapper);
	ToupiaoXuanxiangView selectView(@Param("ew") Wrapper<ToupiaoXuanxiangEntity> wrapper);
}
