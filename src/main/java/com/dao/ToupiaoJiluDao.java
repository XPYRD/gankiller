package com.dao;

import com.entity.ToupiaoJiluEntity;
import com.baomidou.mybatisplus.mapper.BaseMapper;
import java.util.List;
import com.baomidou.mybatisplus.mapper.Wrapper;
import com.baomidou.mybatisplus.plugins.pagination.Pagination;
import org.apache.ibatis.annotations.Param;
import com.entity.view.ToupiaoJiluView;

/**
 * 投票记录
 */
public interface ToupiaoJiluDao extends BaseMapper<ToupiaoJiluEntity> {
	List<ToupiaoJiluView> selectListView(@Param("ew") Wrapper<ToupiaoJiluEntity> wrapper);
	List<ToupiaoJiluView> selectListView(Pagination page,@Param("ew") Wrapper<ToupiaoJiluEntity> wrapper);
	ToupiaoJiluView selectView(@Param("ew") Wrapper<ToupiaoJiluEntity> wrapper);
}
