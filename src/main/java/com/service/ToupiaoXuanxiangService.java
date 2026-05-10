package com.service;

import com.baomidou.mybatisplus.mapper.Wrapper;
import com.baomidou.mybatisplus.service.IService;
import com.utils.PageUtils;
import com.entity.ToupiaoXuanxiangEntity;
import java.util.List;
import java.util.Map;
import org.apache.ibatis.annotations.Param;
import com.entity.view.ToupiaoXuanxiangView;

/**
 * 投票选项
 */
public interface ToupiaoXuanxiangService extends IService<ToupiaoXuanxiangEntity> {
    PageUtils queryPage(Map<String, Object> params);
    List<ToupiaoXuanxiangView> selectListView(Wrapper<ToupiaoXuanxiangEntity> wrapper);
    PageUtils queryPage(Map<String, Object> params,Wrapper<ToupiaoXuanxiangEntity> wrapper);
   	ToupiaoXuanxiangView selectView(@Param("ew") Wrapper<ToupiaoXuanxiangEntity> wrapper);
}
