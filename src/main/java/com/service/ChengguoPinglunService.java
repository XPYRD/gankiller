package com.service;

import com.baomidou.mybatisplus.mapper.Wrapper;
import com.baomidou.mybatisplus.service.IService;
import com.utils.PageUtils;
import com.entity.ChengguoPinglunEntity;
import java.util.List;
import java.util.Map;
import org.apache.ibatis.annotations.Param;
import com.entity.view.ChengguoPinglunView;

/**
 * 成果评论
 */
public interface ChengguoPinglunService extends IService<ChengguoPinglunEntity> {
    PageUtils queryPage(Map<String, Object> params);
    List<ChengguoPinglunView> selectListView(Wrapper<ChengguoPinglunEntity> wrapper);
    PageUtils queryPage(Map<String, Object> params,Wrapper<ChengguoPinglunEntity> wrapper);
   	ChengguoPinglunView selectView(@Param("ew") Wrapper<ChengguoPinglunEntity> wrapper);
}
