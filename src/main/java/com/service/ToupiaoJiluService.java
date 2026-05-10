package com.service;

import com.baomidou.mybatisplus.mapper.Wrapper;
import com.baomidou.mybatisplus.service.IService;
import com.utils.PageUtils;
import com.entity.ToupiaoJiluEntity;
import java.util.List;
import java.util.Map;
import org.apache.ibatis.annotations.Param;
import com.entity.view.ToupiaoJiluView;

/**
 * 投票记录
 */
public interface ToupiaoJiluService extends IService<ToupiaoJiluEntity> {
    PageUtils queryPage(Map<String, Object> params);
    List<ToupiaoJiluView> selectListView(Wrapper<ToupiaoJiluEntity> wrapper);
    PageUtils queryPage(Map<String, Object> params,Wrapper<ToupiaoJiluEntity> wrapper);
   	ToupiaoJiluView selectView(@Param("ew") Wrapper<ToupiaoJiluEntity> wrapper);
}
