package com.service;

import com.baomidou.mybatisplus.mapper.Wrapper;
import com.baomidou.mybatisplus.service.IService;
import com.utils.PageUtils;
import com.entity.ToupiaoHuodongEntity;
import java.util.List;
import java.util.Map;
import org.apache.ibatis.annotations.Param;
import com.entity.view.ToupiaoHuodongView;

/**
 * 投票活动
 */
public interface ToupiaoHuodongService extends IService<ToupiaoHuodongEntity> {
    PageUtils queryPage(Map<String, Object> params);
    List<ToupiaoHuodongView> selectListView(Wrapper<ToupiaoHuodongEntity> wrapper);
    PageUtils queryPage(Map<String, Object> params,Wrapper<ToupiaoHuodongEntity> wrapper);
   	ToupiaoHuodongView selectView(@Param("ew") Wrapper<ToupiaoHuodongEntity> wrapper);
}
