package com.dao;

import com.entity.ForumTieziEntity;
import com.baomidou.mybatisplus.mapper.BaseMapper;
import java.util.List;
import com.baomidou.mybatisplus.mapper.Wrapper;
import com.baomidou.mybatisplus.plugins.pagination.Pagination;
import org.apache.ibatis.annotations.Param;
import com.entity.view.ForumTieziView;

/**
 * 论坛帖子
 */
public interface ForumTieziDao extends BaseMapper<ForumTieziEntity> {
	List<ForumTieziView> selectListView(@Param("ew") Wrapper<ForumTieziEntity> wrapper);
	List<ForumTieziView> selectListView(Pagination page,@Param("ew") Wrapper<ForumTieziEntity> wrapper);
	ForumTieziView selectView(@Param("ew") Wrapper<ForumTieziEntity> wrapper);
}
