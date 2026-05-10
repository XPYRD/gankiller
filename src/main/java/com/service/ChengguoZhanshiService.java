package com.service;

import com.baomidou.mybatisplus.mapper.Wrapper;
import com.baomidou.mybatisplus.service.IService;
import com.utils.PageUtils;
import com.entity.ChengguoZhanshiEntity;
import java.util.List;
import java.util.Map;
import org.apache.ibatis.annotations.Param;
import com.entity.view.ChengguoZhanshiView;

/**
 * 成果展示
 */
public interface ChengguoZhanshiService extends IService<ChengguoZhanshiEntity> {
    PageUtils queryPage(Map<String, Object> params);
    List<ChengguoZhanshiView> selectListView(Wrapper<ChengguoZhanshiEntity> wrapper);
    PageUtils queryPage(Map<String, Object> params,Wrapper<ChengguoZhanshiEntity> wrapper);
   	ChengguoZhanshiView selectView(@Param("ew") Wrapper<ChengguoZhanshiEntity> wrapper);
}
