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
import com.dao.ChengguoPinglunDao;
import com.entity.ChengguoPinglunEntity;
import com.service.ChengguoPinglunService;
import com.entity.view.ChengguoPinglunView;

@Service("chengguoPinglunService")
public class ChengguoPinglunServiceImpl extends ServiceImpl<ChengguoPinglunDao, ChengguoPinglunEntity> implements ChengguoPinglunService {
	
    @Override
    public PageUtils queryPage(Map<String, Object> params) {
        Page<ChengguoPinglunEntity> page = this.selectPage(
                new Query<ChengguoPinglunEntity>(params).getPage(),
                new EntityWrapper<ChengguoPinglunEntity>()
        );
        return new PageUtils(page);
    }
    
    @Override
	public PageUtils queryPage(Map<String, Object> params, Wrapper<ChengguoPinglunEntity> wrapper) {
		  Page<ChengguoPinglunView> page =new Query<ChengguoPinglunView>(params).getPage();
	        page.setRecords(baseMapper.selectListView(page,wrapper));
	    	PageUtils pageUtil = new PageUtils(page);
	    	return pageUtil;
 	}
    
    @Override
	public List<ChengguoPinglunView> selectListView(Wrapper<ChengguoPinglunEntity> wrapper) {
		return baseMapper.selectListView(wrapper);
	}

	@Override
	public ChengguoPinglunView selectView(Wrapper<ChengguoPinglunEntity> wrapper) {
		return baseMapper.selectView(wrapper);
	}
}
