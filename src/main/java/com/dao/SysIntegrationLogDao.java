package com.dao;

import com.entity.SysIntegrationLogEntity;
import com.baomidou.mybatisplus.mapper.BaseMapper;
import java.util.List;
import com.baomidou.mybatisplus.mapper.Wrapper;
import com.baomidou.mybatisplus.plugins.pagination.Pagination;
import org.apache.ibatis.annotations.Param;
import com.entity.view.SysIntegrationLogView;

/**
 * 系统集成日志
 */
public interface SysIntegrationLogDao extends BaseMapper<SysIntegrationLogEntity> {
	List<SysIntegrationLogView> selectListView(@Param("ew") Wrapper<SysIntegrationLogEntity> wrapper);
	List<SysIntegrationLogView> selectListView(Pagination page,@Param("ew") Wrapper<SysIntegrationLogEntity> wrapper);
	SysIntegrationLogView selectView(@Param("ew") Wrapper<SysIntegrationLogEntity> wrapper);
}
