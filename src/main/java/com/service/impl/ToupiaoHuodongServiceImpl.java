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
import com.dao.ToupiaoHuodongDao;
import com.entity.ToupiaoHuodongEntity;
import com.service.ToupiaoHuodongService;
import com.entity.view.ToupiaoHuodongView;

@Service("toupiaoHuodongService")
public class ToupiaoHuodongServiceImpl extends ServiceImpl<ToupiaoHuodongDao, ToupiaoHuodongEntity> implements ToupiaoHuodongService {
	
    @Override
    public PageUtils queryPage(Map<String, Object> params) {
        Page<ToupiaoHuodongEntity> page = this.selectPage(
                new Query<ToupiaoHuodongEntity>(params).getPage(),
                new EntityWrapper<ToupiaoHuodongEntity>()
        );
        return new PageUtils(page);
    }
    
    @Override
	public PageUtils queryPage(Map<String, Object> params, Wrapper<ToupiaoHuodongEntity> wrapper) {
		  Page<ToupiaoHuodongView> page =new Query<ToupiaoHuodongView>(params).getPage();
	        page.setRecords(baseMapper.selectListView(page,wrapper));
	    	PageUtils pageUtil = new PageUtils(page);
	    	return pageUtil;
 	}
    
    @Override
	public List<ToupiaoHuodongView> selectListView(Wrapper<ToupiaoHuodongEntity> wrapper) {
		return baseMapper.selectListView(wrapper);
	}

	@Override
	public ToupiaoHuodongView selectView(Wrapper<ToupiaoHuodongEntity> wrapper) {
		return baseMapper.selectView(wrapper);
	}
}
