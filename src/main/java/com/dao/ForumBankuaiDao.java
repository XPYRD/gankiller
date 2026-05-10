package com.dao;

import com.entity.ForumBankuaiEntity;
import com.baomidou.mybatisplus.mapper.BaseMapper;
import java.util.List;
import com.baomidou.mybatisplus.mapper.Wrapper;
import com.baomidou.mybatisplus.plugins.pagination.Pagination;
import org.apache.ibatis.annotations.Param;
import com.entity.view.ForumBankuaiView;

/**
 * 论坛板块
 */
public interface ForumBankuaiDao extends BaseMapper<ForumBankuaiEntity> {
	List<ForumBankuaiView> selectListView(@Param("ew") Wrapper<ForumBankuaiEntity> wrapper);
	List<ForumBankuaiView> selectListView(Pagination page,@Param("ew") Wrapper<ForumBankuaiEntity> wrapper);
	ForumBankuaiView selectView(@Param("ew") Wrapper<ForumBankuaiEntity> wrapper);
}
