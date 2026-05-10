package com.service;

import com.baomidou.mybatisplus.mapper.Wrapper;
import com.baomidou.mybatisplus.service.IService;
import com.utils.PageUtils;
import com.entity.SysIntegrationLogEntity;
import java.util.List;
import java.util.Map;
import org.apache.ibatis.annotations.Param;
import com.entity.view.SysIntegrationLogView;

/**
 * 系统集成日志
 */
public interface SysIntegrationLogService extends IService<SysIntegrationLogEntity> {
    PageUtils queryPage(Map<String, Object> params);
    List<SysIntegrationLogView> selectListView(Wrapper<SysIntegrationLogEntity> wrapper);
    PageUtils queryPage(Map<String, Object> params,Wrapper<SysIntegrationLogEntity> wrapper);
   	SysIntegrationLogView selectView(@Param("ew") Wrapper<SysIntegrationLogEntity> wrapper);
}
