package com.service.impl;

import org.springframework.stereotype.Service;
import java.util.Map;
import java.util.List;
import com.baomidou.mybatisplus.mapper.Wrapper;
import com.baomidou.mybatisplus.mapper.EntityWrapper;
import com.baomidou.mybatisplus.plugins.Page;
import com.baomidou.mybatisplus.service.impl.ServiceImpl;
import com.utils.PageUtils;
import com.utils.Query;
import com.dao.SysIntegrationLogDao;
import com.entity.SysIntegrationLogEntity;
import com.service.SysIntegrationLogService;
import com.entity.view.SysIntegrationLogView;

@Service("sysIntegrationLogService")
public class SysIntegrationLogServiceImpl extends ServiceImpl<SysIntegrationLogDao, SysIntegrationLogEntity> implements SysIntegrationLogService {
	
    @Override
    public PageUtils queryPage(Map<String, Object> params) {
        Page<SysIntegrationLogEntity> page = this.selectPage(
                new Query<SysIntegrationLogEntity>(params).getPage(),
                new EntityWrapper<SysIntegrationLogEntity>()
        );
        return new PageUtils(page);
    }
    
    @Override
	public PageUtils queryPage(Map<String, Object> params, Wrapper<SysIntegrationLogEntity> wrapper) {
		  Page<SysIntegrationLogView> page =new Query<SysIntegrationLogView>(params).getPage();
	        page.setRecords(baseMapper.selectListView(page,wrapper));
	    	PageUtils pageUtil = new PageUtils(page);
	    	return pageUtil;
 	}
    
    @Override
	public List<SysIntegrationLogView> selectListView(Wrapper<SysIntegrationLogEntity> wrapper) {
		return baseMapper.selectListView(wrapper);
	}

	@Override
	public SysIntegrationLogView selectView(Wrapper<SysIntegrationLogEntity> wrapper) {
		return baseMapper.selectView(wrapper);
	}
}
