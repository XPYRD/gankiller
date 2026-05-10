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
import com.dao.ChengguoZhanshiDao;
import com.entity.ChengguoZhanshiEntity;
import com.service.ChengguoZhanshiService;
import com.entity.view.ChengguoZhanshiView;

@Service("chengguoZhanshiService")
public class ChengguoZhanshiServiceImpl extends ServiceImpl<ChengguoZhanshiDao, ChengguoZhanshiEntity> implements ChengguoZhanshiService {
	
    @Override
    public PageUtils queryPage(Map<String, Object> params) {
        Page<ChengguoZhanshiEntity> page = this.selectPage(
                new Query<ChengguoZhanshiEntity>(params).getPage(),
                new EntityWrapper<ChengguoZhanshiEntity>()
        );
        return new PageUtils(page);
    }
    
    @Override
	public PageUtils queryPage(Map<String, Object> params, Wrapper<ChengguoZhanshiEntity> wrapper) {
		  Page<ChengguoZhanshiView> page =new Query<ChengguoZhanshiView>(params).getPage();
	        page.setRecords(baseMapper.selectListView(page,wrapper));
	    	PageUtils pageUtil = new PageUtils(page);
	    	return pageUtil;
 	}
    
    @Override
	public List<ChengguoZhanshiView> selectListView(Wrapper<ChengguoZhanshiEntity> wrapper) {
		return baseMapper.selectListView(wrapper);
	}

	@Override
	public ChengguoZhanshiView selectView(Wrapper<ChengguoZhanshiEntity> wrapper) {
		return baseMapper.selectView(wrapper);
	}
}
