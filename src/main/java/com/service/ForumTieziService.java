package com.service;

import com.baomidou.mybatisplus.mapper.Wrapper;
import com.baomidou.mybatisplus.service.IService;
import com.utils.PageUtils;
import com.entity.ForumTieziEntity;
import java.util.List;
import java.util.Map;
import org.apache.ibatis.annotations.Param;
import com.entity.view.ForumTieziView;

/**
 * 论坛帖子
 */
public interface ForumTieziService extends IService<ForumTieziEntity> {
    PageUtils queryPage(Map<String, Object> params);
    List<ForumTieziView> selectListView(Wrapper<ForumTieziEntity> wrapper);
    PageUtils queryPage(Map<String, Object> params,Wrapper<ForumTieziEntity> wrapper);
   	ForumTieziView selectView(@Param("ew") Wrapper<ForumTieziEntity> wrapper);
}
